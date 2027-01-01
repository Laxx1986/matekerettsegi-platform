import assert from "node:assert/strict";
import { test } from "node:test";
import { lowestLabel, lowestRecentPrice, priceOffer, type BasePrice, type Promotion } from "./price-history.ts";

const base = (id: string, amount: number, from: string, to: string | null = null): BasePrice =>
  ({ id, plan_id: "k", interval: "one_time", amount_huf: amount, active: !to, created_at: from, deactivated_at: to });
const promo = (price_id: string, amount: number, from: string, to: string, ended: string | null = null): Promotion =>
  ({ id: "a", price_id, amount_huf: amount, stripe_price_id: "price_x", starts_at: from, ends_at: to, ended_at: ended });

const old = base("1", 4990, "2027-01-02T00:00:00Z", "2027-01-03T10:00:00Z");
const current = base("2", 14999, "2027-01-03T10:00:00Z");

test("áremelés után 30 napig a korábbi alacsonyabb ár a legalacsonyabb", () => {
  assert.equal(lowestRecentPrice(current, [old, current], [], new Date("2027-01-15T00:00:00Z")), 4990);
  assert.equal(lowestRecentPrice(current, [old, current], [], new Date("2027-02-05T00:00:00Z")), 14999);
});

test("futó akciónál az indulás előtti 30 nap számít", () => {
  const running = promo("2", 4990, "2027-02-10T00:00:00Z", "2027-02-20T00:00:00Z");
  const offer = priceOffer(current, [old, current], [running], new Date("2027-02-12T00:00:00Z"));
  assert.deepEqual(offer, { amount: 4990, regular: 14999, promoEndsAt: "2027-02-20T00:00:00Z", lowest: 14999 });
});

test("lejárt akció után visszaáll a normál ár, és az akciós ár a legalacsonyabb", () => {
  const past = promo("2", 4990, "2027-02-10T00:00:00Z", "2027-02-20T00:00:00Z");
  const offer = priceOffer(current, [old, current], [past], new Date("2027-02-25T00:00:00Z"));
  assert.deepEqual(offer, { amount: 14999, regular: null, promoEndsAt: null, lowest: 4990 });
});

test("kézzel leállított akció nem fut tovább", () => {
  const stopped = promo("2", 4990, "2027-02-10T00:00:00Z", "2027-02-20T00:00:00Z", "2027-02-11T00:00:00Z");
  assert.equal(priceOffer(current, [current], [stopped], new Date("2027-02-12T00:00:00Z")).amount, 14999);
});

test("az új árazás előtt lecserélt ár nem számít az előzménybe", () => {
  const launch = base("0", 4990, "2026-12-24T00:00:00Z", "2027-01-01T11:00:00Z");
  const now = base("2", 14999, "2027-01-01T11:00:00Z");
  assert.equal(lowestRecentPrice(now, [launch, now], [], new Date("2027-01-02T00:00:00Z")), 14999);
});

test("30 napnyi előzmény előtt a felirat nem állít 30 napot", () => {
  assert.equal(lowestLabel(new Date("2027-01-15T00:00:00Z")), "Legalacsonyabb ár az új árazás bevezetése óta");
  assert.equal(lowestLabel(new Date("2027-02-01T00:00:00Z")), "Az elmúlt 30 nap legalacsonyabb ára");
});
