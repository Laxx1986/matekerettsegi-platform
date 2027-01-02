// Előfizetői levelek: a fajták és a helyőrzők kitöltése.
export const SUBSCRIBER_KINDS = [
  ["payment_failed", "Sikertelen levonás", "Azonnal megy, amikor a megújítás díját nem sikerül levonni."],
  ["access_restricted", "Fiók korlátozva", "72 órával a sikertelen levonás után, ha addig sem sikerült fizetni."],
  ["cancel_confirmed", "Lemondás visszaigazolása", "A lemondás után azonnal."],
  ["expiry_7", "Lejárat előtt 1 héttel", "Csak annak, aki lemondta."],
  ["expiry_3", "Lejárat előtt 3 nappal", "Csak annak, aki lemondta."]
] as const;

export type SubscriberKind = (typeof SUBSCRIBER_KINDS)[number][0];
export type SubscriberTemplate = { kind: SubscriberKind; subject: string; body_md: string; active: boolean; coupon_huf: number | null };

export const PLACEHOLDERS = ["csomag", "lejarat", "korlatozas_napja", "fizetes_link", "elofizetes_link", "kupon", "kupon_osszeg", "kupon_hatarido"] as const;
export type SubscriberValues = Partial<Record<(typeof PLACEHOLDERS)[number], string>>;

/** Kitölti a helyőrzőket. Kupon nélkül a kuponos sorok kimaradnak. */
export function fillSubscriberText(text: string, values: SubscriberValues) {
  return text.split("\n")
    .filter(line => values.kupon || !/\{\{kupon(_osszeg|_hatarido)?\}\}/.test(line))
    .join("\n")
    .replace(/\{\{([a-z_0-9]+)\}\}/g, (all, key: string) => (PLACEHOLDERS as readonly string[]).includes(key) ? values[key as keyof SubscriberValues] ?? "" : all)
    .replace(/\n{3,}/g, "\n\n");
}

export const unknownPlaceholders = (text: string) =>
  [...text.matchAll(/\{\{([^}]*)\}\}/g)].map(match => match[1]).filter(key => !(PLACEHOLDERS as readonly string[]).includes(key));

const DAY = 86_400_000;

/** Melyik lejárati levél esedékes egy lemondott előfizetésnél. */
export function dueExpiryKind(periodEnd: string, now = Date.now()): "expiry_7" | "expiry_3" | null {
  const left = Date.parse(periodEnd) - now;
  if (left <= 0 || left > 7 * DAY) return null;
  return left <= 3 * DAY ? "expiry_3" : "expiry_7";
}
