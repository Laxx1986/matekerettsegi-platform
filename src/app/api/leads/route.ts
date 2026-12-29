import { NextResponse } from "next/server";
import { createAdminClient } from "@/lib/supabase/admin";
import { LEAD_CONSENT, parseLead, type LeadLevel } from "@/lib/lead";
import { appOrigin } from "@/lib/server/app-origin";
import { leadToken } from "@/lib/server/lead-token";
import { mailConfigured, sendMail } from "@/lib/server/mail";
import { allowRequest, clientIp } from "@/lib/server/rate-limit";
import { verifyTurnstile } from "@/lib/server/turnstile";

const RESEND_AFTER_MS = 10 * 60 * 1000;
const FAILED = "Most nem sikerült, próbáld újra később.";

function mailText(level: LeadLevel, link: string) {
  return [
    "Szia!",
    `Kérted az ingyenes ${level === "emelt" ? "emelt szintű" : "középszintű"} feladatsort, itt tudod letölteni:`,
    link,
    "Elöl vannak a feladatok, a megoldások külön oldalakon, úgyhogy először csak az első két oldalt add oda neki.",
    "Ha nem te kérted, hagyd figyelmen kívül ezt a levelet, nem küldünk többet.",
    "Szép napot kívánok,\nDetti"
  ].join("\n\n");
}

export async function POST(request: Request) {
  if (!allowRequest(`lead:${clientIp(request)}`, 5, RESEND_AFTER_MS)) {
    return NextResponse.json({ error: "Túl sok kérés érkezett. Próbáld újra pár perc múlva." }, { status: 429 });
  }
  const body = await request.json().catch(() => null) as { token?: unknown } | null;
  const lead = parseLead(body);
  if (typeof lead === "string") return NextResponse.json({ error: lead }, { status: 400 });
  if (!await verifyTurnstile(body?.token, clientIp(request))) {
    return NextResponse.json({ error: "Az ellenőrzés nem sikerült. Próbáld újra." }, { status: 400 });
  }
  if (!mailConfigured()) return NextResponse.json({ error: FAILED }, { status: 503 });

  const db = createAdminClient();
  const source = `anyag-${lead.level}`;
  const { data: existing, error: readError } = await db.from("newsletter_subscribers")
    .select("id,source,updated_at").eq("email", lead.email).maybeSingle();
  if (readError) {
    console.error("Feliratkozás:", readError.message);
    return NextResponse.json({ error: FAILED }, { status: 500 });
  }
  // Ugyanarra a címre ne lehessen egymás után sok levelet küldetni.
  if (existing && existing.source === source && Date.now() - Date.parse(existing.updated_at) < RESEND_AFTER_MS) {
    return NextResponse.json({ ok: true });
  }

  try {
    const token = leadToken(lead.email, lead.level, process.env.SUPABASE_SERVICE_ROLE_KEY!);
    await sendMail(lead.email, "Itt a feladatsor, amit kértél", mailText(lead.level, `${appOrigin(request)}/szuloknek/ingyenes-anyag/letoltes?t=${token}`));
  } catch (error) {
    console.error("Feliratkozó levél:", error);
    return NextResponse.json({ error: FAILED }, { status: 502 });
  }

  // Meglévő címnél az állapot marad: a leiratkozott leiratkozva marad.
  const now = new Date().toISOString();
  const { error } = existing
    ? await db.from("newsletter_subscribers").update({ source, updated_at: now }).eq("id", existing.id)
    : await db.from("newsletter_subscribers").insert({ email: lead.email, status: "pending", source, consent_text: LEAD_CONSENT, updated_at: now });
  if (error && error.code !== "23505") console.error("Feliratkozás mentése:", error.message);
  return NextResponse.json({ ok: true });
}
