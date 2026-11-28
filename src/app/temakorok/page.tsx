import Link from "next/link";
import { SiteHeader } from "@/components/site-header";
import { SiteFooter } from "@/components/site-footer";
import { topics, demoTasks } from "@/lib/demo-data";

export default function TopicsPage() {
  return <div className="shell"><SiteHeader /><main className="container" style={{ paddingTop:38 }}>
    <div className="eyebrow">Rendszerezett tanulás</div><h1 style={{ fontSize:36 }}>Matematika témakörök</h1><p className="lead">Válassz egy témakört, és gyakorolj célzottan.</p>
    <section className="grid grid-3" style={{ marginTop:28 }}>{topics.map((topic)=><Link className="card topic-card" href={`/temakorok/${topic.slug}`} key={topic.slug}><div className="topic-icon">{topic.icon}</div><h3>{topic.name}</h3><p className="topic-desc">{topic.description}</p><span className="small muted">{demoTasks.filter(t=>t.topic===topic.slug).length} bemutatófeladat</span><span className="small" style={{ color:"var(--brand)", fontWeight:700 }}>Megnyitás →</span></Link>)}</section>
  </main><SiteFooter /></div>;
}
