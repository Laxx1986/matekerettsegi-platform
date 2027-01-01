import { createAdminClient } from "@/lib/supabase/admin";
import type { UnlockPlan } from "@/lib/unlock";
import { priceOffer, type BasePrice, type Promotion } from "@/lib/price-history";

export type PublicPrice = {
  id: string;
  amount_huf: number;
  regular_huf: number | null;
  lowest_huf: number;
  promo_ends_at: string | null;
  currency: string;
  interval: string;
  interval_count: number;
  access_until: string | null;
  active: boolean;
  name: string | null;
  duration_months: number | null;
  is_popular: boolean;
  note: string | null;
  note_important: boolean;
  unlock_plan: UnlockPlan | null;
};

export type PublicPlan = {
  id: string;
  code: string;
  name: string;
  description: string | null;
  sort_order: number;
  access_exam_types: string[];
  billing_prices: PublicPrice[];
};

type Db = ReturnType<typeof createAdminClient>;
type PriceRow = BasePrice & { currency: string; interval_count: number; access_until: string | null; stripe_price_id: string | null; name: string | null; duration_months: number | null; is_popular: boolean; note: string | null; note_important: boolean; unlock_plan: UnlockPlan | null };

export async function loadPriceHistory(db: Db) {
  const [prices, promotions] = await Promise.all([
    db.from("billing_prices").select("id,plan_id,interval,interval_count,amount_huf,currency,active,created_at,deactivated_at,access_until,stripe_price_id,name,duration_months,is_popular,note,note_important,unlock_plan"),
    db.from("price_promotions").select("id,price_id,amount_huf,stripe_price_id,starts_at,ends_at,ended_at")
  ]);
  if (prices.error) throw new Error(prices.error.message);
  if (promotions.error) throw new Error(promotions.error.message);
  return { prices: (prices.data ?? []) as PriceRow[], promotions: (promotions.data ?? []) as Promotion[] };
}

/** Az aktív csomagok a ténylegesen fizetendő árral. A látogató közvetlenül nem olvashatja az árakat. */
export async function loadPublicPlans(): Promise<PublicPlan[]> {
  const db = createAdminClient();
  const [plans, history] = await Promise.all([
    db.from("billing_plans").select("id,code,name,description,sort_order,access_exam_types").eq("status", "active").order("sort_order"),
    loadPriceHistory(db)
  ]);
  if (plans.error) throw new Error(plans.error.message);
  const now = new Date();
  return (plans.data ?? []).map(plan => ({
    ...(plan as Omit<PublicPlan, "billing_prices">),
    billing_prices: history.prices
      .filter(price => price.plan_id === plan.id && price.active && (!price.access_until || new Date(price.access_until) > now))
      .sort((a, b) => (a.duration_months ?? 99) - (b.duration_months ?? 99))
      .map(price => {
        const offer = priceOffer(price, history.prices, history.promotions, now);
        return {
          id: price.id,
          amount_huf: offer.amount,
          regular_huf: offer.regular,
          lowest_huf: offer.lowest,
          promo_ends_at: offer.promoEndsAt,
          currency: price.currency,
          interval: price.interval,
          interval_count: price.interval_count,
          access_until: price.access_until,
          active: true,
          name: price.name,
          duration_months: price.duration_months,
          is_popular: price.is_popular,
          note: price.note,
          note_important: price.note_important,
          unlock_plan: price.unlock_plan
        };
      })
  })).filter(plan => plan.billing_prices.length > 0);
}
