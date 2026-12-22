export type OralKind = "fogalom" | "keplet" | "tetel" | "bizonyitas";

export const KIND_ORDER: OralKind[] = ["fogalom", "keplet", "tetel", "bizonyitas"];

export const KIND_LABEL: Record<OralKind, string> = {
  fogalom: "Fogalom",
  keplet: "Képlet",
  tetel: "Tétel",
  bizonyitas: "Bizonyítás"
};

export type OralQuestion = {
  id: string;
  kind: OralKind;
  prompt: string;
  hint: string | null;
  options: { id: string; text: string }[];
};

export type OralQuiz = {
  topic: { slug: string; name: string; description: string | null };
  questions: OralQuestion[];
};

export type OralAnswerResult = {
  correct: boolean;
  correct_option_id: string;
  explanation: string;
};

/** Fisher–Yates keverés. */
export function shuffle<T>(items: T[]): T[] {
  const copy = [...items];
  for (let i = copy.length - 1; i > 0; i--) {
    const j = Math.floor(Math.random() * (i + 1));
    [copy[i], copy[j]] = [copy[j], copy[i]];
  }
  return copy;
}
