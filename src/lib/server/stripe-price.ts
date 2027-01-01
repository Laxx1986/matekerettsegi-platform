import type Stripe from "stripe";

/** Megújuló Stripe-ár. A forintot a Stripe két tizedesjeggyel várja. */
export async function createRecurringPrice(stripe: Stripe, price: { amount: number; interval: string; name: string; sameProductAs?: string | null }) {
  const product = price.sameProductAs
    ? await stripe.prices.retrieve(price.sameProductAs).then(found => (typeof found.product === "string" ? found.product : found.product.id))
    : null;
  const created = await stripe.prices.create({
    currency: "huf",
    unit_amount: price.amount * 100,
    recurring: price.interval === "year" ? { interval: "year" } : { interval: "month", interval_count: price.interval === "three_month" ? 3 : 1 },
    ...(product ? { product } : { product_data: { name: price.name } })
  });
  return created.id;
}
