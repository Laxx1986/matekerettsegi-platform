import { NextResponse } from "next/server";
import { requireRole } from "@/lib/server/auth";
import { createAdminClient } from "@/lib/supabase/admin";

export async function GET() {
  const auth = await requireRole(["admin"]);
  if (auth.status !== 200) {
    return NextResponse.json({ error: "Admin jogosultság szükséges." }, { status: auth.status });
  }

  const db = createAdminClient();
  const [users, papers, tasks, attempts, imports, subscriptions, freeGrants] = await Promise.all([
    db.from("profiles").select("id", { count: "exact", head: true }).eq("role", "user"),
    db.from("exam_papers").select("id", { count: "exact", head: true }),
    db.from("tasks").select("id", { count: "exact", head: true }),
    db.from("task_attempts").select("id", { count: "exact", head: true }),
    db.from("import_jobs").select("id", { count: "exact", head: true }),
    db.from("subscriptions").select("id", { count: "exact", head: true }).in("status", ["active", "trialing", "past_due"]),
    db.from("manual_access_grants").select("id", { count: "exact", head: true }).is("revoked_at", null)
  ]);

  const failed = [users, papers, tasks, attempts, imports, subscriptions, freeGrants].find(result => result.error);
  if (failed?.error) {
    return NextResponse.json({ error: failed.error.message }, { status: 500 });
  }

  return NextResponse.json({
    users: users.count ?? 0,
    papers: papers.count ?? 0,
    tasks: tasks.count ?? 0,
    attempts: attempts.count ?? 0,
    imports: imports.count ?? 0,
    active_subscriptions: subscriptions.count ?? 0,
    free_access_grants: freeGrants.count ?? 0
  });
}
