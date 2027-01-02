"use client";

import { useEffect, useState } from "react";
import { createClient } from "@/lib/supabase/client";
import { lockedText, type LockedSet } from "@/lib/unlock";

const LEVEL: Record<LockedSet["level"], string> = { felveteli: "Központi felvételi", kozep: "Középszint", emelt: "Emelt szint" };

/** A még zárt feladatsorok. Vendégnek és teljes hozzáférésnél üres. */
export function useLockedSets() {
  const [sets, setSets] = useState<LockedSet[]>([]);
  useEffect(() => {
    let active = true;
    createClient().rpc("get_locked_content").then(({ data }) => {
      if (active && Array.isArray(data)) setSets(data as LockedSet[]);
    });
    return () => { active = false; };
  }, []);
  return sets;
}

/** Zárt sorok listája. Témakör megadásakor csak az adott témakör feladatai. */
export function LockedSets({ sets, topic, what = "sets" }: { sets: LockedSet[]; topic?: string; what?: "sets" | "tasks" }) {
  const rows = sets
    .map(set => ({ set, count: topic ? set.topics[topic] ?? 0 : set.tasks }))
    .filter(row => what === "sets" || row.count > 0);
  if (!rows.length) return null;
  return (
    <section aria-label="Még zárt tartalom">
      <div className="section-sub">
        <h2>Ami még vár rád</h2>
        <span className="muted small">{what === "sets" ? `${rows.length} feladatsor` : `${rows.reduce((sum, row) => sum + row.count, 0)} feladat`}</span>
      </div>
      <div className="task-list">
        {rows.map(({ set, count }) => (
          <div className="task-row" key={set.id} style={{ opacity: 0.72 }}>
            <div>
              <div className="task-title"><span aria-hidden="true">🔒 </span>{set.title}{what === "tasks" && ` · ${count} feladat`}</div>
              <div className="task-meta"><span>{LEVEL[set.level]}</span><span>·</span><span>{lockedText(set)}</span></div>
            </div>
          </div>
        ))}
      </div>
    </section>
  );
}

export function TopicLocked({ topic }: { topic: string }) {
  return <LockedSets sets={useLockedSets()} topic={topic} what="tasks" />;
}
