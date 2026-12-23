"use client";

import { useEffect, useMemo, useState } from "react";
import Link from "next/link";
import { SiteHeader } from "@/components/site-header";
import { SiteFooter } from "@/components/site-footer";
import { createClient } from "@/lib/supabase/client";
import { KIND_LABEL, KIND_ORDER, shuffle, type OralAnswerResult, type OralKind, type OralQuiz, type OralQuestion } from "@/lib/oral-quiz";

type Phase = "loading" | "choose" | "running" | "done" | "error";

export function OralQuizRunner({ slug }: { slug: string }) {
  const [phase, setPhase] = useState<Phase>("loading");
  const [error, setError] = useState("");
  const [quiz, setQuiz] = useState<OralQuiz | null>(null);
  const [kinds, setKinds] = useState<OralKind[]>([]);
  const [count, setCount] = useState<number>(0);
  const [questions, setQuestions] = useState<OralQuestion[]>([]);
  const [index, setIndex] = useState(0);
  const [selected, setSelected] = useState<string | null>(null);
  const [result, setResult] = useState<OralAnswerResult | null>(null);
  const [score, setScore] = useState(0);
  const [wrongIds, setWrongIds] = useState<string[]>([]);
  const [checking, setChecking] = useState(false);

  useEffect(() => {
    let active = true;
    createClient()
      .rpc("get_oral_quiz", { p_topic: slug })
      .then(({ data, error: rpcError }) => {
        if (!active) return;
        if (rpcError) {
          setError(rpcError.code === "42501" ? "A szóbeli kérdések az emelt szintű csomaghoz tartoznak." : "A kvíz betöltése nem sikerült.");
          setPhase("error");
        } else if (!data) {
          setError("Ez a témakör nem található.");
          setPhase("error");
        } else {
          setQuiz(data as OralQuiz);
          setPhase("choose");
        }
      });
    return () => { active = false; };
  }, [slug]);

  const kindCounts = useMemo(() => {
    const counts: Partial<Record<OralKind, number>> = {};
    quiz?.questions.forEach(q => { counts[q.kind] = (counts[q.kind] ?? 0) + 1; });
    return counts;
  }, [quiz]);

  const pool = useMemo(
    () => (quiz ? quiz.questions.filter(q => kinds.length === 0 || kinds.includes(q.kind)) : []),
    [quiz, kinds]
  );

  function start(list: OralQuestion[]) {
    setQuestions(shuffle(list).map(q => ({ ...q, options: shuffle(q.options) })));
    setIndex(0);
    setSelected(null);
    setResult(null);
    setScore(0);
    setWrongIds([]);
    setPhase("running");
  }

  function startFromChoice() {
    const limit = count > 0 ? count : pool.length;
    start(shuffle(pool).slice(0, limit));
  }

  async function answer(optionId: string) {
    if (result || checking) return;
    const question = questions[index];
    setSelected(optionId);
    setChecking(true);
    const { data, error: rpcError } = await createClient().rpc("check_oral_answer", { p_question: question.id, p_option: optionId });
    setChecking(false);
    if (rpcError || !data) {
      setSelected(null);
      setError("A válasz ellenőrzése nem sikerült. Próbáld újra.");
      return;
    }
    setError("");
    const res = data as OralAnswerResult;
    setResult(res);
    if (res.correct) setScore(value => value + 1);
    else setWrongIds(ids => [...ids, question.id]);
  }

  function next() {
    if (index + 1 >= questions.length) {
      setPhase("done");
      return;
    }
    setIndex(index + 1);
    setSelected(null);
    setResult(null);
  }

  const question = questions[index];

  return (
    <div className="shell">
      <SiteHeader />
      <main className="container" style={{ paddingTop: 38, paddingBottom: 48, maxWidth: 860 }}>
        <Link href="/szobeli" className="small" style={{ color: "var(--brand)", fontWeight: 800 }}>← Vissza a témakörökhöz</Link>

        {phase === "loading" && <div className="card muted" style={{ marginTop: 18 }}>Kvíz betöltése…</div>}

        {phase === "error" && <div className="callout" style={{ marginTop: 18 }}>{error}</div>}

        {phase === "choose" && quiz && (
          <section style={{ marginTop: 18 }}>
            <div className="eyebrow">Szóbeli kvíz</div>
            <h1 style={{ fontSize: 34 }}>{quiz.topic.name}</h1>
            {quiz.topic.description && <p className="lead">{quiz.topic.description}</p>}
            <div className="card" style={{ marginTop: 18 }}>
              <h3>Mit szeretnél gyakorolni?</h3>
              <div className="row" style={{ justifyContent: "flex-start", flexWrap: "wrap", gap: 8, marginTop: 12 }}>
                {KIND_ORDER.filter(kind => kindCounts[kind]).map(kind => {
                  const on = kinds.includes(kind);
                  return (
                    <button
                      key={kind}
                      type="button"
                      className={on ? "btn btn-primary" : "btn btn-outline"}
                      aria-pressed={on}
                      onClick={() => setKinds(on ? kinds.filter(k => k !== kind) : [...kinds, kind])}
                    >
                      {KIND_LABEL[kind]} ({kindCounts[kind]})
                    </button>
                  );
                })}
              </div>
              <p className="muted small" style={{ marginTop: 10 }}>Ha nem választasz típust, mindegyik szerepel.</p>

              <h3 style={{ marginTop: 20 }}>Hány kérdés legyen?</h3>
              <div className="row" style={{ justifyContent: "flex-start", flexWrap: "wrap", gap: 8, marginTop: 12 }}>
                {[10, 20, 0].map(value => (
                  <button
                    key={value}
                    type="button"
                    className={count === value ? "btn btn-primary" : "btn btn-outline"}
                    aria-pressed={count === value}
                    onClick={() => setCount(value)}
                  >
                    {value === 0 ? `Mind (${pool.length})` : `${Math.min(value, pool.length)}`}
                  </button>
                ))}
              </div>

              <button type="button" className="btn btn-primary" style={{ marginTop: 22 }} disabled={pool.length === 0} onClick={startFromChoice}>
                Kvíz indítása →
              </button>
            </div>
          </section>
        )}

        {phase === "running" && question && (
          <section style={{ marginTop: 18 }}>
            <div className="row">
              <span className="pill">{KIND_LABEL[question.kind]}</span>
              <span className="muted small">{index + 1} / {questions.length} · {score} helyes</span>
            </div>
            <h2 style={{ marginTop: 14, fontSize: 24, lineHeight: 1.4 }}>{question.prompt}</h2>
            {question.hint && !result && <p className="muted small" style={{ marginTop: 8 }}>Tipp: {question.hint}</p>}

            <div className="task-list" style={{ marginTop: 18 }} role="radiogroup" aria-label="Válaszlehetőségek">
              {question.options.map(option => {
                const isCorrect = result?.correct_option_id === option.id;
                const isWrongPick = !!result && selected === option.id && !result.correct;
                const style: React.CSSProperties = {
                  textAlign: "left",
                  cursor: result ? "default" : "pointer",
                  borderColor: isCorrect ? "#34d399" : isWrongPick ? "#f87171" : undefined,
                  background: isCorrect ? "rgba(52,211,153,.12)" : isWrongPick ? "rgba(248,113,113,.12)" : undefined
                };
                return (
                  <button
                    key={option.id}
                    type="button"
                    role="radio"
                    aria-checked={selected === option.id}
                    className="task-row"
                    style={style}
                    disabled={!!result || checking}
                    onClick={() => void answer(option.id)}
                  >
                    <span className="task-title" style={{ fontWeight: 600 }}>{option.text}</span>
                    {isCorrect && <span className="pill pill-green">Helyes</span>}
                    {isWrongPick && <span className="pill">Nem ez</span>}
                  </button>
                );
              })}
            </div>

            {error && <div className="callout" style={{ marginTop: 14 }}>{error}</div>}

            {result && (
              <div className="callout" style={{ marginTop: 18 }}>
                <strong>{result.correct ? "Helyes válasz." : "Nem ez a helyes válasz."}</strong>
                <p style={{ marginTop: 8, lineHeight: 1.7 }}>{result.explanation}</p>
                <button type="button" className="btn btn-primary" style={{ marginTop: 14 }} onClick={next}>
                  {index + 1 >= questions.length ? "Eredmény megtekintése" : "Következő kérdés →"}
                </button>
              </div>
            )}
          </section>
        )}

        {phase === "done" && quiz && (
          <section className="card" style={{ marginTop: 18 }}>
            <div className="eyebrow">{quiz.topic.name}</div>
            <h1 style={{ fontSize: 30 }}>Kész a kvíz</h1>
            <p className="lead">{score} helyes válasz {questions.length} kérdésből.</p>
            <div className="row" style={{ justifyContent: "flex-start", flexWrap: "wrap", gap: 10, marginTop: 16 }}>
              {wrongIds.length > 0 && (
                <button type="button" className="btn btn-primary" onClick={() => start(questions.filter(q => wrongIds.includes(q.id)))}>
                  A hibásak újra ({wrongIds.length})
                </button>
              )}
              <button type="button" className="btn btn-outline" onClick={() => setPhase("choose")}>Új kvíz ebből a témakörből</button>
              <Link className="btn btn-outline" href="/szobeli">Másik témakör</Link>
            </div>
          </section>
        )}
      </main>
      <SiteFooter />
    </div>
  );
}
