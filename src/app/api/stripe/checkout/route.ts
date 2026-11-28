import Stripe from "stripe";
import { NextResponse } from "next/server";
import { requireRole } from "@/lib/server/auth";
import { createAdminClient } from "@/lib/supabase/admin";

export async function POST(request: Request) {
  const auth = await requireRole(["student"]);
  if (auth.status !== 200) return NextResponse.json({ error: "Aktív tanulói fiók és bejelentkezés szükséges." }, { status: auth.status });
  const user = auth.user!;
  const secret = process.env.STRIPE_SECRET_KEY;
  if (!secret) return NextResponse.json({ error: "Stripe még nincs élesítve: hiányzik a titkos kulcs." }, { status: 503 });
  const { price_id } = await request.json().catch(() => ({ price_id: null })) as { price_id?: string | null };
  if (!price_id) return NextResponse.json({ error: "Árazási azonosító szükséges." }, { status: 400 });
  const db = createAdminClient();
  const { data: price } = await db.from("billing_prices").select("id,stripe_price_id,plan_id,active,interval,access_until,billing_plans!inner(status,code)").eq("id", price_id).eq("active", true).single();
  const planJoin = price?.billing_plans as unknown as { status: string; code: string } | null;
  if (!price || !price.stripe_price_id || planJoin?.status !== "active") return NextResponse.json({ error: "Ez az ár vagy csomag nem aktív." }, { status: 404 });
  const stripe = new Stripe(secret);
  const { data: sub } = await db.from("subscriptions").select("stripe_customer_id,status,stripe_subscription_id").eq("user_id", user.id).maybeSingle();
  if (sub && ["active","trialing","past_due"].includes(sub.status)) return NextResponse.json({ error: "Már van aktív vagy rendezés alatt álló hozzáférésed. Másik kategóriára váltani nem lehet. A jelenlegi hozzáférés lejárta után vásárolhatsz új csomagot." }, { status: 409 });
  let customerId = sub?.stripe_customer_id as string | null;
  if (!customerId) {
    const customer = await stripe.customers.create({ email: user.email, metadata: { userId: user.id } });
    customerId = customer.id;
    await db.from("subscriptions").upsert({ user_id: user.id, stripe_customer_id: customerId, status: "inactive", plan_code: null, updated_at: new Date().toISOString() }, { onConflict: "user_id" });
  }
  const origin = process.env.NEXT_PUBLIC_APP_URL ?? new URL(request.url).origin;
  const mode = price.interval === "one_time" ? "payment" : "subscription";
  const session = await stripe.checkout.sessions.create({ mode, customer: customerId, client_reference_id: user.id, line_items: [{ price: price.stripe_price_id, quantity: 1 }], ...(mode === "subscription" ? { subscription_data: { metadata: { userId: user.id, billingPriceId: price.id, billingPlanId: price.plan_id, billingPlanCode: planJoin.code, ...(price.access_until ? { accessUntil: price.access_until } : {}) } } } : {}), metadata: { userId: user.id, billingPriceId: price.id, billingPlanId: price.plan_id, billingPlanCode: planJoin.code }, success_url: `${origin}/elofizetes?status=success`, cancel_url: `${origin}/elofizetes?status=cancelled` });
  await db.from("subscriptions").update({ stripe_checkout_session_id: session.id, billing_price_id: price.id, updated_at: new Date().toISOString() }).eq("user_id", user.id);
  return NextResponse.json({ url: session.url });
}
