export const LOOKBACK_DAYS = 30;
/** Az árelőzmény az új árazás bevezetésétől számít (a tulajdonos döntése, 2027-01-01). A korábban lecserélt árak nem játszanak. */
export const HISTORY_START = "2027-01-01T00:00:00+01:00";
const DAY = 24 * 60 * 60 * 1000;

/** A felirat csak akkor mond 30 napot, amikor már tényleg van 30 napnyi előzmény. */
export function lowestLabel(now = new Date()) {
  return now.getTime() - new Date(HISTORY_START).getTime() >= LOOKBACK_DAYS * DAY
    ? "Az elmúlt 30 nap legalacsonyabb ára"
    : "Legalacsonyabb ár az új árazás bevezetése óta";
}

export type BasePrice = { id: string; plan_id: string; interval: string; amount_huf: number; active: boolean; created_at: string; deactivated_at: string | null; duration_months?: number | null };
export type Promotion = { id: string; price_id: string; amount_huf: number; stripe_price_id: string | null; starts_at: string; ends_at: string; ended_at: string | null };

const time = (value: string) => new Date(value).getTime();
const endOf = (promo: Promotion) => Math.min(time(promo.ends_at), promo.ended_at ? time(promo.ended_at) : Infinity);

export function runningPromotion(priceId: string, promotions: Promotion[], now = new Date()) {
  return promotions.find(p => p.price_id === priceId && !p.ended_at && time(p.starts_at) <= now.getTime() && time(p.ends_at) > now.getTime()) ?? null;
}

/**
 * A csomag legalacsonyabb ára az elmúlt 30 napban. Futó akciónál az akció indulása
 * előtti 30 napot nézi, így az akciós ár nem számít bele a saját viszonyítási alapjába.
 */
export function lowestRecentPrice(price: BasePrice, prices: BasePrice[], promotions: Promotion[], now = new Date()) {
  const running = runningPromotion(price.id, promotions, now);
  const until = running ? time(running.starts_at) : now.getTime();
  const since = until - LOOKBACK_DAYS * DAY;
  const same = prices.filter(p => p.plan_id === price.plan_id && p.interval === price.interval
    && (p.duration_months ?? null) === (price.duration_months ?? null)
    && (p.active || time(p.created_at) >= time(HISTORY_START)));
  const inWindow = (from: number, to: number) => from < until && to > since && to > from;

  const amounts = same
    .filter(p => inWindow(time(p.created_at), p.deactivated_at ? time(p.deactivated_at) : Infinity))
    .map(p => p.amount_huf);
  const ids = new Set(same.map(p => p.id));
  amounts.push(...promotions.filter(p => ids.has(p.price_id) && inWindow(time(p.starts_at), endOf(p))).map(p => p.amount_huf));

  return amounts.length ? Math.min(...amounts) : price.amount_huf;
}

export function priceOffer(price: BasePrice, prices: BasePrice[], promotions: Promotion[], now = new Date()) {
  const promo = runningPromotion(price.id, promotions, now);
  return {
    amount: promo ? promo.amount_huf : price.amount_huf,
    regular: promo ? price.amount_huf : null,
    promoEndsAt: promo?.ends_at ?? null,
    lowest: lowestRecentPrice(price, prices, promotions, now)
  };
}
