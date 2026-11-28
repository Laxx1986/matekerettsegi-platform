import { NextResponse } from "next/server";
import { requireRole } from "@/lib/server/auth";
import { createAdminClient } from "@/lib/supabase/admin";

export async function GET() {
  const auth = await requireRole(["admin"]);
  if (auth.status !== 200) return NextResponse.json({ error: "Admin jogosultság szükséges." }, { status: auth.status });
  const db = createAdminClient();
  const { data, error } = await db.from("import_jobs").select("id,original_filename,source_type,source_url,status,processing_notes,created_at,source_storage_path,ai_parse_completed_at,ai_parse_task_count").order("created_at", { ascending: false }).limit(100);
  if (error) return NextResponse.json({ error: error.message }, { status: 500 });
  return NextResponse.json({ jobs: data });
}

export async function POST(request: Request) {
  const auth = await requireRole(["admin"]);
  if (auth.status !== 200) return NextResponse.json({ error: "Admin jogosultság szükséges." }, { status: auth.status });
  const db = createAdminClient();
  const contentType = request.headers.get("content-type") ?? "";
  if (contentType.includes("multipart/form-data")) {
    const form = await request.formData();
    const file = form.get("file");
    if (!(file instanceof File) || file.type !== "application/pdf" || file.size > 40 * 1024 * 1024) {
      return NextResponse.json({ error: "PDF fájl szükséges (legfeljebb 40 MB)." }, { status: 400 });
    }
    const jobId = crypto.randomUUID();
    const path = `source/${auth.user!.id}/${jobId}/${file.name.replace(/[^\p{L}\p{N}._-]/gu,"_")}`;
    const { error: uploadError } = await db.storage.from("exam-source-files").upload(path, file, { contentType: "application/pdf", upsert: false });
    if (uploadError) return NextResponse.json({ error: uploadError.message }, { status: 500 });
    const { data, error } = await db.from("import_jobs").insert({ id: jobId, original_filename: file.name, source_storage_path: path, source_type: "pdf", created_by: auth.user!.id, status: "uploaded" }).select().single();
    if (error) return NextResponse.json({ error: error.message }, { status: 500 });
    return NextResponse.json({ job: data });
  }
  const body = await request.json().catch(() => null) as { url?: string; title?: string } | null;
  let parsed: URL;
  try { parsed = new URL(body?.url ?? ""); } catch { return NextResponse.json({ error: "Érvényes weboldal URL szükséges." }, { status: 400 }); }
  if (!["https:","http:"].includes(parsed.protocol) || parsed.username || parsed.password) return NextResponse.json({ error: "Csak http/https URL engedélyezett." }, { status: 400 });
  const jobId = crypto.randomUUID();
  const { data, error } = await db.from("import_jobs").insert({ id: jobId, original_filename: body?.title?.trim() || parsed.hostname, source_storage_path: `web-source/${auth.user!.id}/${jobId}`, source_type: "webpage", source_url: parsed.toString(), source_metadata: { hostname: parsed.hostname }, created_by: auth.user!.id, status: "uploaded" }).select().single();
  if (error) return NextResponse.json({ error: error.message }, { status: 500 });
  return NextResponse.json({ job: data });
}
