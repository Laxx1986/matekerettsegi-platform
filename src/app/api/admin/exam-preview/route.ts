import { NextResponse } from "next/server";
import { requireRole } from "@/lib/server/auth";
import { createAdminClient } from "@/lib/supabase/admin";

export const runtime = "nodejs";

/** Admin-only assessment preview. Answer keys are never sent to student routes. */
export async function GET(request: Request) {
  const auth = await requireRole(["admin"]);
  if (auth.status !== 200) return NextResponse.json({ error: "Admin jogosultság szükséges." }, { status: auth.status });
  const paperId = new URL(request.url).searchParams.get("paperId");
  if (!paperId) return NextResponse.json({ error: "Feladatsor-azonosító hiányzik." }, { status: 400 });
  const db = createAdminClient();
  const { data: paper, error: paperError } = await db.from("exam_papers")
    .select("id,title,year,session,exam_type,subject,status,rights_status")
    .eq("id", paperId).single();
  if (paperError || !paper) return NextResponse.json({ error: "Feladatsor nem található." }, { status: 404 });
  const { data: tasks, error } = await db.from("tasks")
    .select("id,task_number,title,statement_md,statement_json,answer_type,max_points,source_page,status,task_answer_keys(expected_answer,solution_md,grading_config)")
    .eq("paper_id", paperId).order("task_number", { ascending: true });
  if (error) return NextResponse.json({ error: error.message }, { status: 500 });
  const safeTasks = (tasks ?? []).map((task) => {
    const key = Array.isArray(task.task_answer_keys) ? task.task_answer_keys[0] : task.task_answer_keys;
    return { ...task, answer_key: key ?? null, task_answer_keys: undefined };
  });
  return NextResponse.json({ paper, tasks: safeTasks });
}
