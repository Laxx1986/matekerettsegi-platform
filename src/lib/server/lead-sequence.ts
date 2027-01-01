import { dueMails, fillPlaceholders, inSendingHours, usesPrices, type MailValues, type SentMail } from "@/lib/lead-mail";
import type { MailOffer } from "@/lib/lead-mail-prices";
import { loadMailOffers } from "@/lib/server/lead-offer";
import type { LeadLevel } from "@/lib/lead";
import { renderLetterHtml } from "@/lib/newsletter/letter";
import { createAdminClient } from "@/lib/supabase/admin";
import { fetchAll } from "@/lib/server/fetch-all";
import { leadToken, unsubscribeToken } from "@/lib/server/lead-token";
import { mailConfigured, sendMail } from "@/lib/server/mail";

export type LeadMail = {
  id: string; level: LeadLevel; kind: "delivery" | "followup"; delay_days: number; active: boolean;
  subject: string; preview_text: string; body_md: string;
};

const REASON = "Azért kapod ezt a levelet, mert az EduUp oldalán ingyenes anyagot kértél.";

export function siteOrigin() {
  try { return new URL(process.env.NEXT_PUBLIC_APP_URL || "https://eduup.hu").origin; } catch { return "https://eduup.hu"; }
}

/** A kész levél: helyőrzők kitöltve, HTML és sima szöveg, leiratkozó linkkel. */
export function composeLeadMail(mail: Pick<LeadMail, "level" | "subject" | "preview_text" | "body_md">, person: { email: string; firstName?: string | null; lastName?: string | null }, origin: string, offer: MailOffer | null = null) {
  const secret = process.env.SUPABASE_SERVICE_ROLE_KEY!;
  const values: MailValues = {
    firstName: person.firstName,
    lastName: person.lastName,
    downloadUrl: `${origin}/szuloknek/ingyenes-anyag/letoltes?t=${leadToken(person.email, mail.level, secret)}`,
    origin,
    offer
  };
  const fill = (text: string) => fillPlaceholders(text, values);
  const subject = fill(mail.subject);
  const body = fill(mail.body_md);
  const unsubscribe = unsubscribeToken(person.email, secret);
  const page = `${origin}/leiratkozas?t=${unsubscribe}`;
  return {
    subject,
    text: `${body.replace(/\*\*/g, "").replace(/\[([^\]]+)\]\((https?:\/\/[^\s)]+)\)/g, "$1: $2")}\n\n${REASON}\nLeiratkozás: ${page}`,
    html: renderLetterHtml({ subject, previewText: fill(mail.preview_text), bodyMd: body }, { unsubscribeHref: page, reason: REASON }),
    headers: {
      "List-Unsubscribe": `<${origin}/api/leads/unsubscribe?t=${unsubscribe}>`,
      "List-Unsubscribe-Post": "List-Unsubscribe=One-Click"
    }
  };
}

export async function sendLeadMail(mail: Parameters<typeof composeLeadMail>[0], person: Parameters<typeof composeLeadMail>[1], origin: string) {
  let offer: MailOffer | null = null;
  if (usesPrices(`${mail.subject} ${mail.preview_text} ${mail.body_md}`)) {
    // Hiányzó árral inkább nem küldünk, mint hogy üres hely maradjon a levélben.
    offer = (await loadMailOffers())[mail.level] ?? null;
    if (!offer) throw new Error(`Nincs aktív ár a(z) ${mail.level} csomaghoz.`);
  }
  const message = composeLeadMail(mail, person, origin, offer);
  await sendMail(person.email, message.subject, message.text, { html: message.html, headers: message.headers });
}

let running = false;

/** Kiküldi az esedékes sorozatleveleket. Először lefoglalja a küldést, így egy levél nem mehet ki kétszer. */
export async function runLeadSequence(now = Date.now()) {
  if (running || !mailConfigured() || !inSendingHours(now)) return 0;
  running = true;
  try {
    const db = createAdminClient();
    const { data: mails, error } = await db.from("lead_emails").select("*").eq("kind", "followup").eq("active", true);
    if (error) throw error;
    if (!mails?.length) return 0;

    type Row = { id: string; email: string; source: string; lead_started_at: string; first_name: string | null; last_name: string | null };
    const subscribers = await fetchAll<Row>((from, to) => db.from("newsletter_subscribers")
      .select("id,email,source,lead_started_at,first_name,last_name")
      .eq("status", "subscribed").not("lead_started_at", "is", null).order("id").range(from, to));
    const sent = await fetchAll<SentMail>((from, to) => db.from("lead_email_sends")
      .select("subscriber_id,email_id,sent_at").order("subscriber_id").order("email_id").range(from, to));
    // Aki már előfizetett, annak nem küldünk további ajánlót.
    const { data: paying, error: payingError } = await db.from("subscriptions").select("user_id").in("status", ["active", "trialing", "past_due"]);
    if (payingError) throw payingError;
    const ids = (paying ?? []).map(row => row.user_id);
    const { data: buyers, error: buyersError } = ids.length
      ? await db.from("profiles").select("email").in("id", ids)
      : { data: [], error: null };
    if (buyersError) throw buyersError;
    const bought = new Set((buyers ?? []).map(row => String(row.email).toLowerCase()));

    let count = 0;
    const origin = siteOrigin();
    for (const { subscriber, mail } of dueMails(subscribers.filter(s => !bought.has(s.email)), mails as LeadMail[], sent, now).slice(0, 50)) {
      const claim = { subscriber_id: subscriber.id, email_id: mail.id };
      const { error: claimError } = await db.from("lead_email_sends").insert({ ...claim, sent_at: new Date(now).toISOString() });
      if (claimError) continue;
      try {
        await sendLeadMail(mail, { email: subscriber.email, firstName: subscriber.first_name, lastName: subscriber.last_name }, origin);
        count++;
      } catch (sendError) {
        console.error("Levélsorozat:", sendError instanceof Error ? sendError.message : sendError);
        await db.from("lead_email_sends").delete().match(claim);
      }
    }
    return count;
  } finally {
    running = false;
  }
}
