import { NextResponse } from "next/server";
import { EDITABLE_STATUSES, errorMessage, jsonError, requireAdmin } from "@/lib/newsletter/server";

type Context = { params: Promise<{ id: string }> };

export async function PATCH(request: Request, context: Context) {
  const gate = await requireAdmin();
  if (!gate.ok) return gate.response;
  const { id } = await context.params;
  const body = await request.json().catch(() => ({})) as { subject?: string; preview_text?: string; body_md?: string };

  const update: Record<string, string> = { updated_at: new Date().toISOString() };
  if (typeof body.subject === "string") update.subject = body.subject.slice(0, 200);
  if (typeof body.preview_text === "string") update.preview_text = body.preview_text.slice(0, 200);
  if (typeof body.body_md === "string") update.body_md = body.body_md.slice(0, 50_000);

  try {
    const { data, error } = await gate.db.from("newsletter_campaigns")
      .update(update)
      .eq("id", id)
      .in("status", [...EDITABLE_STATUSES])
      .select("*")
      .maybeSingle();
    if (error) throw error;
    if (!data) return jsonError("Ez a levél már nem szerkeszthető (elküldve vagy ütemezve).", 409);
    return NextResponse.json({ campaign: data });
  } catch (error) {
    return jsonError(errorMessage(error), 500);
  }
}

export async function DELETE(_request: Request, context: Context) {
  const gate = await requireAdmin();
  if (!gate.ok) return gate.response;
  const { id } = await context.params;
  const { data, error } = await gate.db.from("newsletter_campaigns")
    .delete()
    .eq("id", id)
    .eq("status", "draft")
    .select("id");
  if (error) return jsonError(error.message, 500);
  if (!data?.length) return jsonError("Csak piszkozat törölhető.", 409);
  return NextResponse.json({ ok: true });
}
