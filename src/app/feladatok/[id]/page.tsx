import Link from "next/link";
import { SiteHeader } from "@/components/site-header";
import { SiteFooter } from "@/components/site-footer";
import { TaskPractice } from "@/components/task-practice";
import { DatabaseTaskPractice } from "@/components/database-task-practice";

export default async function TaskPage({ params }: { params: Promise<{ id: string }> }) {
  const { id } = await params;
  const isPublicDemo = id === "demo-001";

  return (
    <div className="shell">
      <SiteHeader />
      <main className="container" style={{ maxWidth: 900, paddingTop: 36, paddingBottom: 40 }}>
        <Link href="/feladatok" className="small" style={{ color: "var(--brand)", fontWeight: 800 }}>
          ← Vissza a feladatbankhoz
        </Link>
        <div style={{ marginTop: 20 }}>
          {isPublicDemo ? <TaskPractice taskId={id} /> : <DatabaseTaskPractice taskId={id} />}
        </div>
      </main>
      <SiteFooter />
    </div>
  );
}
