import Stripe from "stripe";
import { NextResponse } from "next/server";
import { requireRole } from "@/lib/server/auth";
import { createAdminClient } from "@/lib/supabase/admin";

export async function PATCH(request: Request, context: { params: Promise<{ id: string }> }) {
  const auth = await requireRole(["admin"]);
  if (auth.status !== 200) return NextResponse.json({ error: "Admin jogosultság szükséges." }, { status: auth.status });
  const { id } = await context.params;
  const body = await request.json().catch(() => null) as { name?: unknown; description?: unknown } | null;
  const name = typeof body?.name === "string" ? body.name.trim() : "";
  const description = typeof body?.description === "string" ? body.description.trim() : "";
  if (!name || name.length > 80 || description.length > 500) {
    return NextResponse.json({ error: "A név kötelező (legfeljebb 80 karakter), a leírás legfeljebb 500 karakter." }, { status: 400 });
  }

  const db = createAdminClient();
  const { data: plan, error } = await db.from("billing_plans")
    .select("id,code,name,description,status,stripe_product_id")
    .eq("id", id)
    .maybeSingle();
  if (error) return NextResponse.json({ error: error.message }, { status: 500 });
  if (!plan || !["felveteli", "kozep", "emelt"].includes(plan.code) || plan.status === "archived") {
    return NextResponse.json({ error: "A csomag nem található." }, { status: 404 });
  }

  const { error: updateError } = await db.from("billing_plans")
    .update({ name, description: description || null, updated_at: new Date().toISOString() })
    .eq("id", plan.id);
  if (updateError) return NextResponse.json({ error: updateError.message }, { status: 500 });

  // A Stripe fizetési oldalon a termék neve látszik; ha ez nem sikerül, az appban a módosítás megmarad.
  if (plan.stripe_product_id && process.env.STRIPE_SECRET_KEY) {
    await new Stripe(process.env.STRIPE_SECRET_KEY).products
      .update(plan.stripe_product_id, { name, description: description || "" })
      .catch(stripeError => console.error("Stripe termék frissítése:", stripeError));
  }

  await db.from("admin_audit_log").insert({ admin_id: auth.user!.id, action: "billing_plan_updated", entity_type: "billing_plan", entity_id: plan.id, details: { before: { name: plan.name, description: plan.description }, after: { name, description } } });
  return NextResponse.json({ ok: true });
}
