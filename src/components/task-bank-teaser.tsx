import Link from "next/link";

export type TaskOverview = {
  total: number;
  felveteli: number;
  kozep: number;
  emelt: number;
  topics: { name: string; count: number }[];
};

export function parseTaskOverview(raw: unknown): TaskOverview | null {
  if (typeof raw !== "object" || raw === null) return null;
  const r = raw as Record<string, unknown>;
  const num = (v: unknown) => (typeof v === "number" && Number.isFinite(v) ? v : null);
  const total = num(r.total), felveteli = num(r.felveteli), kozep = num(r.kozep), emelt = num(r.emelt);
  if (total === null || felveteli === null || kozep === null || emelt === null) return null;
  const topics = Array.isArray(r.topics)
    ? r.topics.flatMap(t => {
        if (typeof t !== "object" || t === null) return [];
        const o = t as Record<string, unknown>;
        return typeof o.name === "string" && num(o.count) !== null ? [{ name: o.name, count: o.count as number }] : [];
      })
    : [];
  return { total, felveteli, kozep, emelt, topics };
}

const hu = (n: number) => n.toLocaleString("hu-HU");

/** A feladatbank látogatói nézete: csak darabszámok, a feladatok nem nyithatók meg. */
export function TaskBankTeaser({ overview, loggedIn }: { overview: TaskOverview; loggedIn: boolean }) {
  const levels = [
    { key: "felveteli", label: "Központi felvételi", count: overview.felveteli },
    { key: "kozep", label: "Középszintű érettségi", count: overview.kozep },
    { key: "emelt", label: "Emelt szintű érettségi", count: overview.emelt }
  ];

  return (
    <>
      <section className="page-heading">
        <div className="eyebrow">Feladatbank</div>
        <h1>{hu(overview.total)} feladat vár a feladatbankban.</h1>
        <p className="lead">Szint szerint ennyi feladat érhető el jelenleg. Megnyitni őket belépés és előfizetés után tudod.</p>
      </section>

      <section aria-label="Feladatok száma szintenként" className="row" style={{ gap: 14, flexWrap: "wrap", alignItems: "stretch" }}>
        {levels.map(level => (
          <div className="card" key={level.key} style={{ flex: "1 1 220px", padding: 20 }}>
            <div className="row" style={{ justifyContent: "space-between", alignItems: "center" }}>
              <div className="eyebrow">{level.label}</div>
              <span className="pill" title="Előfizetéssel nyílik meg">Zárolva</span>
            </div>
            <div className="stat-value" style={{ marginTop: 10 }}>{hu(level.count)}</div>
            <div className="stat-note">feladat</div>
          </div>
        ))}
      </section>

      {overview.topics.length > 0 && (
        <section className="card" style={{ padding: 20, marginTop: 18 }} aria-label="Témakörök">
          <div className="eyebrow">Témakörök</div>
          <div className="row" style={{ gap: 8, flexWrap: "wrap", marginTop: 12 }}>
            {overview.topics.map(topic => (
              <span className="pill" key={topic.name}>{topic.name} · {hu(topic.count)}</span>
            ))}
          </div>
        </section>
      )}

      <section className="card" style={{ padding: 28, marginTop: 18, textAlign: "center" }}>
        <h2>Fizess elő még ma</h2>
        <p className="topic-desc" style={{ maxWidth: 620, margin: "10px auto 20px" }}>
          Az előfizetéssel a választott szint minden feladatát megnyithatod. Gyakorolhatsz témakör szerint vagy teljes vizsgaszimulációban, és beadás után rögtön látod, jó lett-e a megoldásod.
        </p>
        <div style={{ display: "flex", justifyContent: "center", gap: 10, flexWrap: "wrap" }}>
          <Link href="/elofizetes" className="btn btn-primary">Fizess elő még ma</Link>
          {!loggedIn && <Link href="/belepes" className="btn btn-outline">Már van fiókom, belépek</Link>}
        </div>
      </section>
    </>
  );
}
