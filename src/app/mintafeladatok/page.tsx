import type { Metadata } from "next";
import { SiteHeader } from "@/components/site-header";
import { SiteFooter } from "@/components/site-footer";
import { createAdminClient } from "@/lib/supabase/admin";
import { SampleTasks, type SampleCategory } from "./sample-tasks";

export const metadata: Metadata = {
  title: "Ingyenes mintafeladatok | EduUp",
  description: "Próbáld ki belépés nélkül: minta a központi felvételihez, a közép- és az emelt szintű matekérettségihez."
};
export const dynamic = "force-dynamic";

const CATEGORIES = [
  { id: "felveteli", label: "Központi felvételi" },
  { id: "kozep", label: "Középszint" },
  { id: "emelt", label: "Emelt szint" }
];

async function loadSamples(): Promise<SampleCategory[]> {
  try {
    const db = createAdminClient();
    const { data: papers, error } = await db.from("exam_papers").select("id,exam_type,level").eq("is_free_sample", true).eq("status", "published");
    if (error) throw error;
    const { data: tasks, error: taskError } = await db.from("tasks")
      .select("id,paper_id,task_number,statement_md,statement_json,max_points")
      .in("paper_id", (papers ?? []).map(p => p.id)).eq("status", "published");
    if (taskError) throw taskError;
    return CATEGORIES.map(category => {
      const ids = (papers ?? []).filter(p => (p.exam_type === "kozepiskolai_felveteli" ? "felveteli" : p.level) === category.id).map(p => p.id);
      return {
        ...category,
        tasks: (tasks ?? [])
          .filter(t => ids.includes(t.paper_id))
          .sort((a, b) => a.task_number.localeCompare(b.task_number, "hu", { numeric: true }))
          .map(t => {
            const json = (t.statement_json ?? {}) as { group_title?: string; group_intro?: string };
            return { id: t.id, number: t.task_number, title: json.group_title ?? "", intro: json.group_intro ?? "", statement: t.statement_md, max: Number(t.max_points) };
          })
      };
    }).filter(category => category.tasks.length > 0);
  } catch (error) {
    console.error("Mintafeladatok betöltése:", error);
    return [];
  }
}

export default async function SamplesPage() {
  const categories = await loadSamples();
  return (
    <div className="shell">
      <SiteHeader />
      <main className="container" style={{ maxWidth: 760, paddingTop: 32, paddingBottom: 48 }}>
        <h1 style={{ fontSize: 34 }}>Ingyenes mintafeladatok</h1>
        <p className="lead">Belépés nélkül kipróbálhatod. Válaszd ki a szintet, írd be a választ, és rögtön látod, jó lett-e.</p>
        {categories.length
          ? <SampleTasks categories={categories} />
          : <div className="callout">A mintafeladatok most nem tölthetők be. Próbáld újra később.</div>}
      </main>
      <SiteFooter />
    </div>
  );
}
