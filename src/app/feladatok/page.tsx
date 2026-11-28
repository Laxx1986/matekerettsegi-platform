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

  return <div className="shell"><SiteHeader /><main className="container" style={{ paddingTop:38 }}>
    <div className="eyebrow">Feladatbank</div><h1 style={{ fontSize:36 }}>Találd meg a következő feladatodat!</h1>
    <p className="lead">Szűrj szint, év és témakör szerint. A bemutatóban a keresés és a szűrők már működnek.</p>
    <div className="filters">
      <div className="field-wrap" style={{ flex:"2 1 220px" }}><label className="label">Keresés</label><input className="field" placeholder="Feladat neve vagy szövege…" value={query} onChange={(e)=>setQuery(e.target.value)} /></div>
      <div className="field-wrap" style={{ flex:"1 1 150px" }}><label className="label">Szint</label><select className="select" value={level} onChange={(e)=>setLevel(e.target.value)}><option value="mind">Mindkettő</option><option value="kozep">Középszint</option><option value="emelt">Emelt szint</option></select></div>
      <div className="field-wrap" style={{ flex:"1 1 130px" }}><label className="label">Év</label><select className="select" value={year} onChange={(e)=>setYear(e.target.value)}><option value="mind">Összes év</option>{[2025,2024,2023].map((y)=><option key={y}>{y}</option>)}</select></div>
      <div className="field-wrap" style={{ flex:"1 1 190px" }}><label className="label">Témakör</label><select className="select" value={topic} onChange={(e)=>setTopic(e.target.value)}><option value="mind">Összes témakör</option>{topics.map((t)=><option key={t.slug} value={t.slug}>{t.name}</option>)}</select></div>
    </div>
    <div className="row" style={{ margin:"22px 0 12px" }}><strong>{filtered.length} feladat található</strong><span className="muted small">Bemutatóadatbázis</span></div>
    <div className="task-list">{filtered.map((task)=><Link className="task-row" href={`/feladatok/${task.id}`} key={task.id}><div><div className="task-title">{task.title}</div><div className="task-meta"><span>{task.year}. {task.session}</span><span>·</span><span>{levelLabel(task.level)}</span><span>·</span><span>{topics.find(t=>t.slug===task.topic)?.name}</span><span>·</span><span>{task.points} pont</span></div></div><span className="pill">Gyakorlás →</span></Link>)}
      {filtered.length===0 && <div className="card muted">Nincs a szűrésnek megfelelő feladat. Módosítsd a keresést vagy a szűrőket.</div>}
    </div>
  </main><SiteFooter /></div>;
}
