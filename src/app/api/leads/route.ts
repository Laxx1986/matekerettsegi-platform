import { NextResponse } from "next/server";
import { createAdminClient } from "@/lib/supabase/admin";
import { LEAD_CONSENT, parseLead } from "@/lib/lead";
import { appOrigin } from "@/lib/server/app-origin";
import { sendLeadMail } from "@/lib/server/lead-sequence";
import { mailConfigured } from "@/lib/server/mail";
import { allowRequest, clientIp } from "@/lib/server/rate-limit";
import { verifyTurnstile } from "@/lib/server/turnstile";

const RESEND_AFTER_MS = 10 * 60 * 1000;
const FAILED = "Most nem sikerült, próbáld újra később.";

// Ha az admin szöveg nem érhető el, ez megy ki, hogy az anyag akkor is megérkezzen.
const FALLBACK = {
  subject: "Itt a feladatsor, amit kértél",
  preview_text: "A megoldások külön oldalakon vannak.",
  body_md: "Szia {keresztnev}!\n\nItt tudod letölteni a feladatsort:\n\n[Letöltöm a feladatsort]({letoltes_link})\n\nSzép napot kívánok,\nLaci"
};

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
    .select("id,source,updated_at,status,first_name,last_name").eq("email", lead.email).maybeSingle();
  if (readError) {
    console.error("Feliratkozás:", readError.message);
    return NextResponse.json({ error: FAILED }, { status: 500 });
  }
  // Ugyanarra a címre ne lehessen egymás után sok levelet küldetni.
  if (existing && existing.source === source && Date.now() - Date.parse(existing.updated_at) < RESEND_AFTER_MS) {
    return NextResponse.json({ ok: true });
  }

  const { data: template, error: templateError } = await db.from("lead_emails")
    .select("subject,preview_text,body_md").eq("level", lead.level).eq("kind", "delivery").maybeSingle();
  if (templateError) console.error("Kísérő levél:", templateError.message);
  try {
    await sendLeadMail({ level: lead.level, ...(template ?? FALLBACK) },
      { email: lead.email, firstName: lead.firstName, lastName: lead.lastName }, appOrigin(request));
  } catch (error) {
    console.error("Feliratkozó levél:", error);
    return NextResponse.json({ error: FAILED }, { status: 502 });
  }

  // Meglévő címnél az állapot marad: a leiratkozott leiratkozva marad.
  const now = new Date().toISOString();
  // Megerősített címnél a már megadott nevet nem írjuk felül, mert a kérést bárki elküldheti a címmel.
  const keep = existing && existing.status !== "pending" && existing.first_name;
  const name = keep ? {} : { first_name: lead.firstName, last_name: lead.lastName };
  const { error } = existing
    ? await db.from("newsletter_subscribers").update({ source, ...name, updated_at: now }).eq("id", existing.id)
    : await db.from("newsletter_subscribers").insert({ email: lead.email, status: "pending", source, consent_text: LEAD_CONSENT, ...name, updated_at: now });
  if (error && error.code !== "23505") console.error("Feliratkozás mentése:", error.message);
  return NextResponse.json({ ok: true });
}
