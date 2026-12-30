// A B ág levelei: helyőrzők kitöltése és annak eldöntése, mi esedékes. Tiszta függvények.
import type { LeadLevel } from "./lead.ts";

export const PLACEHOLDERS = ["{keresztnev}", "{vezeteknev}", "{letoltes_link}", "{mintak_link}", "{csomagok_link}"] as const;

export type MailValues = { firstName?: string | null; lastName?: string | null; downloadUrl: string; origin: string };

export function fillPlaceholders(text: string, values: MailValues) {
  const map: Record<string, string> = {
    keresztnev: values.firstName?.trim() ?? "",
    vezeteknev: values.lastName?.trim() ?? "",
    letoltes_link: values.downloadUrl,
    mintak_link: `${values.origin}/mintafeladatok`,
    csomagok_link: `${values.origin}/szuloknek`
  };
  // Ha nincs név, a helyőrző előtti szóköz is eltűnik: "Szia {keresztnev}!" -> "Szia!"
  return text.replace(/( ?)\{(keresztnev|vezeteknev|letoltes_link|mintak_link|csomagok_link)\}/g,
    (_match, space: string, key: string) => map[key] ? space + map[key] : "");
}

export type SequenceMail = { id: string; level: LeadLevel; delay_days: number; active: boolean };
export type SequenceSubscriber = { id: string; source: string; lead_started_at: string };
export type SentMail = { subscriber_id: string; email_id: string; sent_at: string };

const HOUR = 3_600_000;

/** Feliratkozónként legfeljebb egy levél, és az előzőhöz képest legalább 20 óra múlva. */
export function dueMails<S extends SequenceSubscriber, M extends SequenceMail>(subscribers: S[], mails: M[], sent: SentMail[], now: number) {
  const ordered = mails.filter(mail => mail.active).sort((a, b) => a.delay_days - b.delay_days);
  const done = new Map<string, SentMail[]>();
  for (const row of sent) done.set(row.subscriber_id, [...(done.get(row.subscriber_id) ?? []), row]);

  const due: { subscriber: S; mail: M }[] = [];
  for (const subscriber of subscribers) {
    const history = done.get(subscriber.id) ?? [];
    if (history.some(row => now - Date.parse(row.sent_at) < 20 * HOUR)) continue;
    const started = Date.parse(subscriber.lead_started_at);
    const next = ordered.find(mail =>
      subscriber.source === `anyag-${mail.level}` &&
      !history.some(row => row.email_id === mail.id) &&
      started + mail.delay_days * 24 * HOUR <= now);
    if (next) due.push({ subscriber, mail: next });
  }
  return due;
}

/** Csak nappal küldünk (magyar idő szerint 9 és 20 óra között). */
export function inSendingHours(now: number) {
  const hour = Number(new Intl.DateTimeFormat("en-GB", { timeZone: "Europe/Budapest", hour: "2-digit", hourCycle: "h23" }).format(now));
  return hour >= 9 && hour < 20;
}
