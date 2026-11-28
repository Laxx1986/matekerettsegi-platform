import Stripe from "stripe";
import { NextResponse } from "next/server";
import { requireRole } from "@/lib/server/auth";
import { createAdminClient } from "@/lib/supabase/admin";

export async function POST(request: Request) {
  const auth = await requireRole(["admin"]);
  if (auth.status !== 200) return NextResponse.json({ error: "Admin jogosultság szükséges." }, { status: auth.status });
  const secret = process.env.STRIPE_SECRET_KEY;
  if (!secret) return NextResponse.json({ error: "A Stripe titkos kulcs még nincs konfigurálva. Az API előkészített, a fizetés aktiválásához add meg a kulcsot." }, { status: 503 });
  const body = await request.json().catch(() => null) as { plan_id?: string; amount_huf?: number; interval?: "month"|"year"|"one_time" } | null;
  if (!body?.plan_id || !Number.isSafeInteger(body.amount_huf) || (body.amount_huf ?? -1) < 0 || !["month","year","one_time"].includes(body.interval ?? "")) {
    return NextResponse.json({ error: "Érvényes csomag, HUF ár és időszak szükséges." }, { status: 400 });
  }
  const db = createAdminClient();
  const { data: plan, error: planError } = await db.from("billing_plans").select("*").eq("id", body.plan_id).single();
  if (planError || !plan) return NextResponse.json({ error: "A csomag nem található." }, { status: 404 });
  const stripe = new Stripe(secret);
  let productId = plan.stripe_product_id as string | null;
  if (!productId) {
    const product = await stripe.products.create({ name: plan.name, description: plan.description ?? undefined, metadata: { billingPlanId: plan.id, code: plan.code } });
    productId = product.id;
    const { error } = await db.from("billing_plans").update({ stripe_product_id: productId, updated_at: new Date().toISOString() }).eq("id", plan.id);
    if (error) return NextResponse.json({ error: error.message }, { status: 500 });
  }
  const stripePrice = await stripe.prices.create({ product: productId, currency: "huf", unit_amount: body.amount_huf, ...(body.interval === "one_time" ? {} : { recurring: { interval: body.interval } }), metadata: { billingPlanId: plan.id, interval: body.interval ?? "month" } });
  const { data: allPrices } = await db.from("billing_prices").select("id,version,stripe_price_id,active").eq("plan_id", plan.id).eq("interval", body.interval);
  const oldPrices = (allPrices ?? []).filter(p => p.active);
  const nextVersion = Math.max(0, ...(allPrices ?? []).map((p) => Number(p.version))) + 1;
  const { data: saved, error: saveError } = await db.from("billing_prices").insert({ plan_id: plan.id, stripe_price_id: stripePrice.id, amount_huf: body.amount_huf, currency: "huf", interval: body.interval, active: true, version: nextVersion, created_by: auth.user!.id }).select().single();
  if (saveError) return NextResponse.json({ error: saveError.message }, { status: 500 });
  // Price amounts are immutable in Stripe; archive the previous version only after the new one is persisted.
  await Promise.all((oldPrices ?? []).filter(p => p.stripe_price_id).map(p => stripe.prices.update(p.stripe_price_id!, { active: false }).catch(() => null)));
  if (oldPrices?.length) await db.from("billing_prices").update({ active: false }).in("id", oldPrices.map(p => p.id));
  await db.from("billing_plans").update({ status: "active", updated_at: new Date().toISOString() }).eq("id", plan.id);
  await db.from("admin_audit_log").insert({ admin_id: auth.user!.id, action: "billing_price_created", entity_type: "billing_price", entity_id: saved.id, details: { plan_id: plan.id, amount_huf: body.amount_huf, interval: body.interval, stripe_price_id: stripePrice.id } });
  return NextResponse.json({ price: saved });
}
