import { NextResponse } from "next/server";
import { requireRole } from "@/lib/server/auth";
import { createAdminClient } from "@/lib/supabase/admin";

export async function GET() {
  const auth = await requireRole(["admin"]);
  if (auth.status !== 200) {
    return NextResponse.json({ error: "Admin jogosultság szükséges." }, { status: auth.status });
  }

  const db = createAdminClient();
  const { data, error } = await db.from("billing_plans")
    .select("id,code,name,description,status,sort_order,access_exam_types,access_levels,billing_prices(*)")
    .in("code", ["felveteli", "kozep", "emelt"])
    .neq("status", "archived")
    .order("sort_order");

  if (error) return NextResponse.json({ error: error.message }, { status: 500 });
  return NextResponse.json({ plans: data ?? [] });
}
