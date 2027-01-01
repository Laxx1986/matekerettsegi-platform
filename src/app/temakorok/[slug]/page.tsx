import Link from "next/link";
import { notFound } from "next/navigation";
import { SiteHeader } from "@/components/site-header";
import { SiteFooter } from "@/components/site-footer";
import { TaskGroupCard } from "@/components/task-group-card";
import { TopicLocked } from "@/components/locked-content";
import { createClient } from "@/lib/supabase/server";
import { TASK_SELECT, fetchAllRows, groupTasks, type TaskRow } from "@/lib/task-groups";
import { topicIcon } from "@/lib/topic-icons";

export default async function TopicPage({ params }: { params: Promise<{ slug: string }> }) {
  const { slug } = await params;
  const supabase = await createClient();

  const { data: topic } = await supabase
    .from("topics")
    .select("id,slug,name,description,develops,checks")
    .eq("slug", slug)
    .eq("is_active", true)
    .maybeSingle();
  if (!topic) notFound();

  let rows: TaskRow[] = [];
  let failed = false;
  try {
    rows = await fetchAllRows<TaskRow>((from, to) =>
      supabase
        .from("tasks")
        .select(TASK_SELECT)
        .eq("topic_id", topic.id)
        .eq("status", "published")
        .order("created_at", { ascending: false })
        .order("id")
        .range(from, to)
    );
  } catch {
    failed = true;
  }
  const groups = groupTasks(rows);

  return (
    <div className="shell">
      <SiteHeader />
      <main className="container" style={{ paddingBottom: 48 }}>
        <section className="page-heading">
          <Link href="/temakorok" className="small" style={{ color: "var(--brand)", fontWeight: 800 }}>← Vissza a témakörökhöz</Link>
          <div className="topic-icon" style={{ marginTop: 20 }}>{topicIcon(topic.slug)}</div>
          <div className="eyebrow" style={{ marginTop: 18 }}>Témakör · célzott gyakorlás</div>
          <h1>{topic.name}</h1>
          {topic.description && <p className="lead">{topic.description}</p>}
          {topic.develops && (
            <p className="topic-desc" style={{ marginTop: 10 }}>
              <strong>Fejleszti:</strong> {topic.develops}.{" "}
              {topic.checks && <><strong>Ellenőrzi:</strong> {topic.checks}.</>}
            </p>
          )}
        </section>

        <div className="row" style={{ margin: "12px 0 14px" }}>
          <h2>Elérhető feladatok</h2>
          <span className="muted small">{groups.length} feladat · {rows.length} feladatrész</span>
        </div>

        {failed ? (
          <div className="callout">A feladatok betöltése nem sikerült.</div>
        ) : groups.length === 0 ? (
          <div className="card">
            <h3>Ehhez a témakörhöz most nincs elérhető feladat.</h3>
            <p className="topic-desc" style={{ marginTop: 9 }}>
              Lehet, hogy még nincs publikált tartalom, vagy a feladatokhoz másik hozzáférési kategória szükséges.
            </p>
            <Link href="/elofizetes" className="btn btn-primary" style={{ marginTop: 12 }}>Csomagok megtekintése</Link>
          </div>
        ) : (
          <div className="task-list">
            {groups.map(group => <TaskGroupCard group={group} key={group.key} />)}
          </div>
        )}
        <TopicLocked topic={topic.slug} />
      </main>
      <SiteFooter />
    </div>
  );
}
