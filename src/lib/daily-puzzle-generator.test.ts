import assert from "node:assert/strict";
import { test } from "node:test";
import { PUZZLE_LEVELS, generateDailyPuzzle, listKinds } from "./daily-puzzle-generator.ts";

function addDays(iso: string, n: number): string {
  const d = new Date(`${iso}T00:00:00Z`);
  d.setUTCDate(d.getUTCDate() + n);
  return d.toISOString().slice(0, 10);
}

test("két év minden napjára és szintjére hibátlanul generál (a generátor belső ellenőrzése nem dob)", () => {
  for (const level of PUZZLE_LEVELS) {
    for (let i = 0; i < 730; i++) {
      const p = generateDailyPuzzle(addDays("2026-12-15", i), level);
      assert.ok(p.title && p.statement_md && p.final_answer && p.solution_md.startsWith("## Megoldás"));
      assert.ok(!/[–—]/.test(p.statement_md + p.solution_md + p.final_answer), "nincs hosszú kötőjel");
      assert.ok(!/NaN|undefined|Infinity/.test(JSON.stringify(p)), `${level} ${i}`);
    }
  }
});

test("ugyanarra a napra és szintre ugyanazt adja", () => {
  for (const level of PUZZLE_LEVELS) {
    assert.deepEqual(generateDailyPuzzle("2026-12-15", level), generateDailyPuzzle("2026-12-15", level));
  }
});

test("egymást követő napokon nem ismétlődik a típus, és minden típus sorra kerül", () => {
  for (const level of PUZZLE_LEVELS) {
    const seen = new Set<string>();
    let prev = "";
    for (let i = 0; i < 40; i++) {
      const p = generateDailyPuzzle(addDays("2026-12-15", i), level);
      assert.notEqual(p.kind, prev);
      prev = p.kind;
      seen.add(p.kind);
    }
    assert.equal(seen.size, listKinds(level).length);
  }
});
