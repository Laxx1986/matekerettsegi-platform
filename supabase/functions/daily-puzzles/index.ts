// Napi feladvány: minden nap 6:00-kor (Europe/Budapest) a pg_cron hívja.
// Szintenként legenerálja a mai (és a hiányzó utolsó 2 nap) feladványát, a 30 napnál régebbieket törli.
// A SUPABASE_URL és a SUPABASE_SERVICE_ROLE_KEY a Supabase által automatikusan elérhető.
// A függvény idempotens: meglévő sort nem ír felül, így a nyilvános hívása ártalmatlan.
// A generátor forrása: src/lib/daily-puzzle-generator.ts (a két másolatnak egyeznie kell).
import { createClient } from "npm:@supabase/supabase-js@2";
import { PUZZLE_LEVELS, generateDailyPuzzle } from "./daily-puzzle-generator.ts";

function budapestNow() {
  const parts = new Intl.DateTimeFormat("en-CA", {
    timeZone: "Europe/Budapest",
    year: "numeric",
    month: "2-digit",
    day: "2-digit",
    hour: "2-digit",
    hourCycle: "h23",
  }).formatToParts(new Date());
  const get = (t: string) => parts.find((p) => p.type === t)?.value ?? "";
  return { date: `${get("year")}-${get("month")}-${get("day")}`, hour: Number(get("hour")) };
}

function addDays(iso: string, n: number): string {
  const d = new Date(`${iso}T00:00:00Z`);
  d.setUTCDate(d.getUTCDate() + n);
  return d.toISOString().slice(0, 10);
}

Deno.serve(async (req) => {
  const url = new URL(req.url);
  const force = url.searchParams.get("force") === "1";
  const { date: today, hour } = budapestNow();

  // A cron UTC-ben megy (téli és nyári idő miatt kétszer): hajnali 6 előtt nem csinál semmit.
  if (!force && hour < 6) {
    return Response.json({ ok: true, skipped: `Budapesten most ${hour} óra van` });
  }

  const supabase = createClient(Deno.env.get("SUPABASE_URL")!, Deno.env.get("SUPABASE_SERVICE_ROLE_KEY")!, {
    auth: { persistSession: false },
  });

  const dates = [addDays(today, -2), addDays(today, -1), today];
  const rows = dates.flatMap((date) =>
    PUZZLE_LEVELS.map((level) => {
      const p = generateDailyPuzzle(date, level);
      return {
        puzzle_date: date,
        level: p.level,
        title: p.title,
        statement_md: p.statement_md,
        hint_md: p.hint_md,
        final_answer: p.final_answer,
        solution_md: p.solution_md,
        status: "published",
        source: `napi-generator:${p.kind}`,
      };
    })
  );

  const { data, error } = await supabase
    .from("daily_puzzles")
    .upsert(rows, { onConflict: "puzzle_date,level", ignoreDuplicates: true })
    .select("puzzle_date, level");
  if (error) return Response.json({ ok: false, error: error.message }, { status: 500 });

  const { data: purged, error: purgeError } = await supabase.rpc("purge_old_daily_puzzles");
  if (purgeError) return Response.json({ ok: false, error: purgeError.message }, { status: 500 });

  return Response.json({ ok: true, today, created: data?.length ?? 0, purged: purged ?? 0 });
});
