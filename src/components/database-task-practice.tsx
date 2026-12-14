"use client";

import Link from "next/link";
import { useEffect, useMemo, useState } from "react";
import { createClient } from "@/lib/supabase/client";
import { SolutionView } from "@/components/solution-view";

type AnswerOption = {
  id?: string;
  value?: string;
  label?: string;
  text?: string;
};

type PaperInfo = {
  title: string;
  year: number;
  session: string;
  level: "kozep" | "emelt" | null;
  exam_type: "erettsegi" | "kozepiskolai_felveteli";
};

type TopicInfo = {
  name: string;
  slug: string;
};

type Sibling = { id: string; task_number: string };

type DatabaseTask = {
  id: string;
  paper_id: string;
  task_number: string;
  title: string;
  statement_md: string;
  statement_json: Record<string, unknown> | null;
  answer_type: string;
  max_points: number;
  exam_papers: PaperInfo | PaperInfo[] | null;
  topics: TopicInfo | TopicInfo[] | null;
};

type SubmissionResult = {
  is_correct: boolean | null;
  requires_manual_review: boolean;
  awarded_points: number;
  max_points: number;
  feedback: string;
  sample_solution: string | null;
};

function firstRelation<T>(value: T | T[] | null): T | null {
  return Array.isArray(value) ? value[0] ?? null : value;
}

function optionText(option: AnswerOption, fallback: string) {
  return option.label ?? option.text ?? option.value ?? fallback;
}

export function DatabaseTaskPractice({ taskId }: { taskId: string }) {
  const [task, setTask] = useState<DatabaseTask | null>(null);
  const [siblings, setSiblings] = useState<Sibling[]>([]);
  const [answer, setAnswer] = useState("");
  const [result, setResult] = useState<SubmissionResult | null>(null);
  const [loading, setLoading] = useState(true);
  const [busy, setBusy] = useState(false);
  const [message, setMessage] = useState("");

  useEffect(() => {
    let active = true;

    async function load() {
      const supabase = createClient();
      const { data: { user } } = await supabase.auth.getUser();
      if (!user) {
        if (active) {
          setMessage("A feladat megnyitásához jelentkezz be.");
          setLoading(false);
        }
        return;
      }

      const { data, error } = await supabase
        .from("tasks")
        .select("id,paper_id,task_number,title,statement_md,statement_json,answer_type,max_points,exam_papers(title,year,session,level,exam_type),topics(name,slug)")
        .eq("id", taskId)
        .eq("status", "published")
        .maybeSingle();

      if (!active) return;
      if (error) {
        setMessage("A feladat betöltése nem sikerült.");
      } else if (!data) {
        setMessage("Ez a feladat nem érhető el a fiókodhoz. Ellenőrizd az aktív hozzáférésedet.");
      } else {
        const loaded = data as unknown as DatabaseTask;
        setTask(loaded);
        const main = loaded.task_number.split("/")[0];
        if (loaded.task_number.includes("/")) {
          const { data: parts } = await supabase
            .from("tasks")
            .select("id,task_number")
            .eq("paper_id", loaded.paper_id)
            .eq("status", "published")
            .like("task_number", `${main}/%`);
          if (active && parts) {
            setSiblings((parts as Sibling[]).sort((a, b) => a.task_number.localeCompare(b.task_number, "hu", { numeric: true })));
          }
        }
      }
      setLoading(false);
    }

    load().catch(error => {
      if (active) {
        setMessage(error instanceof Error ? error.message : "A feladat betöltése sikertelen.");
        setLoading(false);
      }
    });

    return () => { active = false; };
  }, [taskId]);

  const paper = useMemo(() => firstRelation(task?.exam_papers ?? null), [task]);
  const topic = useMemo(() => firstRelation(task?.topics ?? null), [task]);
  const groupIntro = useMemo(() => {
    const raw = task?.statement_json?.group_intro;
    return typeof raw === "string" && raw.trim() ? raw : "";
  }, [task]);
  const options = useMemo(() => {
    const raw = task?.statement_json?.options;
    return Array.isArray(raw) ? raw as AnswerOption[] : [];
  }, [task]);

  async function submit(e: React.FormEvent) {
    e.preventDefault();
    if (!task || !answer.trim()) return;

    setBusy(true);
    setMessage("");
    setResult(null);

    try {
      const supabase = createClient();
      const payload = task.answer_type === "multiple_choice"
        ? { option_id: answer }
        : { value: answer };

      const { data, error } = await supabase.rpc("submit_task_answer", {
        p_task_id: task.id,
        p_answer: payload
      });

      if (error) throw error;
      setResult(data as SubmissionResult);
    } catch (error) {
      setMessage(error instanceof Error ? error.message : "A válasz ellenőrzése sikertelen.");
    } finally {
      setBusy(false);
    }
  }

  if (loading) return <div className="card muted">Feladat betöltése…</div>;

  if (!task) {
    return (
      <div className="card">
        <div className="eyebrow">Hozzáférés szükséges</div>
        <h2 style={{ marginTop: 8 }}>Ez a feladat most nem érhető el.</h2>
        <p className="topic-desc" style={{ marginTop: 10 }}>{message}</p>
        <div style={{ display: "flex", gap: 10, flexWrap: "wrap", marginTop: 18 }}>
          <Link href="/elofizetes" className="btn btn-primary">Csomagok megtekintése</Link>
          <Link href="/feladatok" className="btn btn-outline">Vissza a feladatbankhoz</Link>
        </div>
      </div>
    );
  }

  return (
    <div className="card">
      <div className="row" style={{ justifyContent: "flex-start", flexWrap: "wrap" }}>
        <span className="pill">{paper?.exam_type === "kozepiskolai_felveteli" ? "Központi felvételi" : paper?.level === "emelt" ? "Emelt szint" : "Középszint"}</span>
        {topic && <span className="pill">{topic.name}</span>}
        {paper && <span className="muted small">{paper.year} · {paper.session}</span>}
        <span className="muted small">{Number(task.max_points)} pont</span>
      </div>

      <h1 style={{ fontSize: 32, marginTop: 20 }}>{task.task_number}. {task.title}</h1>
      {groupIntro && <div className="callout" style={{ marginTop: 16, whiteSpace: "pre-wrap" }}>{groupIntro}</div>}
      {siblings.length > 1 && (
        <div className="row" style={{ justifyContent: "flex-start", flexWrap: "wrap", marginTop: 14, gap: 8 }}>
          <span className="muted small">A feladat részei:</span>
          {siblings.map(part => (
            part.id === task.id
              ? <span className="pill" key={part.id} aria-current="true">{part.task_number.split("/")[1] ?? part.task_number}</span>
              : <Link className="pill pill-green" href={`/feladatok/${part.id}`} key={part.id}>{part.task_number.split("/")[1] ?? part.task_number}</Link>
          ))}
        </div>
      )}
      <div className="prose" style={{ marginTop: 16, fontSize: 16, whiteSpace: "pre-wrap" }}>{task.statement_md}</div>

      <hr />
      <form onSubmit={submit} className="field-wrap">
        <label className="label" htmlFor="task-answer">A válaszod</label>
        {task.answer_type === "multiple_choice" && options.length > 0 ? (
          <div className="field-wrap">
            {options.map((option, index) => {
              const value = option.id ?? option.value ?? String(index);
              return (
                <label className="task-row" key={value} style={{ cursor: "pointer", justifyContent: "flex-start" }}>
                  <input type="radio" name="task-answer" checked={answer === value} onChange={() => setAnswer(value)} />
                  <span>{optionText(option, `Válasz ${index + 1}`)}</span>
                </label>
              );
            })}
          </div>
        ) : (
          <textarea
            id="task-answer"
            className="field"
            rows={task.answer_type === "numeric" ? 2 : 4}
            value={answer}
            onChange={event => setAnswer(event.target.value)}
            placeholder={task.answer_type === "numeric" ? "Add meg a számértéket…" : "Írd le a válaszodat…"}
          />
        )}
        <button className="btn btn-primary" type="submit" disabled={busy || !answer.trim()} style={{ marginTop: 8 }}>
          {busy ? "Válasz ellenőrzése…" : "Válasz beadása"}
        </button>
      </form>

      {message && <div className="callout" style={{ marginTop: 14 }}>{message}</div>}
      {result && (
        <div className={`feedback ${result.requires_manual_review ? "" : result.is_correct ? "feedback-good" : "feedback-bad"}`} style={result.requires_manual_review ? { background: "rgba(120,140,190,.12)", color: "#d8e1fa", border: "1px solid var(--line)" } : undefined}>
          <strong>{result.requires_manual_review ? "Kézi értékelés szükséges" : result.is_correct ? "Helyes válasz!" : "A válasz nem helyes."}</strong>
          <div>{result.feedback}</div>
          <div style={{ marginTop: 6 }}>Elért pont: <strong>{result.awarded_points} / {result.max_points}</strong></div>
          {result.sample_solution && <SolutionView markdown={result.sample_solution} open={!result.is_correct} />}
        </div>
      )}
    </div>
  );
}
