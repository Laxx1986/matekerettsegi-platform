import { mailOffer, type MailOffer } from "@/lib/lead-mail-prices";
import { lowestLabel } from "@/lib/price-history";
import { loadPublicPlans } from "@/lib/server/pricing";

/** Szintenként a most érvényes ajánlat; a kiemelt ár az első. */
export async function loadMailOffers(): Promise<Partial<Record<"kozep" | "emelt", MailOffer>>> {
  const plans = await loadPublicPlans();
  const result: Partial<Record<"kozep" | "emelt", MailOffer>> = {};
  for (const level of ["kozep", "emelt"] as const) {
    const prices = plans.find(plan => plan.code === level)?.billing_prices ?? [];
    const price = prices.find(item => item.is_popular) ?? prices.find(item => item.interval === "one_time") ?? prices[0];
    if (price) result[level] = mailOffer({ ...price, level }, lowestLabel());
  }
  return result;
}
