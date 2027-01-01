// A B ág levelei: helyőrzők kitöltése és annak eldöntése, mi esedékes. Tiszta függvények.
import type { LeadLevel } from "./lead.ts";
import type { MailOffer } from "./lead-mail-prices.ts";

export const PRICE_KEYS = ["ar_mondat", "ar", "normal_ar", "legalacsonyabb_ar", "akcio_vege_ig", "akcio_vege", "hozzaferes_vege_ig", "hozzaferes_vege"] as const;
export const PLACEHOLDERS = ["{keresztnev}", "{vezeteknev}", "{letoltes_link}", "{mintak_link}", "{csomagok_link}", ...PRICE_KEYS.map(key => `{${key}}`)];

export type MailValues = { firstName?: string | null; lastName?: string | null; downloadUrl: string; origin: string; offer?: MailOffer | null };

const PRICE_PATTERN = new RegExp(`\\{(${PRICE_KEYS.join("|")})\\}|\\[(nincs_)?akcio\\]`);
/** Kell-e árat betölteni ehhez a szöveghez. */
export const usesPrices = (text: string) => PRICE_PATTERN.test(text);

export function fillPlaceholders(text: string, values: MailValues) {
  const map: Record<string, string> = {
    keresztnev: values.firstName?.trim() ?? "",
    vezeteknev: values.lastName?.trim() ?? "",
    letoltes_link: values.downloadUrl,
    mintak_link: `${values.origin}/mintafeladatok`,
    csomagok_link: `${values.origin}/szuloknek`,
    ...values.offer?.values
  };
  // [akcio]…[/akcio] csak futó akciónál, [nincs_akcio]…[/nincs_akcio] csak akció nélkül marad a levélben.
  const promo = values.offer?.promo ?? false;
  const blocks = text
    .replace(/\[(nincs_)?akcio\]([\s\S]*?)\[\/\1akcio\]/g, (_match, no: string | undefined, inner: string) => Boolean(no) !== promo ? inner.trim() : "")
    .replace(/\n{3,}/g, "\n\n");
  // Ha nincs érték, a helyőrző előtti szóköz is eltűnik: "Szia {keresztnev}!" -> "Szia!"
  return blocks.replace(/( ?)\{([a-z_]+)\}/g, (match, space: string, key: string) =>
    key in map || (PRICE_KEYS as readonly string[]).includes(key) ? (map[key] ? space + map[key] : "") : match);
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
