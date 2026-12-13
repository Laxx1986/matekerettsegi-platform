import { NextResponse } from "next/server";
import { errorMessage, jsonError, requireAdmin, syncSubscribers } from "@/lib/newsletter/server";

export async function GET() {
  const gate = await requireAdmin();
  if (!gate.ok) return gate.response;
  const { data, error } = await gate.db.from("newsletter_subscribers")
    .select("id,email,status,source,consented_at,unsubscribed_at,synced_at,created_at")
    .order("created_at", { ascending: false })
    .limit(500);
  if (error) return jsonError(error.message, 500);
  return NextResponse.json({ subscribers: data ?? [] });
}

/** Admin leiratkoztat valakit (pl. levélben kérte). Visszairatkozást innen nem engedünk: ahhoz új hozzájárulás kell. */
export async function PATCH(request: Request) {
  const gate = await requireAdmin();
  if (!gate.ok) return gate.response;
  const body = await request.json().catch(() => ({})) as { id?: string };
  if (!body.id) return jsonError("Hiányzó azonosító.");
  const now = new Date().toISOString();
  const { data, error } = await gate.db.from("newsletter_subscribers")
    .update({ status: "unsubscribed", unsubscribed_at: now, updated_at: now })
    .eq("id", body.id)
    .eq("status", "subscribed")
    .select("id")
    .maybeSingle();
  if (error) return jsonError(error.message, 500);
  if (!data) return jsonError("A cím már nincs feliratkozva.", 409);
  return NextResponse.json({ ok: true });
}

/** Kézi szinkron a Brevo listával. */
export async function POST() {
  const gate = await requireAdmin();
  if (!gate.ok) return gate.response;
  try {
    const result = await syncSubscribers(gate.db);
    return NextResponse.json({ ok: true, ...result });
  } catch (error) {
    return jsonError(errorMessage(error), 502);
  }
}
