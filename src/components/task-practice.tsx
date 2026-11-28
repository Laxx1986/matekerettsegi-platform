"use client";

import { useMemo, useState } from "react";
import { checkDemoAnswer, demoTasks, topics } from "@/lib/demo-data";
import { levelLabel } from "@/lib/utils";

export function TaskPractice({ taskId }: { taskId: string }) {
  const task = useMemo(() => demoTasks.find((item) => item.id === taskId), [taskId]);
  const [answer, setAnswer] = useState("");
  const [submitted, setSubmitted] = useState(false);
  const [showSolution, setShowSolution] = useState(false);

  if (!task) return <div className="card">A keresett bemutatófeladat nem található.</div>;
  const correct = submitted && checkDemoAnswer(task, answer);
  const topicName = topics.find((topic) => topic.slug === task.topic)?.name ?? task.topic;

  return (
    <div className="card">
      <div className="row" style={{ justifyContent:"flex-start", flexWrap:"wrap" }}>
        <span className="pill">{levelLabel(task.level)}</span>
        <span className="pill">{topicName}</span>
        <span className="muted small">{task.year}. {task.session}</span>
        <span className="muted small">{task.points} pont</span>
      </div>
      <h2 style={{ marginTop:20 }}>{task.title}</h2>
      <div className="prose" style={{ marginTop:16, fontSize:17 }}>{task.statement}</div>
      <hr />
      <div className="field-wrap">
        <label className="label" htmlFor="answer">A válaszod</label>
        <div className="answer-box">
          <input id="answer" className="field" value={answer} onChange={(e) => { setAnswer(e.target.value); setSubmitted(false); }} placeholder="Írd be a végeredményt…" />
          <button className="btn btn-primary" disabled={!answer.trim()} onClick={() => setSubmitted(true)}>Ellenőrzés</button>
        </div>
      </div>
      {submitted && (
        <div className={`feedback ${correct ? "feedback-good" : "feedback-bad"}`}>
          <strong>{correct ? "Helyes válasz!" : "Ez most nem sikerült."}</strong>
          <div>{correct ? `Megszerezted a ${task.points} pontot.` : "Nézd meg a levezetést, majd próbáld meg újra."}</div>
          {!correct && <div style={{ marginTop:8 }}>Helyes végeredmény: <strong>{task.answer}</strong></div>}
        </div>
      )}
      <div style={{ marginTop:18 }}>
        <button className="btn btn-secondary" onClick={() => setShowSolution((value) => !value)}>{showSolution ? "Megoldás elrejtése" : "Részletes megoldás megmutatása"}</button>
        {showSolution && <div className="callout" style={{ marginTop:12 }}><strong>Mintamegoldás</strong><div style={{ marginTop:5 }}>{task.solution}</div></div>}
      </div>
      <p className="muted small" style={{ marginTop:18 }}>Bemutatófeladat: a válaszellenőrzés jelenleg számszerű végeredményre működik. Az éles rendszerben a feladat típusához illeszkedő, szerveroldali értékelés lesz.</p>
    </div>
  );
}
