"use client";

import { useEffect, useState } from "react";
import Link from "next/link";
import { SiteHeader } from "@/components/site-header";
import { SiteFooter } from "@/components/site-footer";
import { createClient } from "@/lib/supabase/client";
import { KIND_LABEL, KIND_ORDER, type OralKind } from "@/lib/oral-quiz";

type OralTopic = {
  slug: string;
  name: string;
  description: string | null;
  total: number;
  kinds: Partial<Record<OralKind, number>>;
};

export default function OralTopicsPage() {
  const [topics, setTopics] = useState<OralTopic[]>([]);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState("");

  useEffect(() => {
    let active = true;
    createClient()
      .rpc("get_oral_topics")
      .then(({ data, error: rpcError }) => {
        if (!active) return;
        if (rpcError) setError("A témakörök betöltése nem sikerült.");
        else setTopics((data ?? []) as OralTopic[]);
        setLoading(false);
      });
    return () => { active = false; };
  }, []);

  const total = topics.reduce((sum, topic) => sum + topic.total, 0);

  return (
    <div className="shell">
      <SiteHeader />
      <main className="container" style={{ paddingTop: 38, paddingBottom: 48 }}>
        <div className="eyebrow">Emelt szint · szóbeli felkészülés</div>
        <h1 style={{ fontSize: 36 }}>Szóbeli tételek</h1>
        <p className="lead" style={{ maxWidth: 760 }}>
          Fogalmak, képletek, tételek és bizonyítások feleletválasztós kérdésekkel, témakörönként. Válassz egy témakört, és indítsd el a kvízt.
        </p>

        {loading ? (
          <div className="card muted" style={{ marginTop: 22 }}>Témakörök betöltése…</div>
        ) : error ? (
          <div className="callout" style={{ marginTop: 22 }}>{error}</div>
        ) : topics.length === 0 ? (
          <div className="card" style={{ marginTop: 22 }}>
            <h3>A szóbeli kérdések az emelt szintű csomaghoz tartoznak</h3>
            <p className="muted" style={{ marginTop: 8 }}>Ha van emelt szintű hozzáférésed, és mégsem látsz témaköröket, a tartalom feltöltése még folyamatban lehet.</p>
            <Link className="btn btn-primary" href="/elofizetes" style={{ marginTop: 12 }}>Csomagok →</Link>
          </div>
        ) : (
          <>
            <p className="muted small" style={{ marginTop: 14 }}>{topics.length} témakör · {total} kérdés</p>
            <section className="grid grid-3" style={{ marginTop: 14 }}>
              {topics.map((topic, index) => (
                <Link className="card topic-card" href={`/szobeli/${topic.slug}`} key={topic.slug}>
                  <div className="row" style={{ alignItems: "flex-start" }}>
                    <h3>{topic.name}</h3>
                    <span className="pill">{String(index + 1).padStart(2, "0")}</span>
                  </div>
                  {topic.description && <p className="topic-desc">{topic.description}</p>}
                  <div className="task-meta" style={{ marginTop: "auto" }}>
                    <span>{topic.total} kérdés</span>
                    {KIND_ORDER.filter(kind => topic.kinds[kind]).map(kind => (
                      <span key={kind}>· {KIND_LABEL[kind].toLowerCase()}: {topic.kinds[kind]}</span>
                    ))}
                  </div>
                  <span className="small" style={{ color: "var(--brand)", fontWeight: 800 }}>Kvíz indítása →</span>
                </Link>
              ))}
            </section>
          </>
        )}
      </main>
      <SiteFooter />
    </div>
  );
}
