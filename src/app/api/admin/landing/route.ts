import { NextResponse } from "next/server";
import { requireRole } from "@/lib/server/auth";
import { createAdminClient } from "@/lib/supabase/admin";
import { cleanLandingOverrides, landingContent } from "@/lib/landing-content";
import { loadPublicPlans } from "@/lib/server/pricing";

const denied = (status: number) => NextResponse.json({ error: "Admin jogosultság szükséges." }, { status });

export async function GET() {
  const auth = await requireRole(["admin"]);
  if (auth.status !== 200) return denied(auth.status);
  try {
    const [{ data, error }, plans] = await Promise.all([
      createAdminClient().from("landing_content").select("content,updated_at").eq("page", "szuloknek").maybeSingle(),
      loadPublicPlans()
    ]);
    if (error) throw new Error(error.message);
    return NextResponse.json({ content: landingContent(data?.content), updatedAt: data?.updated_at ?? null, plans });
  } catch (error) {
    console.error("Landing szerkesztő:", error);
    return NextResponse.json({ error: "A szerkesztő adatai nem tölthetők be." }, { status: 500 });
  }
}

export async function PUT(request: Request) {
  const auth = await requireRole(["admin"]);
  if (auth.status !== 200) return denied(auth.status);
  const body = await request.json().catch(() => null) as { content?: unknown } | null;
  if (!body?.content || typeof body.content !== "object") return NextResponse.json({ error: "Nincs menthető tartalom." }, { status: 400 });
  const content = cleanLandingOverrides(body.content);
  const db = createAdminClient();
  const { error } = await db.from("landing_content")
    .upsert({ page: "szuloknek", content, updated_at: new Date().toISOString(), updated_by: auth.user!.id });
  if (error) return NextResponse.json({ error: error.message }, { status: 500 });
  await db.from("admin_audit_log").insert({ admin_id: auth.user!.id, action: "landing_content_saved", entity_type: "landing_content", details: { page: "szuloknek", fields: Object.keys(content) } });
  return NextResponse.json({ content: landingContent(content) });
}
