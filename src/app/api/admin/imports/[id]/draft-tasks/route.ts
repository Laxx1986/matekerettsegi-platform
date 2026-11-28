import { NextResponse } from "next/server";
import { requireRole } from "@/lib/server/auth";
import { createAdminClient } from "@/lib/supabase/admin";

type Input = { year?: number; session?: "januari" | "majusi" | "oktoberi" | "egyeb"; exam_type?: "erettsegi" | "kozepiskolai_felveteli"; level?: "kozep" | "emelt" | null; subject?: "matematika" | "magyar_nyelv" | "egyeb"; title?: string };

function splitIntoLikelyTasks(rawText: string) {
  const lines = rawText.replace(/\r\n?/g, "\n").split("\n");
  const markers: Array<{ index: number; number: number }> = [];
  for (let i = 0; i < lines.length; i++) {
    const match = lines[i].match(/^\s*(\d{1,2})[.)]\s+(.*)$/);
    if (!match) continue;
    const number = Number(match[1]);
    if (number >= 1 && number <= 30 && match[2].trim()) markers.push({ index: i, number });
  }
  // Conservative consecutive primary sequence heuristic; subquestion letters are not split.
  const primary: typeof markers = [];
  for (const marker of markers) {
    if (!primary.length) { if (marker.number === 1) primary.push(marker); continue; }
    const prev = primary[primary.length - 1];
    if (marker.number === prev.number + 1) primary.push(marker);
  }
  if (primary.length < 2) return rawText.trim() ? [{ number: "1", text: rawText.trim() }] : [];
  return primary.map((marker, idx) => ({ number: String(marker.number), text: lines.slice(marker.index, primary[idx + 1]?.index ?? lines.length).join("\n").trim() })).filter(x => x.text);
}

export async function POST(request: Request, context: { params: Promise<{ id: string }> }) {
  const auth = await requireRole(["admin"]);
  if (auth.status !== 200) return NextResponse.json({ error: "Admin jogosultság szükséges." }, { status: auth.status });
  const { id } = await context.params;
  const body = await request.json().catch(() => null) as Input | null;
  if (!body) return NextResponse.json({ error: "Érvénytelen kérés." }, { status: 400 });
  const year = Number(body.year);
  if (!Number.isInteger(year) || year < 2000 || year > 2100) return NextResponse.json({ error: "Érvényes vizsgaév szükséges (2000–2100)." }, { status: 400 });
  const examType = body.exam_type === "erettsegi" ? "erettsegi" : "kozepiskolai_felveteli";
  const subject = ["matematika", "magyar_nyelv", "egyeb"].includes(body.subject ?? "") ? body.subject! : "matematika";
  const session = ["januari", "majusi", "oktoberi", "egyeb"].includes(body.session ?? "") ? body.session! : (examType === "kozepiskolai_felveteli" ? "januari" : "majusi");
  const level = examType === "erettsegi" && ["kozep", "emelt"].includes(body.level ?? "") ? body.level : null;
  const title = body.title?.trim().slice(0, 250) || `${year} ${examType === "erettsegi" ? "matematika érettségi" : "középiskolai felvételi"} – importált feladatsor`;

  const db = createAdminClient();
  const { data: job, error: jobError } = await db.from("import_jobs").select("id,original_filename,source_storage_path,source_url,source_type,extracted_payload,status").eq("id", id).single();
  if (jobError || !job) return NextResponse.json({ error: "Import nem található." }, { status: 404 });
  if (job.status !== "needs_review") return NextResponse.json({ error: "Előbb futtasd a szövegkinyerést; az importnak needs_review státuszban kell lennie." }, { status: 409 });
  const payload = job.extracted_payload as Record<string, unknown> | null;
  const rawText = typeof payload?.raw_text === "string" ? payload.raw_text : "";
  if (rawText.trim().length < 20) return NextResponse.json({ error: "A kinyert szöveg túl rövid, nem hozhatók létre feladatvázak." }, { status: 422 });
  const chunks = splitIntoLikelyTasks(rawText);
  if (!chunks.length) return NextResponse.json({ error: "Nem találtam feldolgozható szöveget." }, { status: 422 });

  const { data: paper, error: paperError } = await db.from("exam_papers").insert({ year, session, exam_type: examType, subject, level, title, source_file_path: job.source_type === "pdf" ? job.source_storage_path : null, source_url: job.source_url, rights_status: "unverified", status: "draft", created_by: auth.user!.id }).select("id").single();
  if (paperError || !paper) return NextResponse.json({ error: paperError?.message ?? "Feladatsor létrehozása sikertelen." }, { status: 500 });
  const tasks = chunks.map(chunk => ({ paper_id: paper.id, task_number: chunk.number, title: `Importált feladat ${chunk.number}`, statement_md: chunk.text, statement_json: { import_job_id: job.id, auto_segmented: true, review_required: true }, answer_type: "manual", max_points: 0, source_reference: job.source_url || job.original_filename, status: "review", created_by: auth.user!.id }));
  const { data: createdTasks, error: tasksError } = await db.from("tasks").insert(tasks).select("id,task_number");
  if (tasksError) { await db.from("exam_papers").delete().eq("id", paper.id); return NextResponse.json({ error: tasksError.message }, { status: 500 }); }
  await db.from("import_jobs").update({ status: "completed", reviewed_by: auth.user!.id, completed_at: new Date().toISOString(), processing_notes: `Admin feladatsor-vázat hozott létre: ${createdTasks?.length ?? chunks.length} review feladat. Megoldások, pontszámok és ábrák ellenőrzendők.` }).eq("id", id);
  return NextResponse.json({ ok: true, paper_id: paper.id, task_count: createdTasks?.length ?? chunks.length, task_ids: createdTasks?.map(task => task.id) ?? [] });
}
