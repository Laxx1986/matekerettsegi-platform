import { randomBytes } from "node:crypto";
import Stripe from "stripe";
import { createAdminClient } from "@/lib/supabase/admin";
import { sendMail, mailConfigured } from "@/lib/server/mail";
import { siteOrigin } from "@/lib/server/lead-sequence";
import { inSendingHours } from "@/lib/lead-mail";
import { dueExpiryKind, fillSubscriberText, type SubscriberKind, type SubscriberTemplate, type SubscriberValues } from "@/lib/subscriber-mail";

type Db = ReturnType<typeof createAdminClient>;
const DAY = 86_400_000;
export const GRACE_DAYS = 3;
const COUPON_VALID_DAYS = 30;

const longDate = (value: number | string) => new Intl.DateTimeFormat("hu-HU", { timeZone: "Europe/Budapest", dateStyle: "long" }).format(new Date(value));
const forint = (value: number) => `${value.toLocaleString("hu-HU")} Ft`;

async function template(db: Db, kind: SubscriberKind) {
  const { data, error } = await db.from("subscriber_emails").select("*").eq("kind", kind).maybeSingle();
  if (error) throw new Error(error.message);
  return data as SubscriberTemplate | null;
}

async function planName(db: Db, code: string | null) {
  if (!code) return "EduUp";
  const { data } = await db.from("billing_plans").select("name").eq("code", code).maybeSingle();
  return data?.name ?? "EduUp";
}

type Coupon = { code: string; huf: number; expiresAt: string };

/** Egy felhasználó egyszer kap kupont. Ugyanannál a lejáratnál a második levél ugyanazt a kódot írja. */
async function couponFor(db: Db, userId: string, ref: string, huf: number, periodEnd: string): Promise<Coupon | null> {
  const { data, error } = await db.from("subscriber_email_sends").select("ref,coupon_code,coupon_expires_at").eq("user_id", userId).not("coupon_code", "is", null);
  if (error) throw new Error(error.message);
  const same = data?.find(row => row.ref === ref);
  if (same) return { code: same.coupon_code, huf, expiresAt: same.coupon_expires_at };
  if (data?.length) return null;
  const secret = process.env.STRIPE_SECRET_KEY;
  if (!secret) return null;
  const stripe = new Stripe(secret);
  const expires = Date.parse(periodEnd) + COUPON_VALID_DAYS * DAY;
  // "once": csak az első fizetésre szól, a megújítás már teljes áron megy.
  const coupon = await stripe.coupons.create({ amount_off: huf * 100, currency: "huf", duration: "once", max_redemptions: 1, name: `EduUp ${huf} Ft visszatérő kupon` });
  const code = await stripe.promotionCodes.create({
    promotion: { type: "coupon", coupon: coupon.id },
    code: `EDUUP-${randomBytes(4).toString("hex").toUpperCase()}`,
    max_redemptions: 1,
    expires_at: Math.floor(expires / 1000)
  });
  return { code: code.code, huf, expiresAt: new Date(expires).toISOString() };
}

/**
 * Egy levelet csak egyszer küld ki (felhasználó, fajta, hivatkozás). Előbb lefoglalja, és hiba esetén
 * elengedi a foglalást, hogy a következő futás újrapróbálja.
 */
export async function sendSubscriberMail(db: Db, mail: { userId: string; kind: SubscriberKind; ref: string; values: SubscriberValues; periodEnd?: string }) {
  const letter = await template(db, mail.kind);
  if (!letter?.active || !mailConfigured()) return false;
  const { data: profile, error } = await db.from("profiles").select("email").eq("id", mail.userId).maybeSingle();
  if (error) throw new Error(error.message);
  if (!profile?.email) return false;

  const key = { user_id: mail.userId, kind: mail.kind, ref: mail.ref };
  const claim = await db.from("subscriber_email_sends").insert(key);
  if (claim.error) {
    if (/duplicate/i.test(claim.error.message)) return false;
    throw new Error(claim.error.message);
  }
  try {
    const values = { elofizetes_link: `${siteOrigin()}/elofizetes`, ...mail.values };
    if (letter.coupon_huf && mail.periodEnd && /\{\{kupon/.test(letter.body_md)) {
      const coupon = await couponFor(db, mail.userId, mail.ref, letter.coupon_huf, mail.periodEnd);
      if (coupon) {
        Object.assign(values, { kupon: coupon.code, kupon_osszeg: forint(coupon.huf), kupon_hatarido: longDate(coupon.expiresAt) });
        const saved = await db.from("subscriber_email_sends").update({ coupon_code: coupon.code, coupon_expires_at: coupon.expiresAt }).match(key);
        if (saved.error) throw new Error(saved.error.message);
      }
    }
    await sendMail(profile.email, fillSubscriberText(letter.subject, values), fillSubscriberText(letter.body_md, values));
  } catch (error) {
    await db.from("subscriber_email_sends").delete().match(key);
    throw error;
  }
  return true;
}

export async function mailPaymentFailed(db: Db, userId: string, planCode: string | null, invoice: { id: string; url: string | null }) {
  const { data } = await db.from("subscriptions").select("past_due_since").eq("user_id", userId).maybeSingle();
  const since = data?.past_due_since ? Date.parse(data.past_due_since) : Date.now();
  return sendSubscriberMail(db, {
    userId, kind: "payment_failed", ref: invoice.id,
    values: { csomag: await planName(db, planCode), korlatozas_napja: longDate(since + GRACE_DAYS * DAY), fizetes_link: invoice.url ?? `${siteOrigin()}/elofizetes` }
  });
}

export async function mailCancelConfirmed(db: Db, userId: string, planCode: string | null, ref: string, periodEnd: string) {
  return sendSubscriberMail(db, { userId, kind: "cancel_confirmed", ref, values: { csomag: await planName(db, planCode), lejarat: longDate(periodEnd) } });
}

async function openInvoiceUrl(subscriptionId: string) {
  const secret = process.env.STRIPE_SECRET_KEY;
  if (!secret) return null;
  const { data } = await new Stripe(secret).invoices.list({ subscription: subscriptionId, status: "open", limit: 1 });
  return data[0]?.hosted_invoice_url ?? null;
}

type Row = { user_id: string; plan_code: string | null; stripe_subscription_id: string; current_period_end: string; past_due_since: string | null };
const COLUMNS = "user_id,plan_code,stripe_subscription_id,current_period_end,past_due_since";

let running = false;

/** Az időzítő küldi: korlátozás 72 óra után, és a lemondottaknak a lejárat előtti két levél. */
export async function runSubscriberMails(now = Date.now()) {
  if (running || !mailConfigured() || !inSendingHours(now)) return 0;
  running = true;
  let count = 0;
  try {
    const db = createAdminClient();
    const [late, ending] = await Promise.all([
      db.from("subscriptions").select(COLUMNS).eq("status", "past_due").not("stripe_subscription_id", "is", null)
        .lte("past_due_since", new Date(now - GRACE_DAYS * DAY).toISOString()),
      db.from("subscriptions").select(COLUMNS).in("status", ["active", "trialing"]).eq("cancel_at_period_end", true).not("stripe_subscription_id", "is", null)
        .gt("current_period_end", new Date(now).toISOString()).lte("current_period_end", new Date(now + 7 * DAY).toISOString())
    ]);
    if (late.error) throw new Error(late.error.message);
    if (ending.error) throw new Error(ending.error.message);

    const send = async (row: Row, work: () => Promise<boolean>) => {
      // Egy hibás címzett nem akaszthatja meg a többit.
      try { if (await work()) count++; }
      catch (error) { console.error("Előfizetői levél:", row.user_id, error instanceof Error ? error.message : error); }
    };
    for (const row of (late.data ?? []) as Row[]) {
      await send(row, async () => sendSubscriberMail(db, {
        userId: row.user_id, kind: "access_restricted", ref: `${row.stripe_subscription_id}:${row.past_due_since}`,
        values: { csomag: await planName(db, row.plan_code), fizetes_link: await openInvoiceUrl(row.stripe_subscription_id) ?? `${siteOrigin()}/elofizetes` }
      }));
    }
    for (const row of (ending.data ?? []) as Row[]) {
      const kind = dueExpiryKind(row.current_period_end, now);
      if (!kind) continue;
      await send(row, async () => sendSubscriberMail(db, {
        userId: row.user_id, kind, ref: `${row.stripe_subscription_id}:${row.current_period_end}`, periodEnd: row.current_period_end,
        values: { csomag: await planName(db, row.plan_code), lejarat: longDate(row.current_period_end) }
      }));
    }
    return count;
  } finally {
    running = false;
  }
}
