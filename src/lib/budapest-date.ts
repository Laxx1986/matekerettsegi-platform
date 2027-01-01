/** Egy YYYY-MM-DD nap végét (23:59:59.999, Europe/Budapest) adja vissza ISO időpontként. */
export function budapestEndOfDay(date: string): string {
  if (!/^\d{4}-\d{2}-\d{2}$/.test(date)) throw new Error("A lejárati dátum formátuma YYYY-MM-DD legyen.");
  const parsed = new Date(`${date}T12:00:00Z`);
  if (Number.isNaN(parsed.getTime()) || parsed.toISOString().slice(0, 10) !== date) {
    throw new Error("Érvénytelen lejárati dátum.");
  }
  const parts = new Intl.DateTimeFormat("en-US", {
    timeZone: "Europe/Budapest",
    timeZoneName: "longOffset"
  }).formatToParts(parsed);
  const zone = parts.find(part => part.type === "timeZoneName")?.value ?? "GMT+01:00";
  const match = zone.match(/GMT([+-])(\d{1,2})(?::(\d{2}))?/);
  if (!match) throw new Error("A magyar időzóna nem határozható meg.");
  const minutes = (Number(match[2]) * 60 + Number(match[3] ?? 0)) * (match[1] === "-" ? -1 : 1);
  return new Date(Date.parse(`${date}T23:59:59.999Z`) - minutes * 60_000).toISOString();
}

/** A vásárlástól számított N hónap utolsó napjának vége. Rövidebb hónapnál a hónap utolsó napja. */
export function accessEndAfter(start: Date, months: number): string {
  const [year, month, day] = new Intl.DateTimeFormat("en-CA", { timeZone: "Europe/Budapest" }).format(start).split("-").map(Number);
  const lastDay = new Date(Date.UTC(year, month - 1 + months + 1, 0)).getUTCDate();
  return budapestEndOfDay(new Date(Date.UTC(year, month - 1 + months, Math.min(day, lastDay))).toISOString().slice(0, 10));
}
