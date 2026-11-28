import { NextResponse } from "next/server";
import { requireRole } from "@/lib/server/auth";
import { createAdminClient } from "@/lib/supabase/admin";

export const runtime = "nodejs";
const INPUT_LIMIT = 80_000;
const TOPIC_SLUGS = ["", "algebra", "fuggvenyek", "geometria", "statisztika", "sorozatok", "logika", "analizis", "alapmuveletek", "tortek", "szoveges_feladatok", "szazalek", "aranyossag", "mertekegysegek", "kombinatorika", "diagramok", "logikai_gondolkodas", "geometriai_alapok", "egyenletek"];
const TASK_SCHEMA = {
  type: "object",
  properties: {
    tasks: {
      type: "array",
      maxItems: 50,
      items: {
        type: "object",
        properties: {
          task_number: { type: "string" },
          title: { type: "string" },
          statement_md: { type: "string" },
          answer_type: { type: "string", enum: ["numeric", "text", "multiple_choice", "expression", "manual"] },
          expected_answer: { type: "string" },
          correct_option_id: { type: "string" },
          solution_md: { type: "string" },
          max_points: { type: "number" },
          topic_slug: { type: "string", enum: TOPIC_SLUGS },
          options: { type: "array", maxItems: 12, items: { type: "object", properties: { id: { type: "string" }, label: { type: "string" } }, required: ["id", "label"], additionalProperties: false } },
          source_reference: { type: "string" }
        },
        required: ["task_number", "title", "statement_md", "answer_type", "expected_answer", "correct_option_id", "solution_md", "max_points", "topic_slug", "options", "source_reference"],
        additionalProperties: false
      }
    }
  },
  required: ["tasks"],
  additionalProperties: false
};

function getOutputText(response: Record<string, unknown>) {
  if (typeof response.output_text === "string") return response.output_text;
  const output = response.output as Array<{ content?: Array<{ type?: string; text?: string }> }> | undefined;
  return output?.flatMap(item => item.content ?? []).find(part => part.type === "output_text")?.text ?? "";
}

export async function POST(request: Request, context: { params: Promise<{ id: string }> }) {
  const auth = await requireRole(["admin"]);
  if (auth.status !== 200) return NextResponse.json({ error: "Admin jogosultság szükséges." }, { status: auth.status });
  const apiKey = process.env.OPENAI_API_KEY;
  if (!apiKey) return NextResponse.json({ error: "Az AI feladatkinyeréshez OPENAI_API_KEY szerveroldali konfigurálása szükséges." }, { status: 503 });
  const { id } = await context.params;
  const body = await request.json().catch(() => null) as { paper_id?: string } | null;
  if (!body?.paper_id) return NextResponse.json({ error: "Feladatsor azonosító szükséges." }, { status: 400 });

  const db = createAdminClient();
  const [{ data: job, error: jobError }, { data: paper, error: paperError }] = await Promise.all([
    db.from("import_jobs").select("id,source_type,source_url,source_storage_path,status,extracted_payload,original_filename,ai_parse_completed_at,ai_parse_task_count").eq("id",id).single(),
    db.from("exam_papers").select("id,title,year,exam_type,subject,level,source_file_path,source_url,solution_file_path,solution_source_url").eq("id",body.paper_id).single()
  ]);
  if (jobError || !job) return NextResponse.json({ error: "Importforrás nem található." }, { status: 404 });
  if (job.ai_parse_completed_at) return NextResponse.json({ error: `Ebből a forrásból már létrejött ${job.ai_parse_task_count} draft feladat. A duplikálás elkerülése miatt a parse most nem indul újra.` }, { status: 409 });
  if (paperError || !paper) return NextResponse.json({ error: "Feladatsor nem található." }, { status: 404 });
  const sourceLinked = job.source_type === "pdf" ? paper.source_file_path === job.source_storage_path : paper.source_url === job.source_url;
  if (!sourceLinked) return NextResponse.json({ error: "A kiválasztott importforrás nincs ehhez a feladatsorhoz kapcsolva. Előbb mentsd el a feladatsort a megfelelő forrással." }, { status: 409 });
  const payload = (job.extracted_payload ?? {}) as { raw_text?: string; extraction_kind?: string };
  const rawText = payload.raw_text?.trim() ?? "";
  if (!["needs_review","completed"].includes(job.status) || rawText.length < 100) return NextResponse.json({ error: "Előbb nyerd ki a forrás szövegét. Scannelt PDF esetén OCR szükséges." }, { status: 409 });
  const { data: existingPaperTasks } = await db.from("tasks").select("id,status").eq("paper_id",paper.id);
  if (existingPaperTasks?.length) return NextResponse.json({ error: `A feladatsor már tartalmaz ${existingPaperTasks.length} feladatot. Az AI duplikálás elkerüléséhez előbb töröld vagy külön feladatsorhoz generáld a vázakat.` }, { status: 409 });

  let solutionText = "";
  if (paper.solution_file_path) {
    const { data: solutionJob } = await db.from("import_jobs").select("extracted_payload,status").eq("source_storage_path",paper.solution_file_path).maybeSingle();
    if (solutionJob?.status === "needs_review") solutionText = ((solutionJob.extracted_payload ?? {}) as { raw_text?: string }).raw_text ?? "";
  }
  if (!solutionText && paper.solution_source_url) {
    const { data: solutionJob } = await db.from("import_jobs").select("extracted_payload,status").eq("source_url",paper.solution_source_url).maybeSingle();
    if (solutionJob?.status === "needs_review") solutionText = ((solutionJob.extracted_payload ?? {}) as { raw_text?: string }).raw_text ?? "";
  }
  const truncated = rawText.length > INPUT_LIMIT || solutionText.length > INPUT_LIMIT;
  const source = rawText.slice(0,INPUT_LIMIT);
  const solution = solutionText.slice(0,INPUT_LIMIT);
  const model = process.env.OPENAI_MODEL || "gpt-6.1-sol";
  const instructions = `Te egy precíz magyar matematikai vizsgafeladat-szerkesztő vagy. A feladatod a forrásszövegből olyan struktúrált feladatvázak létrehozása, amelyeket egy tanulói gyakorlóplatform adminja ellenőrizhet.\n\nVizsgakörnyezet: ${paper.exam_type === "kozepiskolai_felveteli" ? "8. osztályos középiskolai központi felvételi" : `matematika érettségi (${paper.level ?? "szint nincs megadva"})`}; tantárgy: ${paper.subject}; év: ${paper.year}; feladatsor címe: ${paper.title}.\n\nSzabályok:\n- A feladat szövegét hűen őrizd meg, a matematikai jelöléseket, mértékegységeket, számokat és válaszopciókat ne változtasd meg.\n- A több részből álló feladatokat külön, önállóan kiosztható taskokra bontsd (a sorszám például 2/a, 2/b legyen). A statement_md minden szükséges kontextust tartalmazzon.\n- Ne találj ki hiányzó forrásadatot, opciót vagy pontszámot.\n- Ha a hivatalos megoldókulcs szövege mellékelve van, azt használd. Ha nincs, oldd meg önállóan és ellenőrizd a számolást; ha nem vagy biztos, answer_type=manual legyen, expected_answer üres, és ezt a solution_md-ben jelezd.\n- Numerikus válasz esetén expected_answer legyen egy egyszerű decimális szám (vessző vagy pont), feleletválasztósnál correct_option_id pontosan egyezzen egy options.id értékkel, szövegesnél expected_answer legyen a rövid elfogadandó szöveg. Kifejezés/összetett levezetés, amelyet pontos egyezéssel nem lehet ellenőrizni, legyen manual.\n- solution_md magyar nyelvű, tanuló számára követhető mintamegoldás legyen.\n- Válassz topic_slug-ot a megadott listából; ha nem illeszkedik, üres string.\n- A feladatok ne legyenek publikálva: ez a válasz csak draft-váz, admini ellenőrzésre.\n- Ha a forrás nem vizsgafeladat vagy a szöveg nem elégséges, tasks tömb legyen üres.\n`;
  const userPrompt = `FORRÁS FELADATSZÖVEG:\n${source}\n\n${solution ? `HIVATALOS MEGOLDÓKULCS / MEGOLDÁSI FORRÁS:\n${solution}\n\n` : "Nincs külön megoldókulcs forrás csatolva.\n\n"}A kimenet kizárólag a megadott JSON Schema szerint legyen.`;
  const response = await fetch("https://api.openai.com/v1/responses", {
    method: "POST",
    headers: { "Authorization": `Bearer ${apiKey}`, "Content-Type": "application/json" },
    body: JSON.stringify({ model, store: false, max_output_tokens: 16000, input: [{ role: "system", content: [{ type: "input_text", text: instructions }] }, { role: "user", content: [{ type: "input_text", text: userPrompt }] }], text: { format: { type: "json_schema", name: "math_exam_task_drafts", strict: true, schema: TASK_SCHEMA } } }),
    signal: AbortSignal.timeout(90_000)
  });
  const responseBody = await response.json().catch(() => ({})) as Record<string, unknown>;
  if (!response.ok) {
    const error = responseBody.error as { message?: string } | undefined;
    return NextResponse.json({ error: error?.message ?? `OpenAI API hiba (${response.status}).` }, { status: 502 });
  }
  const outputText = getOutputText(responseBody);
  if (!outputText) return NextResponse.json({ error: "Az AI nem adott strukturált kimenetet. Ellenőrizd a forrást, és próbáld újra." }, { status: 422 });
  let parsed: { tasks?: Array<{ task_number:string;title:string;statement_md:string;answer_type:string;expected_answer:string;correct_option_id:string;solution_md:string;max_points:number;topic_slug:string;options:Array<{id:string;label:string}>;source_reference:string }> };
  try { parsed = JSON.parse(outputText); }
  catch { return NextResponse.json({ error: "Az AI kimenete nem olvasható JSON." }, { status: 422 }); }
  const generated = (parsed.tasks ?? []).filter(item=>item.statement_md?.trim()&&item.task_number?.trim());
  if (!generated.length) return NextResponse.json({ error: "A forrásból nem sikerült felismerhető feladatot kinyerni. Képalapú PDF-hez OCR vagy jobb szövegforrás szükséges." }, { status: 422 });

  const { data: topics } = await db.from("topics").select("id,slug");
  const topicMap = new Map((topics ?? []).map(topic => [topic.slug,topic.id]));
  const tasksToInsert = generated.map((item,index) => {
    let answerType = item.answer_type;
    let expectedAnswer: Record<string,unknown> = {};
    if (answerType === "numeric") {
      const value = Number(item.expected_answer.replace(",","."));
      if (item.expected_answer.trim() && Number.isFinite(value)) expectedAnswer = { value };
      else answerType = "manual";
    } else if (answerType === "multiple_choice") {
      if (item.correct_option_id && item.options.some(option => option.id === item.correct_option_id)) expectedAnswer = { correct_option_id: item.correct_option_id };
      else answerType = "manual";
    } else if (answerType === "text") { if(item.expected_answer.trim()) expectedAnswer={value:item.expected_answer}; else answerType="manual"; }
    else if (answerType === "expression") expectedAnswer = { value: item.expected_answer };
    else { answerType = "manual"; expectedAnswer = { value: item.expected_answer }; }
    const options = answerType === "multiple_choice" ? item.options : [];
    return { paper_id: paper.id, topic_id: topicMap.get(item.topic_slug) ?? null, task_number: item.task_number || String(index+1), title: item.title || `Feladat ${index+1}`, statement_md: item.statement_md, statement_json: options.length ? { options } : {}, answer_type: answerType, max_points: Number.isFinite(item.max_points) && item.max_points > 0 ? item.max_points : 1, source_reference: item.source_reference || job.original_filename, status: "draft", is_demo: false, created_by: auth.user!.id, published_at: null, _expected_answer: expectedAnswer, _solution_md: item.solution_md || null, _grading_config: answerType === "numeric" ? { tolerance: 0 } : {} };
  });
  const dbTaskRows = tasksToInsert.map(({_expected_answer,_solution_md,_grading_config,...row}) => row);
  const { data: createdTasks, error: taskInsertError } = await db.from("tasks").insert(dbTaskRows).select("id");
  if (taskInsertError || !createdTasks) return NextResponse.json({ error: taskInsertError?.message ?? "Draft feladatok mentése sikertelen." }, { status: 500 });
  const keys = createdTasks.map((task,index) => ({ task_id:task.id, expected_answer:tasksToInsert[index]._expected_answer, solution_md:tasksToInsert[index]._solution_md, grading_config:tasksToInsert[index]._grading_config }));
  const { error: keysError } = await db.from("task_answer_keys").insert(keys);
  if (keysError) {
    await db.from("tasks").delete().in("id",createdTasks.map(task=>task.id));
    return NextResponse.json({ error: "A privát válaszkulcs mentése sikertelen: " + keysError.message }, { status: 500 });
  }
  await db.from("admin_audit_log").insert({ admin_id:auth.user!.id,action:"ai_import_tasks_generated",entity_type:"exam_paper",entity_id:paper.id,details:{import_job_id:job.id,created_count:createdTasks.length,model,truncated,solution_guide_used:!!solution} });
  await db.from("import_jobs").update({ ai_parse_completed_at:new Date().toISOString(), ai_parse_task_count:createdTasks.length, processing_notes:`AI draft feladatvázak létrejöttek (${createdTasks.length} db). Admin ellenőrzés és publikálás szükséges.${truncated?" A forrás szöveg egy része csonkolt volt.":""}` }).eq("id",job.id);
  return NextResponse.json({ ok:true,created_count:createdTasks.length,model,truncated,solution_guide_used:!!solution,all_tasks_draft:true });
}
