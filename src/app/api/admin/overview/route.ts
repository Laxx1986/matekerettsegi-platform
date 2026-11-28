import { NextResponse } from "next/server";
import { requireRole } from "@/lib/server/auth";
import { createAdminClient } from "@/lib/supabase/admin";

export async function GET() {
  const auth = await requireRole(["admin"]);
  if (auth.status !== 200) return NextResponse.json({ error: "Admin jogosultság szükséges." }, { status: auth.status });
  const db = createAdminClient();
  const [profiles, teachers, papers, tasks, classes, attempts, imports, subscriptions] = await Promise.all([
    db.from("profiles").select("id", { count: "exact", head: true }),
    db.from("profiles").select("id", { count: "exact", head: true }).eq("role", "teacher"),
    db.from("exam_papers").select("id", { count: "exact", head: true }),
    db.from("tasks").select("id", { count: "exact", head: true }),
    db.from("classrooms").select("id", { count: "exact", head: true }),
    db.from("task_attempts").select("id", { count: "exact", head: true }),
    db.from("import_jobs").select("id", { count: "exact", head: true }),
    db.from("subscriptions").select("id", { count: "exact", head: true }).eq("status", "active")
  ]);
  return NextResponse.json({ users: profiles.count ?? 0, teachers: teachers.count ?? 0, papers: papers.count ?? 0, tasks: tasks.count ?? 0, classrooms: classes.count ?? 0, attempts: attempts.count ?? 0, imports: imports.count ?? 0, active_subscriptions: subscriptions.count ?? 0 });
}
