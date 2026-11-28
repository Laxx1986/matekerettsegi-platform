import Link from "next/link";
import { notFound } from "next/navigation";
import { SiteHeader } from "@/components/site-header";
import { SiteFooter } from "@/components/site-footer";
import { TaskPractice } from "@/components/task-practice";
import { demoTasks } from "@/lib/demo-data";

export function generateStaticParams() {
  return demoTasks.map((task) => ({ id: task.id }));
}

export default async function TaskPage({ params }: { params: Promise<{ id: string }> }) {
  const { id } = await params;
  if (!demoTasks.some((task) => task.id === id)) notFound();
  return <div className="shell"><SiteHeader /><main className="container" style={{ maxWidth:850, paddingTop:36 }}>
    <Link href="/feladatok" className="small" style={{ color:"var(--brand)", fontWeight:700 }}>← Vissza a feladatbankhoz</Link>
    <div style={{ marginTop:20 }}><TaskPractice taskId={id} /></div>
  </main><SiteFooter /></div>;
}
