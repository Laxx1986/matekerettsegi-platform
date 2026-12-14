// Napi feladvány feltöltő: minden szintre legenerálja a mai (Europe/Budapest) feladványt,
// és beírja a public.daily_puzzles táblába. Újrafuttatható: a már meglévő sort nem írja felül.
//
// Használat:
//   node --experimental-strip-types --no-warnings scripts/generate-daily-puzzles.ts [--date YYYY-MM-DD] [--force] [--dry-run]
// Környezeti változók (a --dry-run nem kéri): NEXT_PUBLIC_SUPABASE_URL, SUPABASE_SERVICE_ROLE_KEY

import { PUZZLE_LEVELS, generateDailyPuzzle } from "../src/lib/daily-puzzle-generator.ts";

const args = process.argv.slice(2);
const flag = (name: string) => args.includes(name);
const option = (name: string) => {
  const i = args.indexOf(name);
  return i >= 0 ? args[i + 1] : undefined;
};

const parts = new Intl.DateTimeFormat("en-CA", {
  timeZone: "Europe/Budapest",
  year: "numeric",
  month: "2-digit",
  day: "2-digit",
  hour: "2-digit",
  hourCycle: "h23",
}).formatToParts(new Date());
const get = (t: string) => parts.find((p) => p.type === t)?.value ?? "";
const budapestToday = `${get("year")}-${get("month")}-${get("day")}`;
const budapestHour = Number(get("hour"));

const date = option("--date") ?? budapestToday;
if (!/^\d{4}-\d{2}-\d{2}$/.test(date)) {
  console.error(`Hibás dátum: ${date}`);
  process.exit(1);
}

// A GitHub Actions UTC-ben időzít, a nyári/téli időszámítás miatt kétszer indul. Hajnali 6 előtt nem csinál semmit.
if (!option("--date") && !flag("--force") && !flag("--dry-run") && budapestHour < 6) {
  console.log(`Budapesten most ${budapestHour} óra van, 6:00 előtt nem generálok. (--force felülírja.)`);
  process.exit(0);
}

const rows = PUZZLE_LEVELS.map((level) => {
  const p = generateDailyPuzzle(date, level);
  return {
    puzzle_date: date,
    level: p.level,
    title: p.title,
    statement_md: p.statement_md,
    hint_md: p.hint_md,
    final_answer: p.final_answer,
    solution_md: p.solution_md,
    status: "published" as const,
    source: `napi-generator:${p.kind}`,
  };
});

if (flag("--dry-run")) {
  console.log(JSON.stringify(rows, null, 2));
  process.exit(0);
}

const url = process.env.NEXT_PUBLIC_SUPABASE_URL;
const key = process.env.SUPABASE_SERVICE_ROLE_KEY;
if (!url || !key) {
  console.error("Hiányzik a NEXT_PUBLIC_SUPABASE_URL vagy a SUPABASE_SERVICE_ROLE_KEY.");
  process.exit(1);
}

const { createClient } = await import("@supabase/supabase-js");
const supabase = createClient(url, key, { auth: { persistSession: false } });
// ignoreDuplicates: a kézzel feltöltött vagy már generált sort nem írjuk felül.
const { data, error } = await supabase
  .from("daily_puzzles")
  .upsert(rows, { onConflict: "puzzle_date,level", ignoreDuplicates: true })
  .select("level");

if (error) {
  console.error("Feltöltési hiba:", error.message);
  process.exit(1);
}
const created = (data ?? []).map((r) => r.level);
console.log(`${date}: új sor ${created.length}/${rows.length} (${created.join(", ") || "mind már létezett"}).`);

// Megőrzés: a 30 napnál régebbi napi feladványokat töröljük (a felület is csak 30 napot mutat).
const { data: purged, error: purgeError } = await supabase.rpc("purge_old_daily_puzzles");
if (purgeError) {
  console.error("Takarítási hiba:", purgeError.message);
  process.exit(1);
}
console.log(`Törölt, 30 napnál régebbi sor: ${purged ?? 0}.`);
