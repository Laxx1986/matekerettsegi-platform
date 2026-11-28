"use client";

import Link from "next/link";
import { useEffect, useMemo, useState } from "react";
import { SiteHeader } from "@/components/site-header";
import { SiteFooter } from "@/components/site-footer";
import { createClient } from "@/lib/supabase/client";
import { topics } from "@/lib/demo-data";

type Paper = {
  title: string;
  year: number;
  session: string;
  level: "kozep" | "emelt" | null;
  exam_type: "erettsegi" | "kozepiskolai_felveteli";
};

type Topic = { name: string; slug: string };
type Task = {
  id: string;
  task_number: string;
  title: string;
  statement_md: string;
  max_points: number;
  exam_papers: Paper | Paper[] | null;
  topics: Topic | Topic[] | null;
};

function relation<T>(value: T | T[] | null): T | null {
  return Array.isArray(value) ? value[0] ?? null : value;
}

function levelName(paper: Paper | null) {
  if (!paper) return "Gyakorlófeladat";
  if (paper.exam_type === "kozepiskolai_felveteli") return "Központi felvételi";
  return paper.level === "emelt" ? "Emelt szint" : "Középszint";
}

export default function TasksPage() {
  const [tasks, setTasks] = useState<Task[]>([]);
  const [loading, setLoading] = useState(true);
  const [message, setMessage] = useState("");
  const [category, setCategory] = useState("mind");
  const [year, setYear] = useState("mind");
  const [topicSlug, setTopicSlug] = useState("mind");
  const [query, setQuery] = useState("");

  useEffect(() => {
    let active = true;

    async function load() {
      const supabase = createClient();
      const { data, error } = await supabase
        .from("tasks")
        .select("id,task_number,title,statement_md,max_points,exam_papers(title,year,session,level,exam_type),topics(name,slug)")
        .eq("status", "published")
        .order("created_at", { ascending: false });

      if (!active) return;
      if (error) {
        setMessage("A feladatbank betöltése nem sikerült.");
      } else {
        setTasks((data ?? []) as unknown as Task[]);
      }
      setLoading(false);
    }

    load().catch(error => {
      if (active) {
        setMessage(error instanceof Error ? error.message : "A feladatbank nem érhető el.");
        setLoading(false);
      }
    });

    return () => { active = false; };
  }, []);

  const years = useMemo(() => {
    return Array.from(new Set(tasks.map(task => relation(task.exam_papers)?.year).filter((value): value is number => typeof value === "number"))).sort((a, b) => b - a);
  }, [tasks]);

  const filtered = useMemo(() => tasks.filter(task => {
    const paper = relation(task.exam_papers);
    const topic = relation(task.topics);
    const levelMatches = category === "mind"
      || (category === "felveteli" && paper?.exam_type === "kozepiskolai_felveteli")
      || (category === "kozep" && paper?.exam_type === "erettsegi" && paper.level === "kozep")
      || (category === "emelt" && paper?.exam_type === "erettsegi" && paper.level === "emelt");

    return levelMatches
      && (year === "mind" || String(paper?.year ?? "") === year)
      && (topicSlug === "mind" || topic?.slug === topicSlug)
      && (`${task.title} ${task.statement_md}`.toLocaleLowerCase("hu-HU").includes(query.toLocaleLowerCase("hu-HU")));
  }), [tasks, category, year, topicSlug, query]);

  function resetFilters() {
    setCategory("mind");
    setYear("mind");
    setTopicSlug("mind");
    setQuery("");
  }

  return (
    <div className="shell">
      <SiteHeader />
      <main className="container" style={{ paddingBottom: 48 }}>
        <section className="page-heading">
          <div className="eyebrow">Feladatbank · saját felkészülés</div>
          <h1>Gyakorolj a saját célod szerint.</h1>
          <p className="lead">A listában csak azok a publikált feladatok jelennek meg, amelyekhez a fiókod hozzáféréssel rendelkezik.</p>
        </section>

        <section className="card" style={{ padding: 20 }}>
          <div className="row" style={{ marginBottom: 16, flexWrap: "wrap" }}>
            <div>
              <div className="eyebrow">Keresés és szűrés</div>
              <h2 style={{ marginTop: 6 }}>Találd meg a következő feladatot</h2>
            </div>
            <button className="btn btn-outline" type="button" onClick={resetFilters}>Szűrők törlése</button>
          </div>
          <div className="filters" style={{ margin: 0 }}>
            <div className="field-wrap" style={{ flex: "2 1 220px" }}>
              <label className="label">Keresés</label>
              <input className="field" placeholder="Feladat címe vagy szövege…" value={query} onChange={e => setQuery(e.target.value)} />
            </div>
            <div className="field-wrap" style={{ flex: "1 1 180px" }}>
              <label className="label">Felkészülési cél</label>
              <select className="select" value={category} onChange={e => setCategory(e.target.value)}>
                <option value="mind">Minden elérhető</option>
                <option value="felveteli">Központi felvételi</option>
                <option value="kozep">Középszintű érettségi</option>
                <option value="emelt">Emelt szintű érettségi</option>
              </select>
            </div>
            <div className="field-wrap" style={{ flex: "1 1 120px" }}>
              <label className="label">Év</label>
              <select className="select" value={year} onChange={e => setYear(e.target.value)}>
                <option value="mind">Összes év</option>
                {years.map(value => <option key={value} value={String(value)}>{value}</option>)}
              </select>
            </div>
            <div className="field-wrap" style={{ flex: "1 1 180px" }}>
              <label className="label">Témakör</label>
              <select className="select" value={topicSlug} onChange={e => setTopicSlug(e.target.value)}>
                <option value="mind">Összes témakör</option>
                {topics.map(item => <option key={item.slug} value={item.slug}>{item.name}</option>)}
              </select>
            </div>
          </div>
        </section>

        {message && <div className="callout" style={{ marginTop: 18 }}>{message}</div>}
        <div className="row" style={{ margin: "25px 0 13px" }}>
          <div><strong>{filtered.length} elérhető feladat</strong><span className="muted small"> · a hozzáférésed alapján</span></div>
        </div>

        {loading ? (
          <div className="card muted">Feladatok betöltése…</div>
        ) : filtered.length === 0 ? (
          <div className="card" style={{ textAlign: "center", padding: 34 }}>
            <div className="topic-icon" style={{ margin: "0 auto 14px" }}>∑</div>
            <h3>Most nincs megjeleníthető feladat</h3>
            <p className="topic-desc" style={{ maxWidth: 580, margin: "10px auto 18px" }}>
              Lehet, hogy még nincs publikált feladat ebben a kategóriában, vagy a fiókodhoz még nincs hozzáférés rendelve.
            </p>
            <div style={{ display: "flex", justifyContent: "center", gap: 10, flexWrap: "wrap" }}>
              <Link href="/elofizetes" className="btn btn-primary">Csomagok megtekintése</Link>
              <button className="btn btn-outline" onClick={resetFilters}>Szűrők törlése</button>
            </div>
          </div>
        ) : (
          <div className="task-list">
            {filtered.map(task => {
              const paper = relation(task.exam_papers);
              const topic = relation(task.topics);
              return (
                <Link className="task-row" href={`/feladatok/${task.id}`} key={task.id}>
                  <div>
                    <div className="task-title">{task.task_number}. {task.title}</div>
                    <div className="task-meta">
                      <span>{paper?.year ?? "Gyakorlás"}</span><span>·</span>
                      <span>{levelName(paper)}</span>
                      {topic && <><span>·</span><span>{topic.name}</span></>}
                      <span>·</span><span>{Number(task.max_points)} pont</span>
                    </div>
                  </div>
                  <span className="pill">Feladat megnyitása →</span>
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
