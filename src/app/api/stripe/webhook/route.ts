import Stripe from "stripe";
import { NextResponse } from "next/server";
import { createAdminClient } from "@/lib/supabase/admin";

export async function POST(request: Request) {
  const secret = process.env.STRIPE_SECRET_KEY;
  const webhookSecret = process.env.STRIPE_WEBHOOK_SECRET;
  if (!secret || !webhookSecret) return NextResponse.json({ error: "Stripe webhook secrets are not configured." }, { status: 503 });
  const signature = request.headers.get("stripe-signature");
  if (!signature) return NextResponse.json({ error: "Missing Stripe signature." }, { status: 400 });
  const rawBody = await request.text();
  const stripe = new Stripe(secret);
  let event: Stripe.Event;
  try { event = stripe.webhooks.constructEvent(rawBody, signature, webhookSecret); }
  catch { return NextResponse.json({ error: "Invalid webhook signature." }, { status: 400 }); }
  const db = createAdminClient();
  const { data: existing } = await db.from("stripe_webhook_events").select("id,processed_at").eq("id", event.id).maybeSingle();
  if (existing?.processed_at) return NextResponse.json({ received: true, duplicate: true });
  if (!existing) {
    const { error } = await db.from("stripe_webhook_events").insert({ id: event.id, event_type: event.type });
    if (error && !/duplicate/i.test(error.message)) return NextResponse.json({ error: error.message }, { status: 500 });
  }
  try {
    if (event.type === "checkout.session.completed") {
      const session = event.data.object as Stripe.Checkout.Session;
      const userId = session.client_reference_id ?? session.metadata?.userId;
      const stripeSubscriptionId = typeof session.subscription === "string" ? session.subscription : session.subscription?.id;
      const priceId = session.metadata?.billingPriceId;
      const customerId = typeof session.customer === "string" ? session.customer : session.customer?.id;
      if (userId && session.mode === "payment" && session.payment_status === "paid") {
        await db.from("subscriptions").upsert({ user_id: userId, stripe_customer_id: customerId, stripe_subscription_id: null, stripe_checkout_session_id: session.id, billing_price_id: priceId ?? null, plan_code: session.metadata?.billingPlanCode ?? null, status: "active", current_period_start: new Date().toISOString(), current_period_end: session.metadata?.accessUntil ?? null, cancel_at_period_end: false, updated_at: new Date().toISOString() }, { onConflict: "user_id" });
      } else if (userId && stripeSubscriptionId) {
        const subscription = await stripe.subscriptions.retrieve(stripeSubscriptionId);
        const firstItem = subscription.items.data[0];
        const periodStart = firstItem?.current_period_start ?? subscription.start_date;
        const periodEnd = firstItem?.current_period_end ?? null;
        await db.from("subscriptions").upsert({ user_id: userId, stripe_customer_id: customerId, stripe_subscription_id: stripeSubscriptionId, stripe_checkout_session_id: session.id, billing_price_id: priceId ?? null, plan_code: session.metadata?.billingPlanCode ?? null, status: subscription.status === "active" ? "active" : subscription.status === "trialing" ? "trialing" : "incomplete", current_period_start: new Date(periodStart * 1000).toISOString(), current_period_end: periodEnd ? new Date(periodEnd * 1000).toISOString() : null, cancel_at_period_end: subscription.cancel_at_period_end, updated_at: new Date().toISOString() }, { onConflict: "user_id" });
      }
    } else if (event.type === "customer.subscription.updated" || event.type === "customer.subscription.deleted") {
      const subscription = event.data.object as Stripe.Subscription;
      const userId = subscription.metadata.userId;
      const firstItem = subscription.items.data[0];
      const periodStart = firstItem?.current_period_start ?? subscription.start_date;
      const periodEnd = firstItem?.current_period_end ?? null;
      if (userId) await db.from("subscriptions").upsert({ user_id: userId, stripe_customer_id: typeof subscription.customer === "string" ? subscription.customer : subscription.customer.id, stripe_subscription_id: subscription.id, billing_price_id: subscription.metadata.billingPriceId ?? null, plan_code: subscription.metadata.billingPlanCode ?? null, status: event.type.endsWith("deleted") ? "canceled" : subscription.status === "active" ? "active" : subscription.status === "trialing" ? "trialing" : subscription.status === "past_due" ? "past_due" : "incomplete", current_period_start: new Date(periodStart * 1000).toISOString(), current_period_end: periodEnd ? new Date(periodEnd * 1000).toISOString() : null, cancel_at_period_end: subscription.cancel_at_period_end, updated_at: new Date().toISOString() }, { onConflict: "user_id" });
    } else if (event.type === "invoice.payment_failed" || event.type === "invoice.payment_succeeded") {
      const invoice = event.data.object as Stripe.Invoice;
      const customer = typeof invoice.customer === "string" ? invoice.customer : invoice.customer?.id;
      if (customer) await db.from("subscriptions").update({ status: event.type === "invoice.payment_failed" ? "past_due" : "active", updated_at: new Date().toISOString() }).eq("stripe_customer_id", customer);
    }
    await db.from("stripe_webhook_events").update({ processed_at: new Date().toISOString(), processing_error: null }).eq("id", event.id);
  } catch (error) {
    const message = error instanceof Error ? error.message : "Webhook handler error";
    await db.from("stripe_webhook_events").update({ processing_error: message }).eq("id", event.id);
    return NextResponse.json({ error: "Webhook processing failed." }, { status: 500 });
  }
  return NextResponse.json({ received: true });
}
