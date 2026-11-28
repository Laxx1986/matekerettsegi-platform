import Link from "next/link";
import { SiteHeader } from "@/components/site-header";
import { SiteFooter } from "@/components/site-footer";
import { demoTasks, topics } from "@/lib/demo-data";
import { levelLabel } from "@/lib/utils";

export default function HomePage() {
  const middle = demoTasks.filter((task) => task.level === "kozep").length;
  const advanced = demoTasks.filter((task) => task.level === "emelt").length;

  return <div className="shell">
    <SiteHeader />
    <main className="container">
      <section className="hero">
        <div className="eyebrow">Érettségi és középiskolai felvételi felkészülés</div>
        <h1>Értsd meg a matematikát.<br /><span style={{ color:"var(--brand)" }}>Készülj tudatosan az érettségire és a központi felvételire.</span></h1>
        <p className="lead">Gyakorolj témakörök szerint, korábbi érettségi feladatsorokból vagy a 8. osztályos középiskolai felvételi feladataival. Kapj visszajelzést, kövesd a fejlődésed, és készülj fel magabiztosan.</p>
        <div style={{ display:"flex", gap:10, flexWrap:"wrap", marginTop:22 }}>
          <Link href="/feladatok" className="btn btn-primary">Feladatok böngészése →</Link>
          <Link href="/vizsgak" className="btn btn-outline">Vizsgaszimuláció indítása →</Link>
          <Link href="/temakorok" className="btn btn-outline">Témakörök megtekintése</Link>
        </div>
        <div className="callout" style={{ marginTop:20, maxWidth:750 }}>
          <strong>Fejlesztői előnézet:</strong> az oldal jelenleg bemutatófeladatokkal működik. Ezek saját készítésű mintafeladatok, nem hivatalos érettségi feladatsorok.
        </div>
      </section>

      <section className="grid grid-4">
        <div className="card"><div className="stat-label">Bemutatófeladat</div><div className="stat-value">{demoTasks.length}</div><div className="stat-note">Később bővíthető feladatbank</div></div>
        <div className="card"><div className="stat-label">Középszint</div><div className="stat-value">{middle}</div><div className="stat-note">Minta feladat</div></div>
        <div className="card"><div className="stat-label">Emelt szint</div><div className="stat-value">{advanced}</div><div className="stat-note">Minta feladat</div></div>
        <div className="card"><div className="stat-label">Témakör</div><div className="stat-value">{topics.length}</div><div className="stat-note">Kezdő kategóriarendszer</div></div>
      </section>

      <div className="section-head"><div><div className="eyebrow">Fedezd fel</div><h2 style={{ marginTop:6 }}>Gyakorlás témakörök szerint</h2></div><Link href="/temakorok" className="small" style={{ color:"var(--brand)", fontWeight:700 }}>Összes témakör →</Link></div>
      <section className="grid grid-3">
        {topics.map((topic) => <Link href={`/temakorok/${topic.slug}`} className="card topic-card" key={topic.slug}>
          <div className="topic-icon">{topic.icon}</div><h3>{topic.name}</h3><div className="topic-desc">{topic.description}</div><div className="small" style={{ color:"var(--brand)", fontWeight:700, marginTop:"auto" }}>Feladatok megnyitása →</div>
        </Link>)}
      </section>

      <div className="section-head"><div><div className="eyebrow">Kezdd el most</div><h2 style={{ marginTop:6 }}>Legutóbb hozzáadott mintafeladatok</h2></div><Link href="/feladatok" className="small" style={{ color:"var(--brand)", fontWeight:700 }}>Teljes feladatbank →</Link></div>
      <section className="task-list">
        {demoTasks.slice(0,4).map((task) => <Link className="task-row" href={`/feladatok/${task.id}`} key={task.id}>
          <div><div className="task-title">{task.title}</div><div className="task-meta"><span>{task.year}. {task.session}</span><span>·</span><span>{levelLabel(task.level)}</span><span>·</span><span>{task.points} pont</span></div></div>
          <span className="pill">Megnyitás →</span>
        </Link>)}
      </section>
    </main>
    <SiteFooter />
  </div>;
}
