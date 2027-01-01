// A levelekbe kerülő árak és határidők. Küldéskor a rendszerből töltődnek, kézzel nem kell átírni őket.
export type OfferInput = {
  level: "kozep" | "emelt";
  amount_huf: number;
  regular_huf: number | null;
  lowest_huf: number;
  promo_ends_at: string | null;
  interval: string;
  access_until: string | null;
  duration_months?: number | null;
};

export type MailOffer = {
  promo: boolean;
  values: Record<"ar" | "normal_ar" | "legalacsonyabb_ar" | "akcio_vege" | "akcio_vege_ig" | "hozzaferes_vege" | "hozzaferes_vege_ig" | "ar_mondat", string>;
};

const forint = (amount: number) => `${amount.toLocaleString("hu-HU")} Ft`;
const parts = (value: string, options: Intl.DateTimeFormatOptions) =>
  new Intl.DateTimeFormat("hu-HU", { timeZone: "Europe/Budapest", ...options }).format(new Date(value));
const longDate = (value: string) => parts(value, { year: "numeric", month: "long", day: "numeric" });
function until(value: string) {
  const text = parts(value, { month: "long", day: "numeric" }).replace(/\.$/, "");
  return / 1$/.test(text) ? `${text}-jéig` : `${text}-ig`;
}
const capital = (text: string) => text.charAt(0).toUpperCase() + text.slice(1);

export function mailOffer(offer: OfferInput, lowestText: string): MailOffer {
  const promo = offer.regular_huf !== null && !!offer.promo_ends_at;
  const name = offer.level === "emelt" ? "az emelt szintű csomag" : "a középszintű csomag";
  const months = offer.duration_months;
  const access = months ? `, a vásárlástól számított ${months === 12 ? "1 évig" : `${months} hónapig`} használható`
    : offer.access_until ? `, ${until(offer.access_until)} használható` : "";
  const terms = offer.interval === "one_time" ? `egyszeri fizetés${access}` : offer.interval === "three_month" ? "3 havonta megújuló előfizetés" : "havonta megújuló előfizetés";
  const sentence = promo
    ? `${capital(until(offer.promo_ends_at!))} ${name} ${forint(offer.regular_huf!)} helyett ${forint(offer.amount_huf)}, ${terms}. ${lowestText}: ${forint(offer.lowest_huf)}.`
    : `${capital(name)} ára ${forint(offer.amount_huf)}, ${terms}.`;
  return {
    promo,
    values: {
      ar: forint(offer.amount_huf),
      normal_ar: forint(offer.regular_huf ?? offer.amount_huf),
      legalacsonyabb_ar: forint(offer.lowest_huf),
      akcio_vege: promo ? longDate(offer.promo_ends_at!) : "",
      akcio_vege_ig: promo ? until(offer.promo_ends_at!) : "",
      hozzaferes_vege: offer.access_until ? longDate(offer.access_until) : "",
      hozzaferes_vege_ig: offer.access_until ? until(offer.access_until) : "",
      ar_mondat: sentence
    }
  };
}
