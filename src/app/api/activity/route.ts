import { NextResponse } from "next/server";
import { requireRole } from "@/lib/server/auth";
import { createAdminClient } from "@/lib/supabase/admin";
import { materialKind } from "@/lib/activity-paths";

export async function POST(request: Request) {
  const auth = await requireRole(["user"]);
  if (auth.status !== 200) return new NextResponse(null, { status: 204 });
  const body = await request.json().catch(() => null) as { path?: unknown; view?: unknown; device?: unknown } | null;
  const path = typeof body?.path === "string" ? body.path : "";
  const device = body?.device === "mobile" ? "mobile" : "desktop";
  const minute = new Date();
  minute.setUTCSeconds(0, 0);

  const db = createAdminClient();
  const { error } = await db.from("activity_minutes")
    .upsert({ user_id: auth.user!.id, minute: minute.toISOString(), device }, { onConflict: "user_id,minute", ignoreDuplicates: true });
  if (error) console.error("Aktivitás mentése:", error.message);
  if (body?.view === true && materialKind(path)) {
    await db.from("activity_views").insert({ user_id: auth.user!.id, path });
  }
  return new NextResponse(null, { status: 204 });
}
