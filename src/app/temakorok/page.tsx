import Link from "next/link";
import { SiteHeader } from "@/components/site-header";
import { SiteFooter } from "@/components/site-footer";
import { createClient } from "@/lib/supabase/server";
import { topicIcon } from "@/lib/topic-icons";

type TopicRow = {
  id: string;
  slug: string;
  name: string;
  description: string | null;
  develops: string | null;
  sort_order: number;
  tasks: { count: number }[] | null;
};

export default async function TopicsPage() {
  const supabase = await createClient();
  const { data, error } = await supabase
    .from("topics")
    .select("id,slug,name,description,develops,sort_order,tasks(count)")
    .eq("is_active", true)
    .order("sort_order")
    .order("name");

  const allTopics = ((data ?? []) as unknown as TopicRow[]).map(topic => ({
    ...topic,
    taskCount: topic.tasks?.[0]?.count ?? 0
  }));
  // A hozzáférhető szinten üres témakör nem jelenik meg. Hozzáférés nélkül minden látszik.
  const withTasks = allTopics.filter(topic => topic.taskCount > 0);
  const topics = withTasks.length > 0 ? withTasks : allTopics;

  return (
    <div className="shell">
      <SiteHeader />
      <main className="container" style={{ paddingBottom: 48 }}>
        <section className="page-heading">
          <div className="eyebrow">Rendszerezett tanulás</div>
          <h1>Építs biztos alapokat, témakörről témakörre.</h1>
          <p className="lead">Válassz egy területet, és a fiókodhoz tartozó hozzáférés alapján gyakorolj célzottan.</p>
        </section>
        {error && <div className="callout">A témakörök betöltése nem sikerült.</div>}
        <section className="grid grid-3" style={{ marginTop: 12 }}>
          {topics.map((topic, index) => (
            <Link className="card topic-card" href={`/temakorok/${topic.slug}`} key={topic.slug}>
              <div className="row" style={{ alignItems: "flex-start" }}>
                <div className="topic-icon">{topicIcon(topic.slug)}</div>
                <span className="pill">{String(index + 1).padStart(2, "0")}</span>
              </div>
              <h3>{topic.name}</h3>
              <p className="topic-desc">
                {topic.description || (topic.develops ? `Fejleszti: ${topic.develops}.` : "")}
              </p>
              <div className="row" style={{ marginTop: "auto" }}>
                <span className="small muted">
                  {topic.taskCount > 0 ? `${topic.taskCount} hozzáférhető feladatrész` : "Hozzáférhető feladatok"}
                </span>
                <span className="small" style={{ color: "var(--brand)", fontWeight: 800 }}>Megnyitás →</span>
              </div>
            </Link>
          ))}
        </section>
      </main>
      <SiteFooter />
    </div>
  );
}
