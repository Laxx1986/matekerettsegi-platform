import Stripe from "stripe";
import { NextResponse } from "next/server";
import { requireRole } from "@/lib/server/auth";
import { createAdminClient } from "@/lib/supabase/admin";
import { chargedPrice } from "@/lib/server/charged-price";
import { syncSubscription } from "@/lib/server/stripe-sync";
import { mailCancelConfirmed } from "@/lib/server/subscriber-mail";

const fail = (error: string, status: number) => NextResponse.json({ error }, { status });

/** A saját előfizetés: lemondás, visszavonás, időtartam-váltás, elmaradt díj rendezése. */
export async function POST(request: Request) {
  const auth = await requireRole(["user"]);
  if (auth.status !== 200) return fail("Aktív felhasználói bejelentkezés szükséges.", auth.status);
  const secret = process.env.STRIPE_SECRET_KEY;
  if (!secret) return fail("Stripe még nincs konfigurálva.", 503);
  const body = await request.json().catch(() => null) as { action?: string; price_id?: string } | null;
  const action = body?.action;
  if (!action || !["cancel", "resume", "switch", "pay"].includes(action)) return fail("Ismeretlen művelet.", 400);

  const db = createAdminClient();
  const userId = auth.user!.id;
  const { data: row, error } = await db.from("subscriptions")
    .select("stripe_subscription_id,plan_code,billing_price_id,pending_price_id").eq("user_id", userId).maybeSingle();
  if (error) return fail("Az előfizetés nem olvasható.", 500);
  if (!row?.stripe_subscription_id) return fail("Nincs megújuló előfizetésed.", 404);

  const stripe = new Stripe(secret);
  try {
    let subscription = await stripe.subscriptions.retrieve(row.stripe_subscription_id);
    if (subscription.status === "canceled") return fail("Ez az előfizetés már megszűnt.", 409);

    if (action === "pay") {
      const { data } = await stripe.invoices.list({ subscription: subscription.id, status: "open", limit: 1 });
      return data[0]?.hosted_invoice_url ? NextResponse.json({ url: data[0].hosted_invoice_url }) : fail("Nincs rendezetlen díjad.", 404);
    }

    // Az ütemezett váltás a lemondást és az új váltást is akadályozná, ezért előbb elengedjük.
    const releaseSchedule = async () => {
      const schedule = typeof subscription.schedule === "string" ? subscription.schedule : subscription.schedule?.id;
      if (schedule) await stripe.subscriptionSchedules.release(schedule);
      const cleared = await db.from("subscriptions").update({ pending_price_id: null }).eq("user_id", userId);
      if (cleared.error) throw new Error(cleared.error.message);
    };

    if (action === "cancel") {
      await releaseSchedule();
      subscription = await stripe.subscriptions.update(subscription.id, { cancel_at_period_end: true });
      await syncSubscription(db, subscription, { userId });
      const end = subscription.items.data[0]?.current_period_end;
      // A lemondás akkor is érvényes, ha a visszaigazolás most nem megy ki; a webhook újrapróbálja.
      if (end) await mailCancelConfirmed(db, userId, row.plan_code, `${subscription.id}:${subscription.canceled_at ?? end}`, new Date(end * 1000).toISOString())
        .catch(mailError => console.error("Lemondási levél:", mailError));
      return NextResponse.json({ ok: true });
    }

    if (action === "resume") {
      subscription = await stripe.subscriptions.update(subscription.id,
        subscription.cancel_at && !subscription.cancel_at_period_end ? { cancel_at: "" } : { cancel_at_period_end: false });
      await syncSubscription(db, subscription, { userId });
      return NextResponse.json({ ok: true });
    }

    if (subscription.status !== "active" || subscription.cancel_at_period_end || subscription.cancel_at) {
      return fail("Váltani élő, le nem mondott előfizetésnél lehet.", 409);
    }
    // Vissza a mostanira: a tervezett váltás törlése.
    if (body?.price_id === row.billing_price_id) {
      await releaseSchedule();
      return NextResponse.json({ ok: true });
    }
    const { data: price } = await db.from("billing_prices")
      .select("id,stripe_price_id,amount_huf,interval,billing_plans!inner(code,status)")
      .eq("id", body?.price_id ?? "").eq("active", true).maybeSingle();
    const plan = price?.billing_plans as unknown as { code: string; status: string } | undefined;
    if (!price?.stripe_price_id || price.interval === "one_time" || plan?.status !== "active" || plan.code !== row.plan_code) {
      return fail("Erre a csomagra nem lehet váltani.", 400);
    }
    const charge = await chargedPrice(db, price);
    await releaseSchedule();
    const schedule = await stripe.subscriptionSchedules.create({ from_subscription: subscription.id });
    const current = schedule.phases[0];
    const interval = price.interval === "year" ? { interval: "year" as const } : { interval: "month" as const, interval_count: price.interval === "three_month" ? 3 : 1 };
    // A kifizetett időszak végig marad a régi áron, az új ár a következő levonástól él.
    await stripe.subscriptionSchedules.update(schedule.id, {
      end_behavior: "release",
      proration_behavior: "none",
      phases: [
        { items: current.items.map(item => ({ price: typeof item.price === "string" ? item.price : item.price.id, quantity: item.quantity ?? 1 })), start_date: current.start_date, end_date: current.end_date },
        { items: [{ price: charge.stripePriceId!, quantity: 1 }], duration: interval, metadata: { ...subscription.metadata, billingPriceId: price.id } }
      ]
    });
    const saved = await db.from("subscriptions").update({ pending_price_id: price.id, updated_at: new Date().toISOString() }).eq("user_id", userId);
    if (saved.error) throw new Error(saved.error.message);
    return NextResponse.json({ ok: true });
  } catch (stripeError) {
    console.error("Előfizetés módosítása:", action, stripeError);
    return fail("A módosítás nem sikerült. Próbáld újra, vagy írj nekünk.", 502);
  }
}
