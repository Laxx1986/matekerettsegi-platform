import { timingSafeEqual } from "node:crypto";
import { NextResponse } from "next/server";
import { createAdminClient } from "@/lib/supabase/admin";

// A Brevo ide jelzi, ha valaki leiratkozott, visszapattant a címe vagy spamnek jelölte a levelet.
// Beállítás a Brevóban: Settings > Webhooks > Marketing, URL:
//   https://<domain>/api/newsletter/brevo-webhook?token=<BREVO_WEBHOOK_SECRET>
// Események: Unsubscribed, Hard bounce, Marked as spam.

const STATUS_BY_EVENT: Record<string, "unsubscribed" | "bounced" | "complained"> = {
  unsubscribed: "unsubscribed",
  unsubscribe: "unsubscribed",
  hard_bounce: "bounced",
  hardbounce: "bounced",
  spam: "complained",
  complaint: "complained"
};

function tokenMatches(given: string | null, expected: string) {
  if (!given) return false;
  const a = Buffer.from(given);
  const b = Buffer.from(expected);
  return a.length === b.length && timingSafeEqual(a, b);
}

export async function POST(request: Request) {
  const secret = process.env.BREVO_WEBHOOK_SECRET;
  if (!secret) return NextResponse.json({ error: "Webhook nincs beállítva." }, { status: 503 });
  if (!tokenMatches(new URL(request.url).searchParams.get("token"), secret)) {
    return NextResponse.json({ error: "Érvénytelen token." }, { status: 401 });
  }

  const payload = await request.json().catch(() => null) as unknown;
  const events = (Array.isArray(payload) ? payload : [payload]) as { event?: string; email?: string }[];
  const db = createAdminClient();
  let updated = 0;

  for (const item of events.slice(0, 500)) {
    const status = STATUS_BY_EVENT[String(item?.event ?? "").toLowerCase().replace(/[\s-]/g, "_")]
      ?? STATUS_BY_EVENT[String(item?.event ?? "").toLowerCase()];
    const email = typeof item?.email === "string" ? item.email.trim().toLowerCase() : "";
    if (!status || !email) continue;
    const now = new Date().toISOString();
    const { data } = await db.from("newsletter_subscribers")
      .update({ status, unsubscribed_at: now, updated_at: now })
      .eq("email", email)
      .eq("status", "subscribed")
      .select("id");
    updated += data?.length ?? 0;
  }

  return NextResponse.json({ ok: true, updated });
}
