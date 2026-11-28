"use client";

import Link from "next/link";
import { useMemo, useState } from "react";
import { SiteHeader } from "@/components/site-header";
import { SiteFooter } from "@/components/site-footer";
import { demoTasks, topics } from "@/lib/demo-data";
import { levelLabel } from "@/lib/utils";

export default function TasksPage() {
  const [level, setLevel] = useState("mind");
  const [year, setYear] = useState("mind");
  const [topic, setTopic] = useState("mind");
  const [query, setQuery] = useState("");

  const filtered = useMemo(() => demoTasks.filter((task) =>
    (level === "mind" || task.level === level) &&
    (year === "mind" || String(task.year) === year) &&
    (topic === "mind" || task.topic === topic) &&
    (task.title.toLowerCase().includes(query.toLowerCase()) || task.statement.toLowerCase().includes(query.toLowerCase()))
  ), [level, year, topic, query]);

  function resetFilters() {
    setLevel("mind");
    setYear("mind");
    setTopic("mind");
    setQuery("");
  }

  return (
    <div className="shell">
      <SiteHeader />
      <main className="container" style={{ paddingBottom: 48 }}>
        <section className="page-heading">
          <div className="eyebrow">Feladatbank · célzott gyakorlás</div>
          <h1>Találd meg a következő feladatodat.</h1>
          <p className="lead">Keress, szűrj, és gyakorolj azon a területen, ahol a legtöbbet fejlődhetsz.</p>
        </section>

        <section className="card" style={{ padding: 20 }}>
          <div className="row" style={{ marginBottom: 16 }}>
            <div>
              <div className="eyebrow">Keresés és szűrés</div>
              <h2 style={{ marginTop: 6 }}>Szűkítsd a találatokat</h2>
            </div>
            <button className="btn btn-outline" type="button" onClick={resetFilters}>Szűrők törlése</button>
          </div>
          <div className="filters" style={{ margin: 0 }}>
            <div className="field-wrap" style={{ flex: "2 1 220px" }}>
              <label className="label">Keresés</label>
              <input className="field" placeholder="Feladat neve vagy szövege…" value={query} onChange={e => setQuery(e.target.value)} />
            </div>
            <div className="field-wrap" style={{ flex: "1 1 150px" }}>
              <label className="label">Szint</label>
              <select className="select" value={level} onChange={e => setLevel(e.target.value)}>
                <option value="mind">Minden szint</option><option value="kozep">Középszint</option><option value="emelt">Emelt szint</option>
              </select>
            </div>
            <div className="field-wrap" style={{ flex: "1 1 130px" }}>
              <label className="label">Év</label>
              <select className="select" value={year} onChange={e => setYear(e.target.value)}>
                <option value="mind">Összes év</option>{[2025, 2024, 2023].map(y => <option key={y} value={String(y)}>{y}</option>)}
              </select>
            </div>
            <div className="field-wrap" style={{ flex: "1 1 190px" }}>
              <label className="label">Témakör</label>
              <select className="select" value={topic} onChange={e => setTopic(e.target.value)}>
                <option value="mind">Összes témakör</option>{topics.map(t => <option key={t.slug} value={t.slug}>{t.name}</option>)}
              </select>
            </div>
          </div>
        </section>

        <div className="row" style={{ margin: "25px 0 13px" }}>
          <div><strong>{filtered.length} találat</strong><span className="muted small"> · bemutatóadatbázis</span></div>
          <span className="muted small">Rendezés: relevancia</span>
        </div>
        <div className="task-list">
          {filtered.map(task => (
            <Link className="task-row" href={`/feladatok/${task.id}`} key={task.id}>
              <div>
                <div className="task-title">{task.title}</div>
                <div className="task-meta">
                  <span>{task.year}. {task.session}</span><span>·</span><span>{levelLabel(task.level)}</span><span>·</span>
                  <span>{topics.find(t => t.slug === task.topic)?.name}</span><span>·</span><span>{task.points} pont</span>
                </div>
              </div>
              <span className="pill">Gyakorlás →</span>
            </Link>
          ))}
          {filtered.length === 0 && (
            <div className="card" style={{ textAlign: "center", padding: 34 }}>
              <div className="topic-icon" style={{ margin: "0 auto 14px" }}>⌕</div>
              <h3>Nem találtunk ilyen feladatot</h3>
              <p className="topic-desc">Próbálj más keresőkifejezést vagy módosítsd a szűrőket.</p>
              <button className="btn btn-outline" style={{ marginTop: 8 }} onClick={resetFilters}>Szűrők törlése</button>
            </div>
          )}
        </div>
      </main>
      <SiteFooter />
    </div>
  );
}
