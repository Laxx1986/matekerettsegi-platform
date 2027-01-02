import type Stripe from "stripe";
import type { createAdminClient } from "@/lib/supabase/admin";

type Db = ReturnType<typeof createAdminClient>;
type LocalStatus = "active" | "trialing" | "past_due" | "canceled" | "incomplete";

/** Az adatbázis-hibát kivételként továbbadja, hogy a Stripe újraküldje az eseményt. */
export function must<T extends { error: { message: string } | null }>(result: T): T {
  if (result.error) throw new Error(result.error.message);
  return result;
}

export function localStatus(status: Stripe.Subscription.Status): LocalStatus {
  switch (status) {
    case "active": case "trialing": case "past_due": case "canceled": return status as LocalStatus;
    default: return "incomplete";
  }
}

const idOf = (value: string | { id: string } | null | undefined) =>
  typeof value === "string" ? value : value?.id ?? null;

const iso = (seconds: number | null | undefined) => (seconds ? new Date(seconds * 1000).toISOString() : null);

/** Egy Stripe-előfizetés aktuális állapotát írja a felhasználó sorába. */
export async function syncSubscription(db: Db, subscription: Stripe.Subscription, extra: { userId?: string | null; sessionId?: string } = {}) {
  const customerId = idOf(subscription.customer);
  let userId = extra.userId ?? subscription.metadata?.userId ?? null;
  if (!userId && customerId) {
    const { data } = must(await db.from("subscriptions").select("user_id").eq("stripe_customer_id", customerId).maybeSingle());
    userId = data?.user_id ?? null;
  }
  if (!userId) return;

  const status = localStatus(subscription.status);
  const { data: current } = must(await db.from("subscriptions")
    .select("status,stripe_subscription_id,current_period_end,pending_price_id")
    .eq("user_id", userId)
    .maybeSingle());

  // Egy korábbi előfizetés késve érkező eseménye nem írhatja felül az újabb, élő hozzáférést.
  const grantsAccess = status === "active" || status === "trialing" || status === "past_due";
  const otherIsLive = !!current
    && current.stripe_subscription_id !== subscription.id
    && ["active", "trialing", "past_due"].includes(current.status)
    && !!current.current_period_end
    && new Date(current.current_period_end) > new Date();
  if (otherIsLive && !grantsAccess) return;

  const item = subscription.items.data[0];
  must(await db.from("subscriptions").upsert({
    user_id: userId,
    stripe_customer_id: customerId,
    stripe_subscription_id: subscription.id,
    ...(extra.sessionId ? { stripe_checkout_session_id: extra.sessionId } : {}),
    billing_price_id: subscription.metadata?.billingPriceId ?? null,
    plan_code: subscription.metadata?.billingPlanCode ?? null,
    status,
    current_period_start: iso(item?.current_period_start ?? subscription.start_date),
    current_period_end: iso(item?.current_period_end),
    cancel_at_period_end: subscription.cancel_at_period_end || !!subscription.cancel_at,
    // A kért váltás teljesült, vagy másik előfizetés lépett a helyére.
    ...(current?.pending_price_id && (current.pending_price_id === subscription.metadata?.billingPriceId || current.stripe_subscription_id !== subscription.id) ? { pending_price_id: null } : {}),
    updated_at: new Date().toISOString()
  }, { onConflict: "user_id" }));
}

/** Egyszeri, fix lejáratú vásárlás rögzítése. Csak ténylegesen kifizetett munkamenetre. */
export async function syncOneTimePurchase(db: Db, session: Stripe.Checkout.Session) {
  const userId = session.client_reference_id ?? session.metadata?.userId;
  if (!userId || session.payment_status !== "paid") return;
  const now = new Date().toISOString();
  must(await db.from("subscriptions").upsert({
    user_id: userId,
    stripe_customer_id: idOf(session.customer),
    stripe_subscription_id: null,
    stripe_checkout_session_id: session.id,
    billing_price_id: session.metadata?.billingPriceId ?? null,
    plan_code: session.metadata?.billingPlanCode ?? null,
    status: "active",
    current_period_start: now,
    current_period_end: session.metadata?.accessUntil ?? null,
    cancel_at_period_end: false,
    updated_at: now
  }, { onConflict: "user_id" }));
}

/** A számlához tartozó előfizetés azonosítója, ha van. */
export function invoiceSubscriptionId(invoice: Stripe.Invoice) {
  return idOf(invoice.parent?.subscription_details?.subscription);
}

/** Befizetés rögzítése a dashboardhoz. Hiba esetén a hozzáférés kiosztása nem akadhat el. */
export async function recordPayment(db: Db, payment: { ref: string; userId: string | null | undefined; amount: number | null; metadata: Stripe.Metadata | null | undefined; first: boolean }) {
  // A Stripe a forintot fillérben adja meg.
  const amount = Math.round((payment.amount ?? 0) / 100);
  if (!payment.userId || amount <= 0) return;
  const { error } = await db.from("billing_payments").upsert({
    user_id: payment.userId,
    plan_code: payment.metadata?.billingPlanCode ?? null,
    amount_huf: amount,
    stripe_ref: payment.ref,
    is_first: payment.first,
    utm_source: payment.metadata?.utmSource || null,
    utm_campaign: payment.metadata?.utmCampaign || null
  }, { onConflict: "stripe_ref", ignoreDuplicates: true });
  if (error) console.error("Befizetés rögzítése:", payment.ref, error.message);
}
