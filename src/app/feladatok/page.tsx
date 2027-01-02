"use client";

import Link from "next/link";
import { useEffect, useMemo, useState } from "react";
import { SiteHeader } from "@/components/site-header";
import { SiteFooter } from "@/components/site-footer";
import { TaskGroupCard } from "@/components/task-group-card";
import { LockedSets, useLockedSets } from "@/components/locked-content";
import { FreeSampleNotice, TaskBankTeaser, parseTaskOverview, type TaskOverview } from "@/components/task-bank-teaser";
import { createClient } from "@/lib/supabase/client";
import { getPreviousVisit } from "@/lib/last-visit";
import { TASK_SELECT, fetchAllRows, groupTasks, relation, type TaskRow } from "@/lib/task-groups";

export default function TasksPage() {
  const [tasks, setTasks] = useState<TaskRow[]>([]);
  const [previousVisit, setPreviousVisit] = useState<string | null>(null);
  const [loading, setLoading] = useState(true);
  const [message, setMessage] = useState("");
  const [category, setCategory] = useState("mind");
  const [year, setYear] = useState("mind");
  const [topicSlug, setTopicSlug] = useState("mind");
  const [query, setQuery] = useState("");
  const [overview, setOverview] = useState<TaskOverview | null>(null);
  const [loggedIn, setLoggedIn] = useState(false);
  const locked = useLockedSets();

  useEffect(() => {
    let active = true;

    async function load() {
      const supabase = createClient();
      const { data: { user } } = await supabase.auth.getUser();
      const [rows, previous, overviewRes] = await Promise.all([
        user
          ? fetchAllRows<TaskRow>((from, to) =>
              supabase
                .from("tasks")
                .select(TASK_SELECT)
                .eq("status", "published")
                .order("created_at", { ascending: false })
                .order("id")
                .range(from, to)
            )
          : Promise.resolve([] as TaskRow[]),
        getPreviousVisit(),
        supabase.rpc("get_task_overview")
      ]);
      if (!active) return;
      setOverview(overviewRes.error ? null : parseTaskOverview(overviewRes.data));
      setLoggedIn(Boolean(user));
      setTasks(rows);
      setPreviousVisit(previous);
      setLoading(false);
    }

    load().catch(error => {
      if (active) {
        setMessage(error instanceof Error ? "A feladatbank betöltése nem sikerült." : "A feladatbank nem érhető el.");
        setLoading(false);
      }
    });

    return () => { active = false; };
  }, []);

  const years = useMemo(() => {
    return Array.from(new Set(tasks.map(task => relation(task.exam_papers)?.year).filter((value): value is number => typeof value === "number"))).sort((a, b) => b - a);
  }, [tasks]);

  const topicOptions = useMemo(() => {
    const seen = new Map<string, string>();
    for (const task of tasks) {
      const topic = relation(task.topics);
      if (topic) seen.set(topic.slug, topic.name);
    }
    return Array.from(seen, ([slug, name]) => ({ slug, name })).sort((a, b) => a.name.localeCompare(b.name, "hu"));
  }, [tasks]);

  const filtered = useMemo(() => tasks.filter(task => {
    const paper = relation(task.exam_papers);
    const topic = relation(task.topics);
    const levelMatches = category === "mind"
      || (category === "felveteli" && paper?.exam_type === "kozepiskolai_felveteli")
      || (category === "kozep" && paper?.exam_type === "erettsegi" && paper.level === "kozep")
      || (category === "emelt" && paper?.exam_type === "erettsegi" && paper.level === "emelt");
    const haystack = `${task.title} ${task.group_title ?? ""} ${task.group_intro ?? ""} ${task.statement_md}`.toLocaleLowerCase("hu-HU");

    return levelMatches
      && (year === "mind" || String(paper?.year ?? "") === year)
      && (topicSlug === "mind" || topic?.slug === topicSlug)
      && haystack.includes(query.toLocaleLowerCase("hu-HU"));
  }), [tasks, category, year, topicSlug, query]);

  const onlySamples = tasks.length > 0 && tasks.every(task => relation(task.exam_papers)?.is_free_sample);
  const groups = useMemo(() => groupTasks(filtered), [filtered]);
  const newGroups = useMemo(
    () => (previousVisit ? groups.filter(group => group.createdAt > previousVisit) : []),
    [groups, previousVisit]
  );
  const regularGroups = useMemo(
    () => (previousVisit ? groups.filter(group => group.createdAt <= previousVisit) : groups),
    [groups, previousVisit]
  );

  function resetFilters() {
    setCategory("mind");
    setYear("mind");
    setTopicSlug("mind");
    setQuery("");
  }

  if (!loading && tasks.length === 0 && overview && overview.total > 0) {
    return (
      <div className="shell">
        <SiteHeader />
        <main className="container" style={{ paddingBottom: 48 }}>
          <TaskBankTeaser overview={overview} loggedIn={loggedIn} />
        </main>
        <SiteFooter />
      </div>
    );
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
              <label className="label" htmlFor="szuro-kereses">Keresés</label>
              <input id="szuro-kereses" className="field" placeholder="Feladat címe vagy szövege…" value={query} onChange={e => setQuery(e.target.value)} />
            </div>
            <div className="field-wrap" style={{ flex: "1 1 180px" }}>
              <label className="label" htmlFor="szuro-cel">Felkészülési cél</label>
              <select id="szuro-cel" className="select" value={category} onChange={e => setCategory(e.target.value)}>
                <option value="mind">Minden elérhető</option>
                <option value="felveteli">Központi felvételi</option>
                <option value="kozep">Középszintű érettségi</option>
                <option value="emelt">Emelt szintű érettségi</option>
              </select>
            </div>
            <div className="field-wrap" style={{ flex: "1 1 120px" }}>
              <label className="label" htmlFor="szuro-ev">Év</label>
              <select id="szuro-ev" className="select" value={year} onChange={e => setYear(e.target.value)}>
                <option value="mind">Összes év</option>
                {years.map(value => <option key={value} value={String(value)}>{value}</option>)}
              </select>
            </div>
            <div className="field-wrap" style={{ flex: "1 1 180px" }}>
              <label className="label" htmlFor="szuro-temakor">Témakör</label>
              <select id="szuro-temakor" className="select" value={topicSlug} onChange={e => setTopicSlug(e.target.value)}>
                <option value="mind">Összes témakör</option>
                {topicOptions.map(item => <option key={item.slug} value={item.slug}>{item.name}</option>)}
              </select>
            </div>
          </div>
        </section>

        {onlySamples && overview && <FreeSampleNotice total={overview.total} unit="feladat" />}
        {message && <div className="callout" style={{ marginTop: 18 }}>{message}</div>}
        <div className="row" style={{ margin: "25px 0 13px" }}>
          <div><strong>{groups.length} elérhető feladat</strong><span className="muted small"> · {filtered.length} feladatrész, a hozzáférésed alapján</span></div>
        </div>

        {loading ? (
          <div className="card muted">Feladatok betöltése…</div>
        ) : groups.length === 0 ? (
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
          <>
            {newGroups.length > 0 && (
              <section aria-labelledby="uj-feladatok">
                <div className="section-sub" style={{ marginTop: 0 }}>
                  <h2 id="uj-feladatok">Utolsó belépés óta új feladat</h2>
                  <span className="muted small">{newGroups.length} új feladat</span>
                </div>
                <div className="task-list">
                  {newGroups.map(group => <TaskGroupCard group={group} isNew key={group.key} />)}
                </div>
                <div className="section-sub"><h2>Minden feladat</h2></div>
              </section>
            )}
            <div className="task-list">
              {regularGroups.map(group => <TaskGroupCard group={group} key={group.key} />)}
            </div>
          </>
        )}
        <LockedSets sets={locked.filter(set => category === "mind" || set.level === category)} what="tasks" />
      </main>
      <SiteFooter />
    </div>
  );
}
