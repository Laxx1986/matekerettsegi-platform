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
    <div className="puzzle-grid">
      {entries.map(entry => {
        const older = (entry.archive ?? []).filter(item => item.id !== entry.previous?.id);
        return (
          <article className="puzzle-card" key={entry.level} aria-label={`Napi feladvány, ${levelLabels[entry.level]}`}>
            <div className="row" style={{ justifyContent: "flex-start", flexWrap: "wrap" }}>
              <span className="puzzle-flag">Mai feladvány</span>
              <span className="pill">{levelLabels[entry.level]}</span>
              {entry.today && <span className="muted small">{formatDate(entry.today.date)}</span>}
            </div>

            {entry.today ? (
              <>
                <h3>{entry.today.title}</h3>
                <div className="puzzle-statement">{entry.today.statement_md}</div>
                {entry.today.hint_md && (
                  <details style={{ marginTop: 12 }}>
                    <summary>Segítség</summary>
                    <div className="prose" style={{ fontSize: 16, whiteSpace: "pre-wrap" }}>{entry.today.hint_md}</div>
                  </details>
                )}
                <p className="muted small" style={{ margin: "12px 0 0" }}>A megoldás holnap kerül ki.</p>
              </>
            ) : (
              <p className="topic-desc" style={{ marginTop: 16 }}>Mára még nincs feladvány ezen a szinten.</p>
            )}

            {(entry.previous || older.length > 0) && (
              <div className="puzzle-more">
                {entry.previous && <PastPuzzle item={entry.previous} label="Az előző feladvány megoldása" />}
                {older.length > 0 && (
                  <details>
                    <summary>Korábbi feladványok ({older.length})</summary>
                    <div style={{ display: "grid", gap: 6, paddingLeft: 14 }}>
                      {older.map(item => <PastPuzzle item={item} key={item.id} />)}
                    </div>
                  </details>
                )}
              </div>
            )}
          </article>
        );
      })}
    </div>
  );
}

function PastPuzzle({ item, label }: { item: PreviousPuzzle; label?: string }) {
  return (
    <details>
      <summary>{label ?? `${formatDate(item.date)} · ${item.title}`}</summary>
      {label && <p className="muted small" style={{ margin: "4px 0 0" }}>{formatDate(item.date)} · {item.title}</p>}
      <div className="prose" style={{ marginTop: 6, fontSize: 16, whiteSpace: "pre-wrap" }}>{item.statement_md}</div>
      {item.final_answer && <p style={{ margin: "10px 0 0" }}>Végeredmény: <strong>{item.final_answer}</strong></p>}
      {item.solution_md && <SolutionView markdown={item.solution_md} title="Megoldás" open />}
    </details>
  );
}
