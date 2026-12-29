"use client";

import Link from "next/link";
import { useState } from "react";
import { SolutionView } from "@/components/solution-view";

export type SampleTask = { id: string; number: string; title: string; intro: string; statement: string; max: number };
export type SampleCategory = { id: string; label: string; tasks: SampleTask[] };

type Result = { correct: boolean; points: number; max: number; solution: string };

function TaskCard({ task }: { task: SampleTask }) {
  const [answer, setAnswer] = useState("");
  const [result, setResult] = useState<Result | null>(null);
  const [message, setMessage] = useState("");
  const [busy, setBusy] = useState(false);

  async function check(event: React.FormEvent) {
    event.preventDefault();
    setBusy(true);
    setMessage("");
    try {
      const response = await fetch("/api/samples/check", { method: "POST", headers: { "Content-Type": "application/json" }, body: JSON.stringify({ task_id: task.id, answer }) });
      const json = await response.json();
      if (!response.ok) throw new Error(json.error ?? "Az ellenőrzés nem sikerült.");
      setResult(json);
    } catch (error) {
      setMessage(error instanceof Error ? error.message : "Az ellenőrzés nem sikerült.");
    } finally {
      setBusy(false);
    }
  }

  return (
    <article className="card" style={{ marginTop: 16 }}>
      <div className="task-meta"><span>{task.number}. feladat · {task.title} · {task.max} pont</span></div>
      {task.intro && <p className="callout" style={{ marginTop: 10, whiteSpace: "pre-wrap" }}>{task.intro}</p>}
      <p style={{ marginTop: 10, lineHeight: 1.7, whiteSpace: "pre-wrap" }}>{task.statement}</p>
      <form onSubmit={check} className="field-wrap" style={{ marginTop: 12 }}>
        <label className="label" htmlFor={`valasz-${task.id}`}>A válaszod</label>
        <input id={`valasz-${task.id}`} className="field" value={answer} maxLength={200} required onChange={e => { setAnswer(e.target.value); setResult(null); }} />
        <button type="submit" className="btn btn-primary" disabled={busy} style={{ marginTop: 8 }}>{busy ? "Ellenőrzés…" : "Ellenőrzöm"}</button>
      </form>
      {message && <div className="callout" role="alert" style={{ marginTop: 12 }}>{message}</div>}
      {result && (
        <>
          <div className={`feedback ${result.correct ? "feedback-good" : "feedback-bad"}`} role="status">
            <strong>{result.correct ? "Helyes válasz!" : "Nem jó válasz."}</strong>
            <div>Elért pont: <strong>{result.points} / {result.max}</strong></div>
          </div>
          <SolutionView markdown={result.solution} />
        </>
      )}
    </article>
  );
}

export function SampleTasks({ categories }: { categories: SampleCategory[] }) {
  const [active, setActive] = useState(categories[0].id);
  return (
    <>
      <div className="auth-tabs" role="group" aria-label="Szint" style={{ display: "flex", flexWrap: "wrap", gap: 8, marginTop: 8 }}>
        {categories.map(c => (
          <button key={c.id} type="button" className={`btn ${active === c.id ? "btn-primary" : "btn-outline"}`} aria-pressed={active === c.id} onClick={() => setActive(c.id)}>{c.label}</button>
        ))}
      </div>
      {categories.map(c => (
        <div key={c.id} hidden={active !== c.id}>
          {c.tasks.map(task => <TaskCard key={task.id} task={task} />)}
        </div>
      ))}
      <div className="card" style={{ marginTop: 22, textAlign: "center" }}>
        <p style={{ marginBottom: 12 }}>A teljes feladatbank és a vizsgaszimuláció előfizetéssel érhető el.</p>
        <Link href="/szuloknek/rendeles" className="btn btn-primary">Csomag kiválasztása</Link>
      </div>
    </>
  );
}
