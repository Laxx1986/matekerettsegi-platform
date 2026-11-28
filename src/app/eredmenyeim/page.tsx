import Link from "next/link";
import { SiteHeader } from "@/components/site-header";
import { SiteFooter } from "@/components/site-footer";

const milestones = [
  { icon: "01", title: "Válassz egy témakört", description: "Kezdd azzal a területtel, ahol magabiztosabb szeretnél lenni." },
  { icon: "02", title: "Oldj meg feladatokat", description: "A gyakorlás során gyűlnek majd össze a saját eredményeid." },
  { icon: "03", title: "Kövesd a fejlődésed", description: "A mentett próbálkozásokból itt láthatod majd az előrehaladásodat." }
];

export default function ResultsPage() {
  return (
    <div className="shell">
      <SiteHeader />
      <main className="container" style={{ paddingBottom: 48 }}>
        <section className="page-heading">
          <div className="eyebrow">Saját tanulási út</div>
          <h1>Eredményeid és fejlődésed.</h1>
          <p className="lead">Egy helyen láthatod majd a megoldásaidat, az elért pontokat és azokat a témaköröket, amelyekre érdemes több időt szánnod.</p>
        </section>

        <section className="grid grid-3">
          <div className="card"><div className="stat-label">Megoldott feladat</div><div className="stat-value">—</div><div className="stat-note">A mentett próbálkozásokból</div></div>
          <div className="card"><div className="stat-label">Helyes válaszok aránya</div><div className="stat-value">—</div><div className="stat-note">Az automatikusan értékelt feladatoknál</div></div>
          <div className="card"><div className="stat-label">Összegyűjtött pont</div><div className="stat-value">—</div><div className="stat-note">A rögzített eredményeid alapján</div></div>
        </section>

        <section className="card panel-glow" style={{ marginTop: 20, padding: "clamp(22px,4vw,34px)" }}>
          <div className="row" style={{ alignItems: "flex-start", flexWrap: "wrap" }}>
            <div>
              <div className="eyebrow">A te fejlődési naplód</div>
              <h2 style={{ fontSize: 25, marginTop: 8 }}>Még nincs megjeleníthető eredmény.</h2>
              <p className="topic-desc" style={{ maxWidth: 650, marginTop: 10 }}>
                A bemutatófelületen az eredmények még nem kapcsolódnak teljes körűen a személyes tanulási naplóhoz. Amint a megoldások mentése aktív, itt jelennek meg a statisztikáid.
              </p>
            </div>
            <span className="pill">Kezdésre vár</span>
          </div>
          <div className="grid grid-3" style={{ marginTop: 24 }}>
            {milestones.map(item => (
              <div key={item.icon} className="value-item">
                <div className="value-icon" style={{ fontSize: 12, fontWeight: 850 }}>{item.icon}</div>
                <div><strong>{item.title}</strong><span>{item.description}</span></div>
              </div>
            ))}
          </div>
          <Link href="/feladatok" className="btn btn-primary" style={{ marginTop: 24 }}>Első gyakorlás indítása →</Link>
        </section>
      </main>
      <SiteFooter />
    </div>
  );
}
