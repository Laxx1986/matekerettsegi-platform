import Link from "next/link";
import { SiteHeader } from "@/components/site-header";
import { SiteFooter } from "@/components/site-footer";
import { topics, demoTasks } from "@/lib/demo-data";

export default function TopicsPage() {
  return (
    <div className="shell">
      <SiteHeader />
      <main className="container" style={{ paddingBottom: 48 }}>
        <section className="page-heading">
          <div className="eyebrow">Rendszerezett tanulás</div>
          <h1>Építs biztos alapokat, témakörről témakörre.</h1>
          <p className="lead">Válassz ki egy területet, nézd át a kapcsolódó feladatokat, és haladj a saját tempódban.</p>
        </section>
        <section className="grid grid-3" style={{ marginTop: 12 }}>
          {topics.map((topic, index) => (
            <Link className="card topic-card" href={`/temakorok/${topic.slug}`} key={topic.slug}>
              <div className="row" style={{ alignItems: "flex-start" }}>
                <div className="topic-icon">{topic.icon}</div>
                <span className="pill">0{index + 1}</span>
              </div>
              <h3>{topic.name}</h3>
              <p className="topic-desc">{topic.description}</p>
              <div className="row" style={{ marginTop: "auto" }}>
                <span className="small muted">{demoTasks.filter(task => task.topic === topic.slug).length} mintafeladat</span>
                <span className="small" style={{ color: "var(--brand)", fontWeight: 800 }}>Megnyitás →</span>
              </div>
            </Link>
          ))}
        </section>
      </main>
      <SiteFooter />
    </div>
  );
}
