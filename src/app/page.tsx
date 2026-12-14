import Link from "next/link";
import { SiteHeader } from "@/components/site-header";
import { SiteFooter } from "@/components/site-footer";
import { DailyPuzzle } from "@/components/daily-puzzle";
import { topics } from "@/lib/demo-data";

const audiences = [
  {
    icon: "⌁",
    title: "8. osztályos központi felvételi",
    description: "Gyakorolj célzottan a középiskolai felvételi matematikafeladataira, lépésről lépésre.",
  },
  {
    icon: "∑",
    title: "Középszintű érettségi",
    description: "Rendszerezd a tudásod, gyakorold a témaköröket, és készülj a teljes írásbelire.",
  },
  {
    icon: "ƒ",
    title: "Emelt szintű érettségi",
    description: "Mélyítsd el a tudásod összetettebb feladatokkal és vizsgaszimulációval.",
  }
];

export default function HomePage() {
  return (
    <div className="shell">
      <SiteHeader />
      <main className="container">
        <section className="hero-premium">
          <div className="hero-copy">
            <div className="eyebrow">EduUp · online tanulási platform</div>
            <h1>
              A biztos tudás <span className="hero-gradient-text">gyakorlással</span> épül.
            </h1>
            <p className="lead">
              Készülj fel a központi felvételire vagy a matematikaérettségire egy helyen.
              Válassz témakört, oldj meg feladatokat, vagy próbáld ki magad teljes vizsgaszimulációban.
            </p>
            <div className="hero-actions">
              <Link href="/elofizetes" className="btn btn-primary">Csomagok megtekintése <span>→</span></Link>
              <Link href="/feladatok/demo-001" className="btn btn-outline">Mintafeladat kipróbálása</Link>
            </div>
            <div className="task-meta" style={{ marginTop: 20, color: "#98a7c7" }}>
              <span>✓ Saját tempójú gyakorlás</span><span>·</span>
              <span>✓ Témakörök szerint rendezve</span><span>·</span>
              <span>✓ Vizsgaszimuláció</span>
            </div>
          </div>
          <div className="hero-art" aria-hidden="true">
            <div className="math-orbit">
              <div className="math-core">∑</div>
              <div className="math-chip math-chip-one"><span>ƒ(x)</span> Függvények</div>
              <div className="math-chip math-chip-two"><span>△</span> Geometria</div>
              <div className="math-chip math-chip-three"><span>π</span> Logika és számolás</div>
            </div>
          </div>
        </section>

        <section className="value-strip" aria-label="A platform előnyei">
          <div className="value-item">
            <div className="value-icon">⌘</div>
            <div><strong>Gyakorlás, ahogy neked jó</strong><span>Válassz egy témakört, és haladj a saját tempódban.</span></div>
          </div>
          <div className="value-item">
            <div className="value-icon">◷</div>
            <div><strong>Vizsgára hangolva</strong><span>Teljes feladatsorokkal tesztelheted az időbeosztásodat.</span></div>
          </div>
          <div className="value-item">
            <div className="value-icon">↗</div>
            <div><strong>Kövesd a fejlődésed</strong><span>Az eredményeid segítenek látni, miben érdemes tovább gyakorolnod.</span></div>
          </div>
        </section>

        <section>
          <div className="section-heading">
            <div className="section-kicker">Napi feladvány</div>
            <h2>Egy feladvány minden napra</h2>
            <p className="section-intro">Az előfizetett szintedhez igazított feladványt itt látod. A megoldás másnap kerül ki.</p>
          </div>
          <DailyPuzzle />
        </section>

        <section>
          <div className="section-heading">
            <div className="section-kicker">Válaszd ki a célodat</div>
            <h2>Három felkészülési út. Egy közös cél: a magabiztos tudás.</h2>
            <p className="section-intro">A hozzáférést annak megfelelően választhatod ki, hogy felvételire, közép- vagy emelt szintű érettségire készülsz.</p>
          </div>
          <div className="grid grid-3">
            {audiences.map((item, index) => (
              <article className={`card audience-card audience-card-${index + 1}`} key={item.title}>
                <div className="audience-icon">{item.icon}</div>
                <div className="eyebrow">0{index + 1} · Felkészülési csomag</div>
                <h3>{item.title}</h3>
                <p>{item.description}</p>
                <Link href="/elofizetes">Csomag és hozzáférés megtekintése <span>→</span></Link>
              </article>
            ))}
          </div>
        </section>

        <section>
          <div className="section-heading">
            <div className="section-kicker">Rendszerezett felkészülés</div>
            <h2>Vedd sorra a témaköröket</h2>
            <p className="section-intro">Ne csak feladatokat oldj meg: építs stabil alapokat, és gyakorolj célzottan ott, ahol szükséged van rá.</p>
          </div>
          <div className="grid grid-3">
            {topics.map((topic) => (
              <Link href={`/temakorok/${topic.slug}`} className="card topic-card" key={topic.slug}>
                <div className="topic-icon">{topic.icon}</div>
                <h3>{topic.name}</h3>
                <div className="topic-desc">{topic.description}</div>
                <div className="small" style={{ color: "var(--brand)", fontWeight: 800, marginTop: "auto" }}>Témakör megnyitása →</div>
              </Link>
            ))}
          </div>
          <div style={{ textAlign: "center", marginTop: 22 }}>
            <Link href="/temakorok" className="btn btn-outline">Összes témakör megtekintése</Link>
          </div>
        </section>

        <section>
          <div className="section-heading">
            <div className="section-kicker">Kezdd el a felkészülést</div>
            <h2>A saját hozzáférésedhez igazított feladatbank vár.</h2>
            <p className="section-intro">Regisztrálj, válaszd ki a felkészülési célodat, és gyakorolj témakörönként vagy teljes vizsgaszimulációban.</p>
          </div>
          <div className="demo-banner">
            <div>
              <strong style={{ color: "#e7ebff" }}>Válassz hozzáférést a három kategória közül</strong>
              <p>Központi felvételi, középszintű vagy emelt szintű matematikaérettségi – a tartalmak csak aktív előfizetéssel vagy admin által biztosított ingyenes hozzáféréssel nyithatók meg.</p>
            </div>
            <Link href="/elofizetes" className="btn btn-primary">Csomagok megtekintése →</Link>
          </div>
        </section>

      </main>
      <SiteFooter />
    </div>
  );
}
