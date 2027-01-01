import Stripe from "stripe";
import { NextResponse } from "next/server";
import { createAdminClient } from "@/lib/supabase/admin";
import { priceTitle } from "@/lib/price-label";
import { appOrigin } from "@/lib/server/app-origin";
import { mailConfigured } from "@/lib/server/mail";
import { chargedPrice, lineItem } from "@/lib/server/charged-price";

const NEWSLETTER_TEXT = "Kérek hírlevelet e-mailben a platform újdonságairól és gyakorlási tippekről. Bármikor leiratkozhatok a levelek alján lévő linkkel.";
const fail = (error: string, status: number) => NextResponse.json({ error }, { status });

export async function POST(request: Request) {
  const secret = process.env.STRIPE_SECRET_KEY;
  // Webhook és levélküldés nélkül a vevő fizetne, de nem kapna hozzáférést.
  if (!secret || !process.env.STRIPE_WEBHOOK_SECRET || !mailConfigured()) {
    return fail("A megrendelés most nem indítható. Írj nekünk, és segítünk.", 503);
  }
  const body = await request.json().catch(() => null) as Record<string, unknown> | null;
  const text = (key: string, max: number) => (typeof body?.[key] === "string" ? (body[key] as string).trim().slice(0, max) : "");
  const name = text("name", 100);
  const email = text("email", 200).toLowerCase();
  const priceId = text("price_id", 60);
  if (!name || !/^[^\s@]+@[^\s@]+\.[^\s@]{2,}$/.test(email)) return fail("Add meg a nevedet és egy érvényes e-mail címet.", 400);
  if (body?.accept_terms !== true || body?.start_now !== true) return fail("A megrendeléshez a két kötelező jelölőnégyzetet be kell pipálni.", 400);

  const db = createAdminClient();
  const { data: price } = await db.from("billing_prices")
    .select("id,stripe_price_id,plan_id,amount_huf,interval,access_until,name,duration_months,billing_plans!inner(status,code,name)")
    .eq("id", priceId).eq("active", true).maybeSingle();
  const plan = price?.billing_plans as unknown as { status: string; code: string; name: string } | undefined;
  if (!price || (price.interval !== "one_time" && !price.stripe_price_id) || plan?.status !== "active" || (price.access_until && new Date(price.access_until) <= new Date())) {
    return fail("Ez a csomag most nem rendelhető meg. Töltsd újra az oldalt.", 404);
  }

  const charge = await chargedPrice(db, price);
  if (typeof body.expected_amount === "number" && body.expected_amount !== charge.amount) {
    return fail("Az ár közben megváltozott. Töltsd újra az oldalt.", 409);
  }

  const { data: profile, error: profileError } = await db.from("profiles").select("id,role,is_active").eq("email", email).maybeSingle();
  if (profileError) return fail("A megrendelés most nem indítható. Próbáld újra később.", 500);
  if (profile) {
    const now = new Date().toISOString();
    const [{ data: sub }, { data: grants }] = await Promise.all([
      db.from("subscriptions").select("status,current_period_end").eq("user_id", profile.id).maybeSingle(),
      db.from("manual_access_grants").select("id").eq("user_id", profile.id).is("revoked_at", null).or(`access_until.is.null,access_until.gt.${now}`)
    ]);
    const live = sub && ["active", "trialing", "past_due"].includes(sub.status) && (!sub.current_period_end || sub.current_period_end > now);
    if (profile.role !== "user" || !profile.is_active || live || grants?.length) {
      return fail("Ezzel az e-mail címmel most nem indítható új megrendelés. Ha már van hozzáférésed, lépj be, vagy írj nekünk.", 409);
    }
  }

  const utm = (key: string) => text(key, 80);
  const metadata: Record<string, string> = {
    guest: "1",
    guestEmail: email,
    guestName: name,
    termsAcceptedAt: new Date().toISOString(),
    billingPriceId: price.id,
    billingPlanId: price.plan_id,
    billingPlanCode: plan.code,
    ...(price.access_until ? { accessUntil: price.access_until } : {}),
    ...(price.duration_months ? { accessMonths: String(price.duration_months) } : {}),
    ...(body.newsletter === true ? { newsletterText: NEWSLETTER_TEXT } : {}),
    ...(utm("utm_source") ? { utmSource: utm("utm_source"), utmCampaign: utm("utm_campaign") } : {})
  };
  const mode = price.interval === "one_time" ? "payment" : "subscription";
  const origin = appOrigin(request);
  try {
    const session = await new Stripe(secret).checkout.sessions.create({
      mode,
      locale: "hu",
      allow_promotion_codes: true,
      customer_email: email,
      billing_address_collection: "required",
      ...(mode === "payment" ? { customer_creation: "always" as const } : { subscription_data: { metadata } }),
      line_items: [lineItem(mode, charge, `${plan.name} · ${priceTitle(price)}`)],
      metadata,
      success_url: `${origin}/szuloknek/koszonjuk`,
      cancel_url: `${origin}/szuloknek/rendeles?csomag=${plan.code}`
    });
    return NextResponse.json({ url: session.url });
  } catch (error) {
    console.error("Szülői fizetés indítása:", error);
    return fail("A fizetés indítása nem sikerült. Próbáld újra.", 502);
  }
}
