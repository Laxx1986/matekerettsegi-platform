import { paperSequence } from "@/lib/task-groups";

export type ExamPaperRow = {
  id: string;
  year: number;
  session: string;
  exam_type: "erettsegi" | "kozepiskolai_felveteli";
  level: "kozep" | "emelt" | null;
  title: string;
  created_at: string;
  is_free_sample?: boolean;
};

export type PaperCategory = "kozep" | "emelt" | "felveteli";

export const CATEGORY_LABEL: Record<PaperCategory, string> = {
  kozep: "Középszintű érettségi",
  emelt: "Emelt szintű érettségi",
  felveteli: "Központi felvételi"
};

export function paperCategory(paper: Pick<ExamPaperRow, "exam_type" | "level">): PaperCategory {
  if (paper.exam_type === "kozepiskolai_felveteli") return "felveteli";
  return paper.level === "emelt" ? "emelt" : "kozep";
}

export function examDuration(paper: Pick<ExamPaperRow, "exam_type" | "level"> & { is_free_sample?: boolean }) {
  if (paper.is_free_sample) return "időkorlát nélkül";
  const category = paperCategory(paper);
  return category === "felveteli" ? "45 perc" : category === "kozep" ? "180 perc" : "240 perc";
}

/** Sorszám szerinti rendezés: a számozott feladatsorok előre, növekvő sorszámmal, utánuk a számozatlanok évvel csökkenőleg. */
export function sortPapers<T extends Pick<ExamPaperRow, "title" | "year"> & { is_free_sample?: boolean }>(papers: T[]): T[] {
  return [...papers].sort((a, b) => {
    if (Boolean(a.is_free_sample) !== Boolean(b.is_free_sample)) return a.is_free_sample ? -1 : 1;
    const na = paperSequence(a.title);
    const nb = paperSequence(b.title);
    if (na !== null && nb !== null) return na - nb || b.year - a.year;
    if (na !== null) return -1;
    if (nb !== null) return 1;
    return b.year - a.year || a.title.localeCompare(b.title, "hu", { numeric: true });
  });
}

/** Tetszőleges elemlista rendezése a feladatsor kategóriája, majd sorszáma szerint. */
export function paperSequenceSort<T>(items: T[], pick: (item: T) => Pick<ExamPaperRow, "title" | "year" | "exam_type" | "level">): T[] {
  const order: PaperCategory[] = ["kozep", "emelt", "felveteli"];
  return [...items].sort((a, b) => {
    const pa = pick(a);
    const pb = pick(b);
    const ca = order.indexOf(paperCategory(pa));
    const cb = order.indexOf(paperCategory(pb));
    if (ca !== cb) return ca - cb;
    return sortPapers([pa, pb])[0] === pa ? -1 : 1;
  });
}
