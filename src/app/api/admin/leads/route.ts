import { NextResponse } from "next/server";
import { jsonError, requireAdmin } from "@/lib/newsletter/server";

export async function GET() {
  const gate = await requireAdmin();
  if (!gate.ok) return gate.response;
  const { data, error } = await gate.db.from("newsletter_subscribers")
    .select("id,email,first_name,last_name,status,source,created_at,consented_at")
    .like("source", "anyag-%")
    .order("created_at", { ascending: false })
    .limit(1000);
  if (error) return jsonError(error.message, 500);
  return NextResponse.json({ leads: data ?? [] });
}
