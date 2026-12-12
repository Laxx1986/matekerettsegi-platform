// Futtatás: npm run test:scoring
import assert from "node:assert/strict";
import { test } from "node:test";
import {
  computeExamScore,
  defaultExcluded,
  groupOf,
  parseScoringRules,
  resolveExcluded,
  toggleExcluded
} from "./exam-scoring.ts";

const kozepRaw = { official_max: 100, choice_groups: [{ id: "II.B", label: "II. rész B", groups: ["16", "17", "18"], count: 2 }] };
const emeltRaw = { official_max: 115, choice_groups: [{ id: "II", label: "II. rész", groups: ["5", "6", "7", "8", "9"], count: 4 }] };

// A feladatsorok tényleges pontszerkezete az adatbázisból: közép 117, emelt 131, felvételi 50.
const kozepMax = [2, 2, 2, 2, 2, 2, 3, 3, 2, 3, 3, 4, 12, 12, 12, 17, 17, 17].map((max, i) => ({ group: String(i + 1), max }));
const emeltMax = [13, 14, 12, 12, 16, 16, 16, 16, 16].map((max, i) => ({ group: String(i + 1), max }));
const felvMax = [4, 4, 4, 5, 5, 5, 6, 5, 6, 6].map((max, i) => ({ group: String(i + 1), max }));
const full = (m: { group: string; max: number }[]) => m.map(x => ({ group: x.group, points: x.max }));

test("a nyers adatösszeg a hibás 117 és 131 volt", () => {
  assert.equal(kozepMax.reduce((s, m) => s + m.max, 0), 117);
  assert.equal(emeltMax.reduce((s, m) => s + m.max, 0), 131);
});

test("középszint: minden feladat megoldva, nincs jelölés, az utolsó (18) marad ki, maximum 100", () => {
  const rules = parseScoringRules(kozepRaw);
  const excluded = resolveExcluded(rules, null);
  assert.deepEqual(excluded, ["18"]);
  const s = computeExamScore(kozepMax, full(kozepMax), excluded);
  assert.equal(s.officialMax, 100);
  assert.equal(s.officialEarned, 100);
  assert.equal(s.practiceEarned, 17);
});

test("emelt szint: minden megoldva, az utolsó (9) marad ki, maximum 115", () => {
  const rules = parseScoringRules(emeltRaw);
  const s = computeExamScore(emeltMax, full(emeltMax), resolveExcluded(rules, undefined));
  assert.equal(s.officialMax, 115);
  assert.equal(s.officialEarned, 115);
  assert.deepEqual(s.excludedGroups, ["9"]);
});

test("a diák jelölése érvényesül: a 16. feladat kimarad, a 18. számít", () => {
  const rules = parseScoringRules(kozepRaw);
  const excluded = resolveExcluded(rules, ["16"]);
  assert.deepEqual(excluded, ["16"]);
  const s = computeExamScore(kozepMax, full(kozepMax), excluded);
  assert.equal(s.officialEarned, 100);
  assert.equal(s.practiceEarned, 17);
});

test("egyetlen válasz sincs: 0 pont, a maximum akkor is 100 és 115", () => {
  const k = computeExamScore(kozepMax, [], defaultExcluded(parseScoringRules(kozepRaw)));
  const e = computeExamScore(emeltMax, [], defaultExcluded(parseScoringRules(emeltRaw)));
  assert.deepEqual([k.officialEarned, k.officialMax], [0, 100]);
  assert.deepEqual([e.officialEarned, e.officialMax], [0, 115]);
});

test("a választhatóból több is megoldva: a kihagyott feladat pontja nem emeli a hivatalos pontot", () => {
  const rules = parseScoringRules(kozepRaw);
  const results = [{ group: "13", points: 12 }, { group: "16", points: 17 }, { group: "17", points: 17 }, { group: "18", points: 17 }];
  const s = computeExamScore(kozepMax, results, resolveExcluded(rules, ["17"]));
  assert.equal(s.officialEarned, 12 + 17 + 17);
  assert.equal(s.practiceEarned, 17);
});

test("érvénytelen jelölés (több a megengedettnél, ismeretlen szám) az alapértelmezésre esik vissza", () => {
  const rules = parseScoringRules(kozepRaw);
  assert.deepEqual(resolveExcluded(rules, ["16", "17"]), ["18"]);
  assert.deepEqual(resolveExcluded(rules, ["99"]), ["18"]);
  assert.deepEqual(resolveExcluded(rules, []), ["18"]);
});

test("a jelölés átkapcsolása: csere és visszavonás", () => {
  const rules = parseScoringRules(kozepRaw);
  assert.deepEqual(toggleExcluded(rules, ["18"], "16"), ["16"]);
  assert.deepEqual(toggleExcluded(rules, ["16"], "16"), []);
  assert.deepEqual(toggleExcluded(rules, ["18"], "3"), ["18"]);
});

test("szabály nélkül (felvételi, régi sorozat) minden feladat beleszámít, 50 pont", () => {
  const s = computeExamScore(felvMax, full(felvMax), resolveExcluded(null, ["1"]));
  assert.equal(s.officialMax, 50);
  assert.equal(s.officialEarned, 50);
  assert.deepEqual(s.excludedGroups, []);
});

test("a hibás szabály nem okoz hibát, null lesz", () => {
  assert.equal(parseScoringRules(null), null);
  assert.equal(parseScoringRules("x"), null);
  assert.equal(parseScoringRules({ choice_groups: [{ id: "a", groups: ["1"], count: 1 }] }), null);
  assert.equal(parseScoringRules({ choice_groups: [{ id: "a", groups: ["1", "2"], count: 2 }] }), null);
  assert.equal(parseScoringRules({ choice_groups: [{ id: "a", groups: ["1", "1"], count: 1 }] }), null);
});

test("az elért pont nem lépheti túl a feladat maximumát", () => {
  const s = computeExamScore([{ group: "1", max: 2 }], [{ group: "1", points: 5 }], []);
  assert.equal(s.officialEarned, 2);
});

test("groupOf", () => {
  assert.equal(groupOf("16/b"), "16");
  assert.equal(groupOf("7"), "7");
});
