"use client";

import { useEffect, useMemo, useState } from "react";
import Link from "next/link";
import { SiteHeader } from "@/components/site-header";
import { SiteFooter } from "@/components/site-footer";
import { LockedSets, useLockedSets } from "@/components/locked-content";
import { createClient } from "@/lib/supabase/client";
import { ExamBankTeaser, FreeSampleNotice, parseExamOverview, type ExamOverview } from "@/components/task-bank-teaser";
import { getPreviousVisit } from "@/lib/last-visit";
import { CATEGORY_LABEL, examDuration, paperCategory, sortPapers, type ExamPaperRow, type PaperCategory } from "@/lib/exam-papers";

const CATEGORY_ORDER: PaperCategory[] = ["kozep", "emelt", "felveteli"];

function PaperRow({ paper, isNew = false }: { paper: ExamPaperRow; isNew?: boolean }) {
  return (
    <Link className="task-row" href={`/vizsgak/${paper.id}`}>
      <div>
        <div className="task-title">
          {paper.title}
          {paper.is_free_sample && <span className="pill pill-green" style={{ marginLeft: 8 }}>Ingyenes minta</span>}
          {isNew && <span className="pill pill-green" style={{ marginLeft: 8 }}>Új</span>}
        </div>
        <div className="task-meta">
          <span>{paper.year}</span><span>·</span>
          <span>{paper.session === "egyeb" ? "Minta" : paper.session}</span><span>·</span>
          <span>{CATEGORY_LABEL[paperCategory(paper)]}</span><span>·</span>
          <span>{examDuration(paper)}</span>
        </div>
      </div>
      <span className="pill">Vizsga indítása →</span>
    </Link>
  );
}

export default function ExamListPage() {
  const [papers, setPapers] = useState<ExamPaperRow[]>([]);
  const [doneIds, setDoneIds] = useState<Set<string>>(new Set());
  const [previousVisit, setPreviousVisit] = useState<string | null>(null);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState("");
  const [overview, setOverview] = useState<ExamOverview | null>(null);
  const [loggedIn, setLoggedIn] = useState(false);

  useEffect(() => {
    let active = true;
    async function load() {
      const sb = createClient();
      const { data: { user } } = await sb.auth.getUser();
      const [papersRes, attemptsRes, previous, overviewRes] = await Promise.all([
        user
          ? sb.from("exam_papers").select("id,year,session,exam_type,level,title,created_at,is_free_sample").eq("status", "published")
          : Promise.resolve({ data: [], error: null }),
        user ? sb.from("exam_attempts").select("paper_id") : Promise.resolve({ data: [], error: null }),
        getPreviousVisit(),
        sb.rpc("get_exam_overview")
      ]);
      if (papersRes.error) throw papersRes.error;
      if (!active) return;
      setOverview(overviewRes.error ? null : parseExamOverview(overviewRes.data));
      setLoggedIn(Boolean(user));
      setPapers((papersRes.data ?? []) as ExamPaperRow[]);
      setDoneIds(new Set((attemptsRes.data ?? []).map((row: { paper_id: string }) => row.paper_id)));
      setPreviousVisit(previous);
      setLoading(false);
    }
    load().catch(e => {
      if (active) {
        setError(e instanceof Error ? e.message : "A feladatsorok nem tölthetők be.");
        setLoading(false);
      }
    });
    return () => { active = false; };
  }, []);

  const locked = useLockedSets();
  const open = useMemo(() => papers.filter(p => !doneIds.has(p.id) && !locked.some(l => l.id === p.id)), [papers, doneIds, locked]);
  const newPapers = useMemo(
    () => (previousVisit ? sortPapers(open.filter(p => p.created_at > previousVisit)) : []),
    [open, previousVisit]
  );
  const regular = useMemo(
    () => (previousVisit ? open.filter(p => p.created_at <= previousVisit) : open),
    [open, previousVisit]
  );

  if (!loading && !error && papers.length === 0 && overview && overview.total > 0) {
    return (
      <div className="shell">
        <SiteHeader />
        <main className="container" style={{ paddingBottom: 48 }}>
          <ExamBankTeaser overview={overview} loggedIn={loggedIn} />
        </main>
        <SiteFooter />
      </div>
    );
  }

  return (
    <div className="shell">
      <SiteHeader />
      <main className="container" style={{ paddingTop: 38, paddingBottom: 48 }}>
        <div className="eyebrow">Vizsgaszimuláció</div>
        <h1 style={{ fontSize: 36 }}>Feladatsorok</h1>
        <p className="lead" style={{ maxWidth: 760 }}>Gyakorolj teljes vizsgaszimulációval, a megfelelő időkeret mellett. A már megoldott feladatsorokat a Kész vizsgáim oldalon találod.</p>
        <div className="grid grid-2" style={{ margin: "22px 0" }}>
          <div className="card"><div className="stat-label">Középszint</div><div className="stat-value">180 perc</div><div className="stat-note">I. rész: 45 perc · II. rész: 135 perc</div></div>
          <div className="card"><div className="stat-label">Emelt szint</div><div className="stat-value">240 perc</div><div className="stat-note">A teljes idő szabadon osztható a feladatok között</div></div>
        </div>

        {!loading && papers.length > 0 && papers.every(p => p.is_free_sample) && overview && (
          <div style={{ marginBottom: 24 }}><FreeSampleNotice total={overview.total} unit="feladatsor" /></div>
        )}

        {loading ? (
          <div className="card muted">Publikált feladatsorok betöltése…</div>
        ) : error ? (
          <div className="callout">{error}</div>
        ) : papers.length === 0 ? (
          <div className="card">
            <h3>Még nincs publikált érettségi feladatsor</h3>
            <p className="muted">Amint az adminfelületen publikálásra kerül egy feladatsor, itt elindíthatod a vizsgaszimulációt.</p>
            <Link className="btn btn-outline" href="/feladatok" style={{ marginTop: 12 }}>Gyakorlás feladatbankból →</Link>
          </div>
        ) : (
          <>
            {newPapers.length > 0 && (
              <section aria-labelledby="uj-feladatlapok">
                <div className="section-sub" style={{ marginTop: 0 }}>
                  <h2 id="uj-feladatlapok">Utolsó belépés óta új feladatlap</h2>
                  <span className="muted small">{newPapers.length} új</span>
                </div>
                <div className="task-list">{newPapers.map(p => <PaperRow paper={p} isNew key={p.id} />)}</div>
              </section>
            )}

            {CATEGORY_ORDER.map(category => {
              const list = sortPapers(regular.filter(p => paperCategory(p) === category));
              if (list.length === 0) return null;
              return (
                <section key={category} aria-label={CATEGORY_LABEL[category]}>
                  <div className="section-sub">
                    <h2>{CATEGORY_LABEL[category]}</h2>
                    <span className="muted small">{list.length} feladatsor</span>
                  </div>
                  <div className="task-list">{list.map(p => <PaperRow paper={p} key={p.id} />)}</div>
                </section>
              );
            })}

            <LockedSets sets={locked} />

            {open.length === 0 && locked.length === 0 && (
              <div className="card">
                <h3>Minden elérhető feladatsort megoldottál.</h3>
                <p className="muted" style={{ marginTop: 8 }}>Az eredményeidet a Kész vizsgáim oldalon nézheted meg, onnan újra is indíthatod őket.</p>
                <Link className="btn btn-primary" href="/kesz-vizsgaim" style={{ marginTop: 12 }}>Kész vizsgáim →</Link>
              </div>
            )}
          </>
        )}
      </main>
      <SiteFooter />
    </div>
  );
}
