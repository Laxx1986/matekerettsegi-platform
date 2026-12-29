// A nyilvános mintafeladatok javítása. A szabályok megegyeznek a submit_task_answer adatbázis-függvényével
// (private.parse_hu_number, private.grade_list_answer) a mintákban használt válaszfajtákra.
export function parseHuNumber(raw: string): number | null {
  const value = raw.replace(/\s/g, "").replace(/[−–]/g, "-").replace(/,/g, ".").replace(/[%°]$/, "");
  if (/^[+-]?\d+(\.\d+)?$/.test(value)) return Number(value);
  const fraction = value.match(/^([+-]?\d+(?:\.\d+)?)\/(\d+(?:\.\d+)?)$/);
  if (!fraction || Number(fraction[2]) === 0) return null;
  return Number(fraction[1]) / Number(fraction[2]);
}

const close = (a: number, b: number, tolerance: number) => Math.abs(a - b) <= tolerance + 1e-9;

export type AnswerKey = { expected_answer: { value?: unknown; values?: unknown[] }; grading_config: { tolerance?: number; mode?: string; ordered?: boolean } | null };

/** null: a válaszfajta itt nem javítható. */
export function gradeSample(answerType: string, key: AnswerKey, input: string): boolean | null {
  const tolerance = Number(key.grading_config?.tolerance ?? 0);
  if (answerType === "numeric") {
    const given = parseHuNumber(input);
    return given !== null && close(given, Number(key.expected_answer.value), tolerance);
  }
  if (answerType === "text" && key.grading_config?.mode === "list") {
    const expected = (key.expected_answer.values ?? []).map(v => parseHuNumber(String(v)));
    const items = input.replace(/[(){}[\]]/g, "").split(";").map(x => x.trim()).filter(Boolean).map(parseHuNumber);
    if (items.length !== expected.length) return false;
    const used = expected.map(() => false);
    return items.every((item, i) => {
      const j = expected.findIndex((want, k) => (!key.grading_config?.ordered || k === i) && !used[k] && item !== null && want !== null && close(item, want, tolerance));
      if (j < 0) return false;
      used[j] = true;
      return true;
    });
  }
  return null;
}
