import Stripe from "stripe";
import { NextResponse } from "next/server";
import { requireRole } from "@/lib/server/auth";
import { createAdminClient } from "@/lib/supabase/admin";
import { priceTitle } from "@/lib/price-label";
import { appOrigin } from "@/lib/server/app-origin";
import { chargedPrice, lineItem } from "@/lib/server/charged-price";

export async function POST(request: Request) {
  const auth = await requireRole(["user"]);
  if (auth.status !== 200) {
    return NextResponse.json({ error: "Aktív felhasználói fiók és bejelentkezés szükséges." }, { status: auth.status });
  }

  const user = auth.user!;
  const secret = process.env.STRIPE_SECRET_KEY;
  if (!secret) {
    return NextResponse.json({ error: "Stripe még nincs élesítve: hiányzik a titkos kulcs." }, { status: 503 });
  }

  const { price_id, expected_amount, utm_source, utm_campaign } = await request.json().catch(() => ({ price_id: null })) as { price_id?: string | null; expected_amount?: unknown; utm_source?: unknown; utm_campaign?: unknown };
  const utm = (value: unknown) => (typeof value === "string" ? value.slice(0, 80) : "");
  if (!price_id) return NextResponse.json({ error: "Árazási azonosító szükséges." }, { status: 400 });

  const db = createAdminClient();
  const { data: price } = await db.from("billing_prices")
    .select("id,stripe_price_id,plan_id,amount_huf,active,interval,access_until,name,duration_months,billing_plans!inner(status,code,name)")
    .eq("id", price_id)
    .eq("active", true)
    .single();

  const planJoin = price?.billing_plans as unknown as { status: string; code: string; name: string } | null;
  if (!price || (price.interval !== "one_time" && !price.stripe_price_id) || planJoin?.status !== "active") {
    return NextResponse.json({ error: "Ez az ár vagy csomag nem aktív." }, { status: 404 });
  }

  const now = new Date().toISOString();
  const [{ data: subscription }, { data: grants, error: grantsError }] = await Promise.all([
    db.from("subscriptions")
      .select("stripe_customer_id,status,stripe_subscription_id,current_period_end")
      .eq("user_id", user.id)
      .maybeSingle(),
    db.from("manual_access_grants")
      .select("id")
      .eq("user_id", user.id)
      .is("revoked_at", null)
      .or(`access_until.is.null,access_until.gt.${now}`)
  ]);

  if (grantsError) {
    return NextResponse.json({ error: "A meglévő hozzáférések ellenőrzése nem sikerült." }, { status: 500 });
  }

  const activeSubscription = subscription
    && ["active", "trialing", "past_due"].includes(subscription.status)
    && (!subscription.current_period_end || subscription.current_period_end > now);

  if (subscription?.status === "past_due" && subscription.stripe_subscription_id) {
    return NextResponse.json({ error: "A legutóbbi levonás nem sikerült. Új vásárlás helyett rendezd a fizetést a Csomagok oldalon." }, { status: 409 });
  }

  if (activeSubscription || (grants?.length ?? 0) > 0) {
    return NextResponse.json({
      error: "Már rendelkezel aktív hozzáféréssel. Másik kategóriára váltani nem lehet; új csomagot a jelenlegi hozzáférés lejárta után vásárolhatsz."
    }, { status: 409 });
  }

  let customerId = subscription?.stripe_customer_id as string | null;
  const stripe = new Stripe(secret);

  if (!customerId) {
    const customer = await stripe.customers.create({ email: user.email, metadata: { userId: user.id } });
    customerId = customer.id;
    await db.from("subscriptions").upsert({
      user_id: user.id,
      stripe_customer_id: customerId,
      status: "inactive",
      plan_code: null,
      updated_at: now
    }, { onConflict: "user_id" });
  }

  const charge = await chargedPrice(db, { id: price.id, stripe_price_id: price.stripe_price_id, amount_huf: price.amount_huf });
  if (typeof expected_amount === "number" && expected_amount !== charge.amount) {
    return NextResponse.json({ error: "Az ár közben megváltozott. Töltsd újra az oldalt." }, { status: 409 });
  }

  const origin = appOrigin(request);
  const mode = price.interval === "one_time" ? "payment" : "subscription";
  const metadata = {
    userId: user.id,
    billingPriceId: price.id,
    billingPlanId: price.plan_id,
    billingPlanCode: planJoin.code,
    ...(utm(utm_source) ? { utmSource: utm(utm_source), utmCampaign: utm(utm_campaign) } : {}),
    ...(price.access_until ? { accessUntil: price.access_until } : {}),
    ...(price.duration_months ? { accessMonths: String(price.duration_months) } : {})
  };

  const session = await stripe.checkout.sessions.create({
    mode,
    // Kuponkód a Stripe oldalán adható meg.
    allow_promotion_codes: true,
    customer: customerId,
    client_reference_id: user.id,
    line_items: [lineItem(mode, charge, `${planJoin!.name} · ${priceTitle(price)}`)],
    ...(mode === "subscription" ? { subscription_data: { metadata } } : {}),
    metadata,
    success_url: `${origin}/elofizetes?status=success`,
    cancel_url: `${origin}/elofizetes?status=cancelled`
  });

  await db.from("subscriptions").update({
    stripe_checkout_session_id: session.id,
    billing_price_id: price.id,
    updated_at: now
  }).eq("user_id", user.id);

  return NextResponse.json({ url: session.url });
}
