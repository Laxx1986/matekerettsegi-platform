import Link from "next/link";
import { notFound } from "next/navigation";
import { SiteHeader } from "@/components/site-header";
import { SiteFooter } from "@/components/site-footer";
import { demoTasks, topics } from "@/lib/demo-data";
import { levelLabel } from "@/lib/utils";

export function generateStaticParams() { return topics.map((topic)=>({slug:topic.slug})); }

export default async function TopicPage({ params }: { params: Promise<{ slug: string }> }) {
  const {slug}=await params;
  const topic=topics.find((item)=>item.slug===slug);
  if(!topic) notFound();
  const tasks=demoTasks.filter((task)=>task.topic===slug);
  return <div className="shell"><SiteHeader/><main className="container" style={{paddingTop:38}}>
    <Link href="/temakorok" className="small" style={{color:"var(--brand)",fontWeight:700}}>← Vissza a témakörökhöz</Link>
    <div className="hero" style={{paddingBottom:20}}><div className="topic-icon">{topic.icon}</div><h1 style={{fontSize:36}}>{topic.name}</h1><p className="lead">{topic.description}</p></div>
    <h2 style={{marginBottom:16}}>Kapcsolódó feladatok ({tasks.length})</h2>
    <div className="task-list">{tasks.map(task=><Link className="task-row" href={`/feladatok/${task.id}`} key={task.id}><div><div className="task-title">{task.title}</div><div className="task-meta"><span>{task.year}. {task.session}</span><span>·</span><span>{levelLabel(task.level)}</span></div></div><span className="pill">Gyakorlás →</span></Link>)}{tasks.length===0&&<div className="card muted">Ehhez a témakörhöz még nincs bemutatófeladat. Az éles rendszerben az adminisztrátor itt tud majd feladatokat publikálni.</div>}</div>
  </main><SiteFooter/></div>;
}
