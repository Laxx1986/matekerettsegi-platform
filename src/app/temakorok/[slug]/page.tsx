import Link from "next/link";
import { notFound } from "next/navigation";
import { SiteHeader } from "@/components/site-header";
import { SiteFooter } from "@/components/site-footer";
import { topics } from "@/lib/demo-data";
import { createClient } from "@/lib/supabase/server";

type Paper = {
  title: string;
  year: number;
  session: string;
  level: "kozep" | "emelt" | null;
  exam_type: "erettsegi" | "kozepiskolai_felveteli";
};
type Task = {
  id: string;
  task_number: string;
  title: string;
  max_points: number;
  exam_papers: Paper | Paper[] | null;
};

function relation<T>(value: T | T[] | null): T | null {
  return Array.isArray(value) ? value[0] ?? null : value;
}

function levelName(paper: Paper | null) {
  if (!paper) return "Gyakorlófeladat";
  if (paper.exam_type === "kozepiskolai_felveteli") return "Központi felvételi";
  return paper.level === "emelt" ? "Emelt szint" : "Középszint";
}

export function generateStaticParams() {
  return topics.map(topic => ({ slug: topic.slug }));
}

export default async function TopicPage({ params }: { params: Promise<{ slug: string }> }) {
  const { slug } = await params;
  const topic = topics.find(item => item.slug === slug);
  if (!topic) notFound();

  const supabase = await createClient();
  const { data, error } = await supabase
    .from("tasks")
    .select("id,task_number,title,max_points,exam_papers(title,year,session,level,exam_type),topics!inner(name,slug)")
    .eq("topics.slug", slug)
    .eq("status", "published")
    .order("created_at", { ascending: false });

  const tasks = (data ?? []) as unknown as Task[];

  return (
    <div className="shell">
      <SiteHeader />
      <main className="container" style={{ paddingBottom: 48 }}>
        <section className="page-heading">
          <Link href="/temakorok" className="small" style={{ color: "var(--brand)", fontWeight: 800 }}>← Vissza a témakörökhöz</Link>
          <div className="topic-icon" style={{ marginTop: 20 }}>{topic.icon}</div>
          <div className="eyebrow" style={{ marginTop: 18 }}>Témakör · célzott gyakorlás</div>
          <h1>{topic.name}</h1>
          <p className="lead">{topic.description}</p>
        </section>

        <div className="row" style={{ margin: "12px 0 14px" }}>
          <h2>Elérhető feladatok</h2>
          <span className="muted small">{tasks.length} feladat</span>
        </div>

        {error ? (
          <div className="callout">A feladatok betöltése nem sikerült.</div>
        ) : tasks.length === 0 ? (
          <div className="card">
            <h3>Ehhez a témakörhöz most nincs elérhető feladat.</h3>
            <p className="topic-desc" style={{ marginTop: 9 }}>
              Lehet, hogy még nincs publikált tartalom, vagy a feladatokhoz másik hozzáférési kategória szükséges.
            </p>
            <Link href="/elofizetes" className="btn btn-primary" style={{ marginTop: 12 }}>Csomagok megtekintése</Link>
          </div>
        ) : (
          <div className="task-list">
            {tasks.map(task => {
              const paper = relation(task.exam_papers);
              return (
                <Link className="task-row" href={`/feladatok/${task.id}`} key={task.id}>
                  <div>
                    <div className="task-title">{task.task_number}. {task.title}</div>
                    <div className="task-meta">
                      <span>{paper?.year ?? "Gyakorlás"}</span><span>·</span>
                      <span>{levelName(paper)}</span><span>·</span><span>{Number(task.max_points)} pont</span>
                    </div>
                  </div>
                  <span className="pill">Gyakorlás →</span>
                </Link>
              );
            })}
          </div>
        )}
      </main>
      <SiteFooter />
    </div>
  );
}
