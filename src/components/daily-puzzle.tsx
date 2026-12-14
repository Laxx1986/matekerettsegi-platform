"use client";

import Link from "next/link";
import { useEffect, useState } from "react";
import { createClient } from "@/lib/supabase/client";
import { SolutionView } from "@/components/solution-view";

type TodayPuzzle = {
  id: string;
  date: string;
  title: string;
  statement_md: string;
  hint_md: string | null;
};

type PreviousPuzzle = {
  id: string;
  date: string;
  title: string;
  statement_md: string;
  final_answer: string | null;
  solution_md: string | null;
};

type LevelEntry = {
  level: "felveteli" | "kozep" | "emelt";
  today: TodayPuzzle | null;
  previous: PreviousPuzzle | null;
  archive?: PreviousPuzzle[];
};

const levelLabels: Record<LevelEntry["level"], string> = {
  felveteli: "Központi felvételi",
  kozep: "Középszint",
  emelt: "Emelt szint"
};

function formatDate(value: string) {
  return new Date(`${value}T12:00:00`).toLocaleDateString("hu-HU", {
    year: "numeric",
    month: "long",
    day: "numeric"
  });
}

export function DailyPuzzle() {
  const [entries, setEntries] = useState<LevelEntry[]>([]);
  const [signedIn, setSignedIn] = useState(false);
  const [loading, setLoading] = useState(true);
  const [message, setMessage] = useState("");

  useEffect(() => {
    let active = true;

    async function load() {
      const supabase = createClient();
      const { data: { user } } = await supabase.auth.getUser();
      if (!active) return;
      if (!user) {
        setSignedIn(false);
        setLoading(false);
        return;
      }
      setSignedIn(true);

      const { data, error } = await supabase.rpc("get_daily_puzzles");
      if (!active) return;
      if (error) {
        setMessage("A napi feladvány betöltése nem sikerült.");
      } else {
        setEntries(Array.isArray(data) ? (data as LevelEntry[]) : []);
      }
      setLoading(false);
    }

    load().catch(error => {
      if (active) {
        setMessage(error instanceof Error ? error.message : "A napi feladvány betöltése sikertelen.");
        setLoading(false);
      }
    });

    return () => { active = false; };
  }, []);

  if (loading) return <div className="card muted">Napi feladvány betöltése…</div>;

  if (!signedIn) {
    return (
      <div className="card">
        <div className="eyebrow">Napi feladvány</div>
        <h3 style={{ marginTop: 8 }}>Minden nap egy új feladvány az előfizetett szintedhez.</h3>
        <p className="topic-desc" style={{ marginTop: 10 }}>A feladvány megnyitásához jelentkezz be.</p>
        <div style={{ display: "flex", gap: 10, flexWrap: "wrap", marginTop: 16 }}>
          <Link href="/belepes" className="btn btn-primary">Belépés vagy regisztráció</Link>
          <Link href="/elofizetes" className="btn btn-outline">Csomagok megtekintése</Link>
        </div>
      </div>
    );
  }

  if (message) return <div className="callout">{message}</div>;

  if (entries.length === 0) {
    return (
      <div className="card">
        <div className="eyebrow">Napi feladvány</div>
        <h3 style={{ marginTop: 8 }}>A napi feladvány az előfizetőknek jár.</h3>
        <p className="topic-desc" style={{ marginTop: 10 }}>
          Aktív hozzáféréssel azt a feladványt látod, amelyik a megvásárolt szintedhez tartozik.
        </p>
        <div style={{ marginTop: 16 }}>
          <Link href="/elofizetes" className="btn btn-primary">Csomagok megtekintése</Link>
        </div>
      </div>
    );
  }

  return (
    <div className="field-wrap" style={{ display: "grid", gap: 18 }}>
      {entries.map(entry => (
        <article className="card" key={entry.level}>
          <div className="row" style={{ justifyContent: "flex-start", flexWrap: "wrap" }}>
            <span className="pill">{levelLabels[entry.level]}</span>
            {entry.today && <span className="muted small">{formatDate(entry.today.date)}</span>}
          </div>

          {entry.today ? (
            <>
              <h3 style={{ marginTop: 16 }}>{entry.today.title}</h3>
              <div className="prose" style={{ marginTop: 12, fontSize: 16, whiteSpace: "pre-wrap" }}>
                {entry.today.statement_md}
              </div>
              {entry.today.hint_md && (
                <details style={{ marginTop: 12 }}>
                  <summary style={{ cursor: "pointer", fontWeight: 800 }}>Segítség</summary>
                  <div className="prose" style={{ marginTop: 8, fontSize: 15, whiteSpace: "pre-wrap" }}>
                    {entry.today.hint_md}
                  </div>
                </details>
              )}
              <p className="muted small" style={{ marginTop: 14 }}>A megoldás holnap kerül ki.</p>
            </>
          ) : (
            <p className="topic-desc" style={{ marginTop: 16 }}>Mára még nincs feladvány ezen a szinten.</p>
          )}

          {entry.previous && (
            <>
              <hr />
              <div className="eyebrow">Az előző feladvány · {formatDate(entry.previous.date)}</div>
              <h4 style={{ marginTop: 8 }}>{entry.previous.title}</h4>
              <div className="prose" style={{ marginTop: 8, fontSize: 15, whiteSpace: "pre-wrap" }}>
                {entry.previous.statement_md}
              </div>
              {entry.previous.final_answer && (
                <p style={{ marginTop: 10 }}>Végeredmény: <strong>{entry.previous.final_answer}</strong></p>
              )}
              {entry.previous.solution_md && (
                <SolutionView markdown={entry.previous.solution_md} title="Megoldás" />
              )}
            </>
          )}

          {entry.archive && entry.archive.length > 1 && (
            <>
              <hr />
              <details>
                <summary style={{ cursor: "pointer", fontWeight: 800 }}>
                  Korábbi feladványok (utolsó 30 nap, {entry.archive.length} db)
                </summary>
                <div style={{ display: "grid", gap: 10, marginTop: 12 }}>
                  {entry.archive.map(item => (
                    <details key={item.id}>
                      <summary style={{ cursor: "pointer" }}>
                        {formatDate(item.date)} · {item.title}
                      </summary>
                      <div className="prose" style={{ marginTop: 8, fontSize: 15, whiteSpace: "pre-wrap" }}>
                        {item.statement_md}
                      </div>
                      {item.final_answer && (
                        <p style={{ marginTop: 10 }}>Végeredmény: <strong>{item.final_answer}</strong></p>
                      )}
                      {item.solution_md && <SolutionView markdown={item.solution_md} title="Megoldás" />}
                    </details>
                  ))}
                </div>
              </details>
            </>
          )}
        </article>
      ))}
    </div>
  );
}
