import { NextResponse } from "next/server";
import { jsonError, requireAdmin } from "@/lib/newsletter/server";
import { parseLeadMailInput } from "@/lib/server/lead-mail-input";
import { sendLeadMail, siteOrigin } from "@/lib/server/lead-sequence";
import { mailConfigured } from "@/lib/server/mail";

type Context = { params: Promise<{ id: string }> };
const UUID = /^[0-9a-f-]{36}$/i;

export async function PATCH(request: Request, { params }: Context) {
  const gate = await requireAdmin();
  if (!gate.ok) return gate.response;
  const { id } = await params;
  if (!UUID.test(id)) return jsonError("Ismeretlen levél.", 404);
  const input = parseLeadMailInput(await request.json().catch(() => null));
  if (input.delay_days === null) return jsonError("A napok száma 0 és 365 közötti egész szám legyen.");

  const { data: current, error: readError } = await gate.db.from("lead_emails").select("kind,level").eq("id", id).maybeSingle();
  if (readError) return jsonError(readError.message, 500);
  if (!current) return jsonError("Ismeretlen levél.", 404);
  const delivery = current.kind === "delivery";
  if ((delivery || input.active) && (input.subject.length < 3 || input.body_md.trim().length < 20)) return jsonError("Adj meg tárgyat és levélszöveget.");
  if (delivery && !input.body_md.includes("{letoltes_link}")) return jsonError("A kísérő levélben benne kell lennie a {letoltes_link} helyőrzőnek, különben nem lehet letölteni az anyagot.");

  const { data, error } = await gate.db.from("lead_emails")
    .update({ ...input, ...(delivery ? { active: true, delay_days: 0 } : {}), updated_at: new Date().toISOString() })
    .eq("id", id).select("*").single();
  if (error) return jsonError(error.message, 500);
  return NextResponse.json({ email: data });
}

export async function DELETE(_request: Request, { params }: Context) {
  const gate = await requireAdmin();
  if (!gate.ok) return gate.response;
  const { id } = await params;
  if (!UUID.test(id)) return jsonError("Ismeretlen levél.", 404);
  const { error } = await gate.db.from("lead_emails").delete().eq("id", id).eq("kind", "followup");
  if (error) return jsonError(error.message, 500);
  return NextResponse.json({ ok: true });
}

// Próbaküldés a belépett admin saját címére, a mentett szöveggel.
export async function POST(_request: Request, { params }: Context) {
  const gate = await requireAdmin();
  if (!gate.ok) return gate.response;
  const { id } = await params;
  if (!UUID.test(id)) return jsonError("Ismeretlen levél.", 404);
  if (!mailConfigured()) return jsonError("A levélküldés nincs beállítva a szerveren.", 503);
  const to = gate.auth.profile?.email;
  if (!to) return jsonError("Nincs e-mail cím a profilodban.");
  const { data: mail, error } = await gate.db.from("lead_emails").select("*").eq("id", id).maybeSingle();
  if (error || !mail) return jsonError("Ismeretlen levél.", 404);
  try {
    const person = { email: to, firstName: "Anna", lastName: "Minta" };
    await sendLeadMail(mail, person, siteOrigin());
  } catch (sendError) {
    console.error("Próbalevél:", sendError);
    return jsonError("A próbalevél nem ment ki. A részletek a szerver naplójában vannak.", 502);
  }
  return NextResponse.json({ sentTo: to });
}
