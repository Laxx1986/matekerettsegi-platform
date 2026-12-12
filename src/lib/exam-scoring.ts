// Vizsgaszimuláció pontozása: adatvezérelt beszámítási szabály.
//
// A hivatalos vizsgaleírás szerint (matematika érettségi, 2024):
// - középszint II. rész B: 3 feladatból 2 értékelhető (hivatalos maximum 100 pont),
// - emelt szint II. rész: 5 feladatból 4 értékelhető (hivatalos maximum 115 pont).
// A vizsgázó megjelöli a nem értékelendő feladatot. Ha ez nem történt meg, a
// kitűzött sorrend szerinti utolsó feladat marad ki.
//
// A szabály az exam_papers.scoring_rules oszlopból érkezik. Ha nincs szabály
// (pl. 8. osztályos felvételi, régi sorozatok), minden feladat beleszámít.

export type ChoiceGroup = {
  id: string;
  label: string;
  // Feladatszámok a task_number "/" előtti része szerint, kitűzési sorrendben.
  groups: string[];
  // Ennyi feladat értékelhető a groups listából.
  count: number;
};

export type ScoringRules = {
  officialMax: number | null;
  choiceGroups: ChoiceGroup[];
};

export type GroupResult = { group: string; points: number };
export type GroupMax = { group: string; max: number };

export type ExamScore = {
  // A hivatalos pontszám maximuma (a beszámított feladatok pontjainak összege).
  officialMax: number;
  // A beszámított feladatokon elért pont.
  officialEarned: number;
  // A kihagyott feladatok maximuma és ott elért pontja: csak gyakorlási visszajelzés.
  practiceMax: number;
  practiceEarned: number;
  // A hivatalos pontszámból kihagyott feladatszámok.
  excludedGroups: string[];
};

function isRecord(v: unknown): v is Record<string, unknown> {
  return typeof v === "object" && v !== null && !Array.isArray(v);
}

/** A nyers JSON-t ellenőrzi. Hibás vagy hiányzó szabály esetén null, a szimuláció ilyenkor mindent beszámít. */
export function parseScoringRules(raw: unknown): ScoringRules | null {
  if (!isRecord(raw)) return null;
  const rawGroups = raw.choice_groups;
  const choiceGroups: ChoiceGroup[] = [];
  if (Array.isArray(rawGroups)) {
    for (const item of rawGroups) {
      if (!isRecord(item)) continue;
      const groups = Array.isArray(item.groups) ? item.groups.filter((g): g is string => typeof g === "string") : [];
      const count = typeof item.count === "number" ? Math.trunc(item.count) : NaN;
      if (typeof item.id !== "string" || groups.length < 2 || new Set(groups).size !== groups.length) continue;
      if (!Number.isFinite(count) || count < 1 || count >= groups.length) continue;
      choiceGroups.push({
        id: item.id,
        label: typeof item.label === "string" ? item.label : item.id,
        groups,
        count
      });
    }
  }
  if (!choiceGroups.length) return null;
  const officialMax = typeof raw.official_max === "number" && Number.isFinite(raw.official_max) ? raw.official_max : null;
  return { officialMax, choiceGroups };
}

/** Alapértelmezett kihagyás: a kitűzött sorrend szerinti utolsó (groups.length - count) feladat. */
export function defaultExcluded(rules: ScoringRules | null): string[] {
  if (!rules) return [];
  return rules.choiceGroups.flatMap(cg => cg.groups.slice(cg.count));
}

/**
 * A diák választását érvényes kihagyási listává alakítja. Érvénytelen vagy hiányos
 * választásnál az adott szabálycsoportban az alapértelmezés (utolsó feladat) érvényes.
 */
export function resolveExcluded(rules: ScoringRules | null, selection: readonly string[] | null | undefined): string[] {
  if (!rules) return [];
  const chosen = new Set(selection ?? []);
  const result: string[] = [];
  for (const cg of rules.choiceGroups) {
    const need = cg.groups.length - cg.count;
    const picked = cg.groups.filter(g => chosen.has(g));
    if (picked.length === need) result.push(...picked);
    else result.push(...cg.groups.slice(cg.count));
  }
  return result;
}

/** Egy feladat kihagyási jelölését kapcsolja át. Ha betelt a keret, a legrégebbi jelölés cserélődik. */
export function toggleExcluded(rules: ScoringRules | null, current: readonly string[], group: string): string[] {
  if (!rules) return [...current];
  const cg = rules.choiceGroups.find(c => c.groups.includes(group));
  if (!cg) return [...current];
  const need = cg.groups.length - cg.count;
  const inGroup = current.filter(g => cg.groups.includes(g));
  const others = current.filter(g => !cg.groups.includes(g));
  if (inGroup.includes(group)) return [...others, ...inGroup.filter(g => g !== group)];
  const next = [...inGroup, group];
  while (next.length > need) next.shift();
  return [...others, ...next];
}

/** Összesíti a vizsga pontszámát. A hivatalos pontba csak a beszámított feladatok kerülnek. */
export function computeExamScore(
  maxima: readonly GroupMax[],
  results: readonly GroupResult[],
  excludedGroups: readonly string[]
): ExamScore {
  const excluded = new Set(excludedGroups);
  const earnedBy = new Map<string, number>();
  for (const r of results) earnedBy.set(r.group, (earnedBy.get(r.group) ?? 0) + r.points);
  let officialMax = 0, officialEarned = 0, practiceMax = 0, practiceEarned = 0;
  for (const m of maxima) {
    const earned = Math.min(earnedBy.get(m.group) ?? 0, m.max);
    if (excluded.has(m.group)) { practiceMax += m.max; practiceEarned += earned; }
    else { officialMax += m.max; officialEarned += earned; }
  }
  return { officialMax, officialEarned, practiceMax, practiceEarned, excludedGroups: [...excluded] };
}

/** A task_number "/" előtti része, pl. "16/b" esetén "16". */
export function groupOf(taskNumber: string): string {
  return taskNumber.split("/")[0].trim();
}
