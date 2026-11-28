import Link from "next/link";
import { SiteHeader } from "@/components/site-header";
import { SiteFooter } from "@/components/site-footer";

export default function ResultsPage() {
  return <div className="shell"><SiteHeader/><main className="container" style={{paddingTop:38,maxWidth:900}}>
    <div className="eyebrow">Tanulási statisztika</div><h1 style={{fontSize:36}}>Eredményeim</h1>
    <div className="callout">Ez az oldal jelenleg előnézeti állapotú. A bejelentkezés és az adatbázis bekötése után a saját próbálkozásaidból számolja majd az eredményeket.</div>
    <section className="grid grid-3" style={{marginTop:22}}>
      <div className="card"><div className="stat-label">Megoldott feladat</div><div className="stat-value">—</div><div className="stat-note">Bejelentkezés után mérjük</div></div>
      <div className="card"><div className="stat-label">Helyes válaszok aránya</div><div className="stat-value">—</div><div className="stat-note">Valós próbálkozásokból</div></div>
      <div className="card"><div className="stat-label">Összegyűjtött pont</div><div className="stat-value">—</div><div className="stat-note">Pontozott feladatokból</div></div>
    </section>
    <div className="card" style={{marginTop:20}}><h3>Első lépés</h3><p className="muted" style={{lineHeight:1.7}}>Válassz egy feladatot, és kezdd el a gyakorlást. A bemutató verzióban az eredmények még nem kerülnek tartósan mentésre.</p><Link href="/feladatok" className="btn btn-primary" style={{marginTop:10}}>Feladatbank megnyitása</Link></div>
  </main><SiteFooter/></div>;
}
