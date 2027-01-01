// Adagolt megnyitás: az árhoz tartozó ütem és a zárt elemek szövegei.
export type UnlockPlan = {
  day1_sets: number; day1_percent: number;
  day8_sets: number; day8_percent: number;
  weekly_sets: number;
  lock_tasks: boolean;
};

export const DEFAULT_UNLOCK: UnlockPlan = { day1_sets: 2, day1_percent: 10, day8_sets: 2, day8_percent: 20, weekly_sets: 3, lock_tasks: true };

const LIMITS = { day1_sets: [1, 100], day1_percent: [0, 100], day8_sets: [0, 100], day8_percent: [0, 100], weekly_sets: [1, 100] } as const;

/** null: minden azonnal nyitva. undefined: hibás adat. */
export function parseUnlock(value: unknown): UnlockPlan | null | undefined {
  if (value === null) return null;
  if (typeof value !== "object" || !value) return undefined;
  const input = value as Record<string, unknown>;
  const plan = { lock_tasks: input.lock_tasks !== false } as UnlockPlan;
  for (const [key, [min, max]] of Object.entries(LIMITS)) {
    const number = Number(input[key]);
    if (!Number.isInteger(number) || number < min || number > max) return undefined;
    plan[key as keyof typeof LIMITS] = number;
  }
  return plan;
}

/** A vásárlás előtt kiírt mondat. */
export function unlockSummary(plan: UnlockPlan | null | undefined) {
  if (!plan) return "";
  return `A feladatsorok fokozatosan nyílnak: induláskor ${plan.day1_sets}, a 8. naptól ${plan.day1_sets + plan.day8_sets}, a 15. naptól pedig hetente még ${plan.weekly_sets}. Az első heti nyitás legkorábban az elállási határidő utáni napon indul.`;
}

const MONTHS = ["január", "február", "március", "április", "május", "június", "július", "augusztus", "szeptember", "október", "november", "december"];
// A nap sorszámához illő rag: elsején, 2-án, 4-én...
const ON_A = new Set([2, 3, 6, 8, 13, 16, 18, 20, 23, 26, 28, 30]);

/** "2027-01-08" → "január 8-án" */
export function onDay(date: string) {
  const [, month, day] = date.split("-").map(Number);
  return `${MONTHS[month - 1]} ${day}-${day === 1 || !ON_A.has(day) ? "én" : "án"}`;
}

export function lockedText(item: { opens_on: string | null; after_access: boolean }) {
  if (item.after_access || !item.opens_on) return "Ezt neked tartogatjuk. Hosszabbítás után folytatódik.";
  const day = onDay(item.opens_on);
  return `Ezt neked tartogatjuk. ${day[0].toUpperCase()}${day.slice(1)} nyílik.`;
}

export type LockedSet = {
  id: string; level: "felveteli" | "kozep" | "emelt"; title: string; year: number;
  opens_on: string | null; after_access: boolean; tasks: number; topics: Record<string, number>;
};
