"use client";

import Link from "next/link";
import { useEffect, useMemo, useState } from "react";
import { SiteHeader } from "@/components/site-header";
import { SiteFooter } from "@/components/site-footer";
import { createClient } from "@/lib/supabase/client";
import { relation } from "@/lib/task-groups";

type TopicLink = { name: string; slug: string };
type ProgressRow = {
  topic_id: string;
  attempted_count: number;
  correct_count: number;
  total_points: number;
  topics: TopicLink | TopicLink[] | null;
};

const hu = (value: number) => value.toLocaleString("hu-HU", { maximumFractionDigits: 1 });
const percent = (correct: number, all: number) => (all > 0 ? Math.round((correct / all) * 100) : 0);

export default function ResultsPage() {
  const [rows, setRows] = useState<ProgressRow[]>([]);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState("");

  useEffect(() => {
    let active = true;
    async function load() {
      const supabase = createClient();
      const { data: { user } } = await supabase.auth.getUser();
      if (!user) throw new Error("no user");
      const { data, error } = await supabase
        .from("topic_progress")
        .select("topic_id,attempted_count,correct_count,total_points,topics(name,slug)")
        .eq("user_id", user.id);
      if (error) throw error;
      if (!active) return;
      setRows((data ?? []) as unknown as ProgressRow[]);
      setLoading(false);
    }
    load().catch(() => {
      if (!active) return;
      setError("Az eredményeid most nem tölthetők be. Próbáld újra később.");
      setLoading(false);
    });
    return () => { active = false; };
  }, []);

  const total = useMemo(() => rows.reduce((sum, row) => ({
    attempted: sum.attempted + row.attempted_count,
    correct: sum.correct + row.correct_count,
    points: sum.points + Number(row.total_points)
  }), { attempted: 0, correct: 0, points: 0 }), [rows]);

  // A leggyengébb témakör kerül előre, mert ott érdemes gyakorolni.
  const sorted = useMemo(() => [...rows].sort((a, b) =>
    percent(a.correct_count, a.attempted_count) - percent(b.correct_count, b.attempted_count)), [rows]);

  return (
    <div className="shell">
      <SiteHeader />
      <main className="container" style={{ paddingBottom: 48 }}>
        <section className="page-heading">
          <h1>Eredményeim</h1>
          <p className="lead">Az automatikusan értékelt válaszaid összesítése. Elöl azok a témakörök állnak, ahol a legkisebb a helyes válaszok aránya.</p>
        </section>

        {loading ? (
          <div className="card muted">Eredmények betöltése…</div>
        ) : error ? (
          <div className="callout" role="alert">{error}</div>
        ) : rows.length === 0 ? (
          <div className="card">
            <h2>Még nincs értékelt válaszod</h2>
            <p className="topic-desc" style={{ margin: "10px 0 18px" }}>Oldj meg egy feladatot, és itt témakörönként látod majd, hogyan haladsz.</p>
            <Link href="/feladatok" className="btn btn-primary">Feladatbank megnyitása</Link>
          </div>
        ) : (
          <>
            <section className="grid grid-3" aria-label="Összesítés">
              <div className="card"><div className="stat-label">Beadott válasz</div><div className="stat-value">{hu(total.attempted)}</div></div>
              <div className="card"><div className="stat-label">Helyes válaszok aránya</div><div className="stat-value">{percent(total.correct, total.attempted)}%</div></div>
              <div className="card"><div className="stat-label">Összegyűjtött pont</div><div className="stat-value">{hu(total.points)}</div></div>
            </section>

            <div className="section-sub"><h2>Témakörök</h2></div>
            <div className="task-list">
              {sorted.map(row => {
                const topic = relation(row.topics);
                const rate = percent(row.correct_count, row.attempted_count);
                return (
                  <Link className="task-row" href={topic ? `/temakorok/${topic.slug}` : "/temakorok"} key={row.topic_id}>
                    <div style={{ flex: 1, minWidth: 0 }}>
                      <div className="task-title">{topic?.name ?? "Egyéb feladatok"}</div>
                      <div className="task-meta"><span>{hu(row.correct_count)} helyes a {hu(row.attempted_count)} válaszból</span><span>·</span><span>{hu(Number(row.total_points))} pont</span></div>
                      <div className="progress" style={{ marginTop: 10 }} aria-hidden="true"><span style={{ width: `${rate}%` }} /></div>
                    </div>
                    <strong style={{ fontSize: 20 }}>{rate}%</strong>
                  </Link>
                );
              })}
            </div>
          </>
        )}
      </main>
      <SiteFooter />
    </div>
  );
}
