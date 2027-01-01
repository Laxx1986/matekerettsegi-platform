import Stripe from "stripe";
import { NextResponse } from "next/server";
import { accessEndAfter } from "@/lib/budapest-date";
import { createAdminClient } from "@/lib/supabase/admin";
import { appOrigin } from "@/lib/server/app-origin";
import { mailCancelConfirmed, mailPaymentFailed } from "@/lib/server/subscriber-mail";
import { ensureGuestAccount, sendAccessMail, sendPurchaseMail } from "@/lib/server/guest-purchase";
import { isFirstPurchase } from "@/lib/server/withdrawal";
import { invoiceSubscriptionId, must, recordPayment, syncOneTimePurchase, syncSubscription } from "@/lib/server/stripe-sync";

/** Időtartamos csomagnál a lejárat a vásárlás napjától számít. */
function withAccessEnd(session: Stripe.Checkout.Session): Stripe.Checkout.Session {
  const months = Number(session.metadata?.accessMonths);
  if (!months) return session;
  return { ...session, metadata: { ...session.metadata, accessUntil: accessEndAfter(new Date(session.created * 1000), months) } };
}

async function confirmCancellation(db: ReturnType<typeof createAdminClient>, subscription: Stripe.Subscription) {
  const userId = subscription.metadata?.userId;
  const end = subscription.cancel_at ?? subscription.items.data[0]?.current_period_end;
  if (!userId || !end || subscription.status !== "active" || !(subscription.cancel_at_period_end || subscription.cancel_at)) return;
  await mailCancelConfirmed(db, userId, subscription.metadata.billingPlanCode ?? null, `${subscription.id}:${subscription.canceled_at ?? end}`, new Date(end * 1000).toISOString());
}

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
  try {
    const { data: existing } = must(await db.from("stripe_webhook_events").select("id,processed_at").eq("id", event.id).maybeSingle());
    if (existing?.processed_at) return NextResponse.json({ received: true, duplicate: true });
    if (!existing) {
      const { error } = await db.from("stripe_webhook_events").insert({ id: event.id, event_type: event.type });
      if (error && !/duplicate/i.test(error.message)) throw new Error(error.message);
    }

    switch (event.type) {
      case "checkout.session.completed":
      case "checkout.session.async_payment_succeeded": {
        const session = withAccessEnd(event.data.object as Stripe.Checkout.Session);
        const subscriptionId = typeof session.subscription === "string" ? session.subscription : session.subscription?.id;
        if (session.metadata?.guest === "1") {
          if (session.payment_status !== "paid") break;
          const account = await ensureGuestAccount(db, session.metadata);
          if (session.mode === "payment") {
            await syncOneTimePurchase(db, { ...session, client_reference_id: account.userId });
            await recordPayment(db, { ref: session.id, userId: account.userId, amount: session.amount_total, metadata: session.metadata, first: true });
          } else if (subscriptionId) {
            // A későbbi megújulások eseményei így már a fiókhoz köthetők.
            const subscription = await stripe.subscriptions.update(subscriptionId, { metadata: { ...session.metadata, userId: account.userId } });
            await syncSubscription(db, subscription, { userId: account.userId, sessionId: session.id });
            const invoiceId = typeof session.invoice === "string" ? session.invoice : session.invoice?.id;
            if (invoiceId) await recordPayment(db, { ref: invoiceId, userId: account.userId, amount: session.amount_total, metadata: session.metadata, first: true });
          }
          await sendAccessMail(db, account, appOrigin(request), await isFirstPurchase(db, account.userId, session.metadata.billingPlanCode));
        } else if (session.mode === "payment") {
          await syncOneTimePurchase(db, session);
          if (session.payment_status === "paid") await recordPayment(db, { ref: session.id, userId: session.client_reference_id ?? session.metadata?.userId, amount: session.amount_total, metadata: session.metadata, first: true });
        } else if (subscriptionId) {
          await syncSubscription(db, await stripe.subscriptions.retrieve(subscriptionId), {
            userId: session.client_reference_id ?? session.metadata?.userId,
            sessionId: session.id
          });
        }
        const buyerId = session.client_reference_id ?? session.metadata?.userId;
        if (session.metadata?.guest !== "1" && session.payment_status === "paid" && buyerId) {
          await sendPurchaseMail(db, buyerId, appOrigin(request), await isFirstPurchase(db, buyerId, session.metadata?.billingPlanCode), session.amount_total);
        }
        break;
      }
      case "customer.subscription.updated":
      case "customer.subscription.deleted": {
        // Az események sorrendje nem garantált, ezért mindig a Stripe aktuális állapotát írjuk be.
        const { id } = event.data.object as Stripe.Subscription;
        const subscription = await stripe.subscriptions.retrieve(id);
        await syncSubscription(db, subscription);
        await confirmCancellation(db, subscription);
        break;
      }
      case "invoice.payment_failed":
      case "invoice.payment_succeeded": {
        const invoice = event.data.object as Stripe.Invoice;
        const id = invoiceSubscriptionId(invoice);
        if (!id) break;
        const subscription = await stripe.subscriptions.retrieve(id);
        await syncSubscription(db, subscription);
        // Csak a megújítás sikertelen levonásáról írunk; az első fizetés hibáját a Stripe oldala jelzi.
        if (event.type === "invoice.payment_failed" && invoice.id && invoice.billing_reason !== "subscription_create" && subscription.metadata?.userId) {
          await mailPaymentFailed(db, subscription.metadata.userId, subscription.metadata.billingPlanCode ?? null, { id: invoice.id, url: invoice.hosted_invoice_url ?? null });
        }
        if (event.type === "invoice.payment_succeeded" && invoice.id) {
          await recordPayment(db, { ref: invoice.id, userId: subscription.metadata?.userId, amount: invoice.amount_paid, metadata: subscription.metadata, first: invoice.billing_reason === "subscription_create" });
        }
        break;
      }
    }

    must(await db.from("stripe_webhook_events").update({ processed_at: new Date().toISOString(), processing_error: null }).eq("id", event.id));
  } catch (error) {
    const message = error instanceof Error ? error.message : "Webhook handler error";
    console.error("Stripe webhook feldolgozási hiba:", event.id, event.type, message);
    await db.from("stripe_webhook_events").update({ processing_error: message }).eq("id", event.id);
    return NextResponse.json({ error: "Webhook processing failed." }, { status: 500 });
  }
  return NextResponse.json({ received: true });
}
