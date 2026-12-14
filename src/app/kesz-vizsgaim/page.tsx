"use client";

import { useEffect, useState } from "react";
import Link from "next/link";
import { SiteHeader } from "@/components/site-header";
import { SiteFooter } from "@/components/site-footer";
import { createClient } from "@/lib/supabase/client";
import { CATEGORY_LABEL, paperCategory, paperSequenceSort, type ExamPaperRow } from "@/lib/exam-papers";

type Attempt = {
  id: string;
  paper_id: string;
  earned: number;
  max_points: number;
  answered_count: number;
  total_count: number;
  finished_at: string;
  exam_papers: Pick<ExamPaperRow, "id" | "year" | "session" | "exam_type" | "level" | "title"> | Pick<ExamPaperRow, "id" | "year" | "session" | "exam_type" | "level" | "title">[] | null;
};

type Done = {
  paper: NonNullable<ReturnType<typeof firstPaper>>;
  latest: Attempt;
  count: number;
};

function firstPaper(value: Attempt["exam_papers"]) {
  return Array.isArray(value) ? value[0] ?? null : value;
}

function formatDate(iso: string) {
  return new Date(iso).toLocaleDateString("hu-HU", { year: "numeric", month: "long", day: "numeric" });
}

function pointText(value: number) {
  return Number.isInteger(value) ? String(value) : value.toFixed(1).replace(".", ",");
}

export default function DoneExamsPage() {
  const [items, setItems] = useState<Done[]>([]);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState("");

  useEffect(() => {
    let active = true;
    async function load() {
      const sb = createClient();
      const { data, error } = await sb
        .from("exam_attempts")
        .select("id,paper_id,earned,max_points,answered_count,total_count,finished_at,exam_papers(id,year,session,exam_type,level,title)")
        .order("finished_at", { ascending: false });
      if (error) throw error;
      const byPaper = new Map<string, Done>();
      for (const attempt of (data ?? []) as unknown as Attempt[]) {
        const paper = firstPaper(attempt.exam_papers);
        if (!paper) continue;
        const known = byPaper.get(attempt.paper_id);
        if (known) known.count += 1;
        else byPaper.set(attempt.paper_id, { paper, latest: attempt, count: 1 });
      }
      if (!active) return;
      setItems(paperSequenceSort(Array.from(byPaper.values()), item => item.paper));
      setLoading(false);
    }
    load().catch(e => {
      if (active) {
        setError(e instanceof Error ? e.message : "A kész vizsgák nem tölthetők be.");
        setLoading(false);
      }
    });
    return () => { active = false; };
  }, []);

  return (
    <div className="shell">
      <SiteHeader />
      <main className="container" style={{ paddingTop: 38, paddingBottom: 48 }}>
        <div className="eyebrow">Vizsgaszimuláció</div>
        <h1 style={{ fontSize: 36 }}>Kész vizsgáim</h1>
        <p className="lead" style={{ maxWidth: 760 }}>Az általad már beadott feladatsorok a legutóbbi eredménnyel. Bármelyiket újra megoldhatod.</p>

        {loading ? (
          <div className="card muted" style={{ marginTop: 22 }}>Kész vizsgák betöltése…</div>
        ) : error ? (
          <div className="callout" style={{ marginTop: 22 }}>{error}</div>
        ) : items.length === 0 ? (
          <div className="card" style={{ marginTop: 22 }}>
            <h3>Még nincs beadott vizsgád</h3>
            <p className="muted" style={{ marginTop: 8 }}>Amint beadsz egy feladatsort, az eredménnyel együtt itt jelenik meg.</p>
            <Link className="btn btn-primary" href="/vizsgak" style={{ marginTop: 12 }}>Feladatsorok →</Link>
          </div>
        ) : (
          <div className="task-list" style={{ marginTop: 22 }}>
            {items.map(({ paper, latest, count }) => (
              <Link className="task-row" href={`/vizsgak/${paper.id}`} key={paper.id}>
                <div>
                  <div className="task-title">{paper.title}</div>
                  <div className="task-meta">
                    <span>{CATEGORY_LABEL[paperCategory(paper)]}</span><span>·</span>
                    <span>Beadva: {formatDate(latest.finished_at)}</span><span>·</span>
                    <span>{latest.answered_count} / {latest.total_count} alpont megválaszolva</span>
                    {count > 1 && <><span>·</span><span>{count}. megoldás</span></>}
                  </div>
                </div>
                <span className="pill pill-green">
                  {pointText(Number(latest.earned))}{Number(latest.max_points) > 0 ? ` / ${pointText(Number(latest.max_points))}` : ""} pont
                </span>
              </Link>
            ))}
          </div>
        )}
        <p className="muted small" style={{ marginTop: 14 }}>Az eredmény az automatikusan értékelt válaszokból áll. A kézi értékelést igénylő feladatok pontjai nem szerepelnek benne.</p>
      </main>
      <SiteFooter />
    </div>
  );
}
