import Stripe from "stripe";
import { NextResponse } from "next/server";
import { requireRole } from "@/lib/server/auth";
import { createAdminClient } from "@/lib/supabase/admin";
import { budapestEndOfDay } from "@/lib/budapest-date";

// A Stripe legkisebb terhelhető összege forintban.
const MIN_AMOUNT_HUF = 175;

export async function POST(request: Request) {
  const auth = await requireRole(["admin"]);
  if (auth.status !== 200) return NextResponse.json({ error: "Admin jogosultság szükséges." }, { status: auth.status });
  const secret = process.env.STRIPE_SECRET_KEY;
  if (!secret) return NextResponse.json({ error: "A Stripe titkos kulcs még nincs konfigurálva." }, { status: 503 });
  const body = await request.json().catch(() => null) as { plan_id?: string; amount_huf?: number; interval?: "month"|"three_month"|"one_time"; access_until?: string | null; replace_price_id?: string | null } | null;
  const validInterval = !!body && ["month","three_month","one_time"].includes(body.interval ?? "");
  const fixedExpiry = body?.interval === "one_time" ? body.access_until : null;
  if (!body?.plan_id || !Number.isSafeInteger(body.amount_huf) || (body.amount_huf ?? -1) < MIN_AMOUNT_HUF || body.amount_huf! > 999_999 || !validInterval || (body.interval === "one_time" && !fixedExpiry)) {
    return NextResponse.json({ error: "Válassz csomagot, legalább 175 Ft-os árat és érvényes időszakot. Egyszeri fizetésnél a hozzáférés lejárati dátuma kötelező." }, { status: 400 });
  }
  let accessUntilIso: string | null = null;
  try {
    accessUntilIso = fixedExpiry ? budapestEndOfDay(fixedExpiry) : null;
  } catch (error) {
    return NextResponse.json({ error: error instanceof Error ? error.message : "Érvénytelen lejárati dátum." }, { status: 400 });
  }
  if (accessUntilIso && new Date(accessUntilIso) <= new Date()) return NextResponse.json({ error: "A fix hozzáférés lejárati dátuma csak jövőbeli dátum lehet." }, { status: 400 });
  const db = createAdminClient();
  const { data: plan, error: planError } = await db.from("billing_plans").select("*").eq("id", body.plan_id).single();
  if (planError || !plan || !["felveteli", "kozep", "emelt"].includes(plan.code) || plan.status === "archived") {
    return NextResponse.json({ error: "A kiválasztott hozzáférési kategória nem található vagy archivált." }, { status: 404 });
  }
  // Módosításkor a lecserélt ár akkor is lekerül, ha közben a fizetési időszak megváltozott.
  let replaced: { id: string; stripe_price_id: string | null } | null = null;
  if (body.replace_price_id) {
    const { data } = await db.from("billing_prices").select("id,stripe_price_id").eq("id", body.replace_price_id).eq("plan_id", plan.id).eq("active", true).maybeSingle();
    if (!data) return NextResponse.json({ error: "A módosítandó ár már nem aktív. Töltsd újra az oldalt." }, { status: 409 });
    replaced = data;
  }
  const stripe = new Stripe(secret);
  let productId = plan.stripe_product_id as string | null;
  if (!productId) {
    const product = await stripe.products.create({ name: plan.name, description: plan.description ?? undefined, metadata: { billingPlanId: plan.id, code: plan.code } });
    productId = product.id;
    const { error } = await db.from("billing_plans").update({ stripe_product_id: productId, updated_at: new Date().toISOString() }).eq("id", plan.id);
    if (error) return NextResponse.json({ error: error.message }, { status: 500 });
  }
  const recurring = body.interval === "month" ? { interval: "month" as const, interval_count: 1 } : body.interval === "three_month" ? { interval: "month" as const, interval_count: 3 } : null;
  const stripePrice = await stripe.prices.create({
    product: productId, currency: "huf",
    // A Stripe a forintot két tizedesjeggyel várja: 3990 Ft = 399000.
    unit_amount: body.amount_huf! * 100,
    ...(recurring ? { recurring } : {}),
    metadata: { billingPlanId: plan.id, interval: body.interval!, ...(accessUntilIso ? { accessUntil: accessUntilIso } : {}) }
  });
  const { data: allPrices } = await db.from("billing_prices").select("id,version,stripe_price_id,active").eq("plan_id", plan.id).eq("interval", body.interval);
  const oldPrices: { id: string; stripe_price_id: string | null }[] = (allPrices ?? []).filter(p => p.active);
  if (replaced && !oldPrices.some(p => p.id === replaced.id)) oldPrices.push(replaced);
  const nextVersion = Math.max(0, ...(allPrices ?? []).map(p => Number(p.version))) + 1;
  const { data: saved, error: saveError } = await db.from("billing_prices").insert({
    plan_id: plan.id, stripe_price_id: stripePrice.id, amount_huf: body.amount_huf, currency: "huf",
    interval: body.interval, interval_count: recurring?.interval_count ?? 1, access_until: accessUntilIso,
    active: true, version: nextVersion, created_by: auth.user!.id
  }).select().single();
  if (saveError) return NextResponse.json({ error: saveError.message }, { status: 500 });
  await Promise.all(oldPrices.filter(p => p.stripe_price_id).map(p => stripe.prices.update(p.stripe_price_id!, { active: false }).catch(() => null)));
  if (oldPrices.length) await db.from("billing_prices").update({ active: false }).in("id", oldPrices.map(p => p.id));
  await db.from("billing_plans").update({ status: "active", updated_at: new Date().toISOString() }).eq("id", plan.id);
  await db.from("admin_audit_log").insert({ admin_id: auth.user!.id, action: "billing_price_created", entity_type: "billing_price", entity_id: saved.id, details: { plan_id: plan.id, amount_huf: body.amount_huf, interval: body.interval, access_until: accessUntilIso, stripe_price_id: stripePrice.id } });
  return NextResponse.json({ price: saved });
}
