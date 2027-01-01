import type { createAdminClient } from "@/lib/supabase/admin";
import { runningPromotion, type Promotion } from "@/lib/price-history";

/** A fizetéskor terhelendő ár: futó akciónál az akciós, egyébként a normál. */
export async function chargedPrice(db: ReturnType<typeof createAdminClient>, price: { id: string; stripe_price_id: string | null; amount_huf: number }) {
  const { data, error } = await db.from("price_promotions")
    .select("id,price_id,amount_huf,stripe_price_id,starts_at,ends_at,ended_at")
    .eq("price_id", price.id).is("ended_at", null);
  if (error) throw new Error(error.message);
  const promo = runningPromotion(price.id, (data ?? []) as Promotion[]);
  return promo
    ? { stripePriceId: promo.stripe_price_id, amount: Number(promo.amount_huf) }
    : { stripePriceId: price.stripe_price_id, amount: Number(price.amount_huf) };
}

/** Egyszeri fizetésnél az összeget itt adjuk át a Stripe-nak, megújulónál a tárolt Stripe-árat. */
export function lineItem(mode: "payment" | "subscription", charge: { stripePriceId: string | null; amount: number }, productName: string) {
  if (mode === "subscription") return { price: charge.stripePriceId!, quantity: 1 };
  // A Stripe a forintot két tizedesjeggyel várja.
  return { price_data: { currency: "huf", unit_amount: charge.amount * 100, product_data: { name: productName } }, quantity: 1 };
}
