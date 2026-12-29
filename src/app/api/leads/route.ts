import { NextResponse } from "next/server";
import { createAdminClient } from "@/lib/supabase/admin";
import { LEAD_CONSENT, parseLead } from "@/lib/lead";

export async function POST(request: Request) {
  const body = await request.json().catch(() => null) as { website?: unknown } | null;
  // Rejtett mező: ember nem látja, a kitöltő robot viszont igen.
  if (body?.website) return NextResponse.json({ ok: true });
  const lead = parseLead(body);
  if (typeof lead === "string") return NextResponse.json({ error: lead }, { status: 400 });

  // Ha a cím már szerepel, nem írjuk felül: a leiratkozott cím leiratkozva marad.
  const { error } = await createAdminClient().from("newsletter_subscribers").insert({
    email: lead.email,
    status: "subscribed",
    source: `anyag-${lead.level}`,
    consent_text: LEAD_CONSENT,
    consented_at: new Date().toISOString()
  });
  if (error && error.code !== "23505") {
    console.error("Feliratkozás:", error.message);
    return NextResponse.json({ error: "Most nem sikerült, próbáld újra később." }, { status: 500 });
  }
  return NextResponse.json({ ok: true });
}
