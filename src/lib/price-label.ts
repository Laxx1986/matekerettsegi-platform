export const DURATIONS = [1, 3, 12] as const;

export const durationLabel = (months: number) => (months === 12 ? "1 év" : `${months} hónap`);

type Titled = { name: string | null; duration_months: number | null; interval: string };

/** Az ár megjelenített neve: az adminban adott név, ennek híján az időtartam. */
export function priceTitle(price: Titled) {
  if (price.name) return price.name;
  if (price.duration_months) return durationLabel(price.duration_months);
  if (price.interval === "month") return "Havi";
  if (price.interval === "three_month") return "3 havi";
  return "Hozzáférés";
}

/** Meddig tart a hozzáférés. A fizetés módját a tulajdonos kérésére nem írjuk ki. */
export function priceTerms(price: { interval: string; duration_months: number | null; access_until: string | null }) {
  if (price.interval === "month") return "Előfizetés, havonta megújul, és bármikor lemondható.";
  if (price.interval === "three_month") return "Előfizetés, 3 havonta megújul, és bármikor lemondható.";
  if (price.interval === "year") return "Előfizetés, évente megújul, és bármikor lemondható.";
  if (price.duration_months) return `Hozzáférés a vásárlástól számított ${durationLabel(price.duration_months)}ig.`;
  if (price.access_until) {
    const until = new Intl.DateTimeFormat("hu-HU", { timeZone: "Europe/Budapest", dateStyle: "long" }).format(new Date(price.access_until));
    return `A hozzáférés utolsó napja: ${until}`;
  }
  return "";
}
