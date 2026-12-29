import { NextResponse } from "next/server";
import { createAdminClient } from "@/lib/supabase/admin";
import { gradeSample, type AnswerKey } from "@/lib/sample-grading";

// Belépés nélkül hívható, ezért kizárólag az ingyenes mintasorok feladatait javítja. Semmit nem ment.
export async function POST(request: Request) {
  const body = await request.json().catch(() => null) as { task_id?: unknown; answer?: unknown } | null;
  const taskId = typeof body?.task_id === "string" && /^[0-9a-f-]{36}$/i.test(body.task_id) ? body.task_id : "";
  const answer = typeof body?.answer === "string" ? body.answer.slice(0, 200) : "";
  if (!taskId || !answer.trim()) return NextResponse.json({ error: "Írd be a választ." }, { status: 400 });

  const db = createAdminClient();
  const { data: task } = await db.from("tasks")
    .select("id,answer_type,max_points,exam_papers!inner(is_free_sample,status)")
    .eq("id", taskId).eq("status", "published")
    .eq("exam_papers.is_free_sample", true).eq("exam_papers.status", "published")
    .maybeSingle();
  if (!task) return NextResponse.json({ error: "Ez a feladat nem része az ingyenes mintának." }, { status: 404 });
  const { data: key } = await db.from("task_answer_keys").select("expected_answer,grading_config,solution_md").eq("task_id", taskId).maybeSingle();
  const correct = key ? gradeSample(task.answer_type, key as AnswerKey, answer) : null;
  if (correct === null) return NextResponse.json({ error: "Ez a feladat itt most nem javítható." }, { status: 500 });
  return NextResponse.json({ correct, points: correct ? Number(task.max_points) : 0, max: Number(task.max_points), solution: key!.solution_md ?? "" });
}
