// Feladatok csoportosítása: a 3/a, 3/b, 3/c részfeladatokból egy kártya lesz.

export type PaperInfo = {
  title: string;
  year: number;
  session: string;
  level: "kozep" | "emelt" | null;
  exam_type: "erettsegi" | "kozepiskolai_felveteli";
  is_free_sample?: boolean;
};

export type TopicInfo = {
  name: string;
  slug: string;
  develops?: string | null;
  checks?: string | null;
};

export type TaskRow = {
  id: string;
  task_number: string;
  title: string;
  statement_md: string;
  group_title?: string | null;
  group_intro?: string | null;
  max_points: number;
  paper_id: string;
  created_at: string;
  exam_papers: PaperInfo | PaperInfo[] | null;
  topics: TopicInfo | TopicInfo[] | null;
};

export type TaskGroup = {
  key: string;
  number: string;
  title: string;
  preview: string;
  parts: { id: string; label: string; points: number }[];
  points: number;
  paper: PaperInfo | null;
  topic: TopicInfo | null;
  firstId: string;
  createdAt: string;
};

export const TASK_SELECT =
  "id,task_number,title,statement_md,group_title:statement_json->>group_title,group_intro:statement_json->>group_intro,max_points,paper_id,created_at,exam_papers(title,year,session,level,exam_type,is_free_sample),topics(name,slug,develops,checks)";

export function relation<T>(value: T | T[] | null | undefined): T | null {
  return Array.isArray(value) ? value[0] ?? null : value ?? null;
}

export function levelName(paper: PaperInfo | null) {
  if (!paper) return "Gyakorlófeladat";
  if (paper.exam_type === "kozepiskolai_felveteli") return "Központi felvételi";
  return paper.level === "emelt" ? "Emelt szint" : "Középszint";
}

/** A feladatsor címének végén álló sorszám (pl. "Mintafeladatsor 7" → 7), különben null. */
export function paperSequence(title: string): number | null {
  const m = title.match(/(\d+)\s*$/);
  return m ? Number(m[1]) : null;
}

function mainNumber(taskNumber: string) {
  return taskNumber.split("/")[0];
}

function partLabel(taskNumber: string) {
  const rest = taskNumber.split("/")[1];
  return rest ? rest : taskNumber;
}

function clean(text: string) {
  return text.replace(/[*_`#>$\\]/g, "").replace(/\s+/g, " ").trim();
}

function shorten(text: string, max = 150) {
  if (text.length <= max) return text;
  const cut = text.slice(0, max);
  const space = cut.lastIndexOf(" ");
  return (space > 80 ? cut.slice(0, space) : cut).trimEnd() + "…";
}

export function groupTasks(rows: TaskRow[]): TaskGroup[] {
  const map = new Map<string, TaskRow[]>();
  for (const row of rows) {
    const key = `${row.paper_id}|${mainNumber(row.task_number)}`;
    const list = map.get(key);
    if (list) list.push(row);
    else map.set(key, [row]);
  }

  const groups: TaskGroup[] = [];
  for (const [key, list] of map) {
    list.sort((a, b) => a.task_number.localeCompare(b.task_number, "hu", { numeric: true }));
    const first = list[0];
    const intro = list.map(r => r.group_intro).find(v => v && v.trim());
    const title = (first.group_title && first.group_title.trim()) || first.title;
    groups.push({
      key,
      number: mainNumber(first.task_number),
      title,
      preview: shorten(clean(intro ?? first.statement_md)),
      parts: list.map(r => ({ id: r.id, label: partLabel(r.task_number), points: Number(r.max_points) })),
      points: list.reduce((sum, r) => sum + Number(r.max_points), 0),
      paper: relation(first.exam_papers),
      topic: relation(first.topics),
      firstId: first.id,
      createdAt: list.reduce((max, r) => (r.created_at > max ? r.created_at : max), first.created_at)
    });
  }

  return groups.sort((a, b) => {
    const yearDiff = (b.paper?.year ?? 0) - (a.paper?.year ?? 0);
    if (yearDiff) return yearDiff;
    const ta = a.paper?.title ?? "";
    const tb = b.paper?.title ?? "";
    if (ta !== tb) return ta.localeCompare(tb, "hu", { numeric: true });
    return Number(a.number) - Number(b.number) || a.number.localeCompare(b.number, "hu", { numeric: true });
  });
}

/** Lapozva tölti be az összes sort (a PostgREST alapból 1000 sorra vág). */
export async function fetchAllRows<T>(
  page: (from: number, to: number) => PromiseLike<{ data: unknown[] | null; error: { message: string } | null }>,
  pageSize = 1000,
  maxPages = 20
): Promise<T[]> {
  const all: T[] = [];
  for (let i = 0; i < maxPages; i++) {
    const { data, error } = await page(i * pageSize, i * pageSize + pageSize - 1);
    if (error) throw new Error(error.message);
    const rows = (data ?? []) as T[];
    all.push(...rows);
    if (rows.length < pageSize) break;
  }
  return all;
}
