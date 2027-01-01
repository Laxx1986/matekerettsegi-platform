import assert from "node:assert/strict";
import test from "node:test";
import { mailOffer } from "./lead-mail-prices.ts";
import { fillPlaceholders, usesPrices } from "./lead-mail.ts";

const values = { firstName: "Anna", downloadUrl: "https://x.hu/l", origin: "https://x.hu" };
const base = { level: "kozep" as const, amount_huf: 14999, regular_huf: null, lowest_huf: 14999, promo_ends_at: null, interval: "one_time", access_until: "2027-04-30T21:59:59Z" };
const text = "{ar_mondat}\n\n[akcio]Vége: {akcio_vege_ig}.[/akcio][nincs_akcio]Ár: {ar}.[/nincs_akcio]";
const plain = (s: string) => s.replace(/\u00a0/g, " ");

test("akció nélkül a normál ár és a hozzáférés vége kerül a levélbe", () => {
  const out = plain(fillPlaceholders(text, { ...values, offer: mailOffer(base, "Legalacsonyabb ár") }));
  assert.equal(out, "A középszintű csomag ára 14 999 Ft, egyszeri fizetés, április 30-ig használható.\n\nÁr: 14 999 Ft.");
});

test("akciónál határidő, normál ár és legalacsonyabb ár is benne van", () => {
  const offer = mailOffer({ ...base, amount_huf: 4990, regular_huf: 14999, promo_ends_at: "2027-02-01T22:59:59Z" }, "Legalacsonyabb ár");
  const out = plain(fillPlaceholders(text, { ...values, offer }));
  assert.match(out, /^Február 1-jéig a középszintű csomag 14 999 Ft helyett 4990 Ft, /);
  assert.match(out, /Legalacsonyabb ár: 14 999 Ft\./);
  assert.match(out, /Vége: február 1-jéig\.$/);
});

test("csak az árat használó levélhez kell árat tölteni", () => {
  assert.equal(usesPrices("Szia {keresztnev}! {csomagok_link}"), false);
  assert.equal(usesPrices("x {ar_mondat}"), true);
  assert.equal(usesPrices("[akcio]x[/akcio]"), true);
});

test("időtartamos árnál a vásárlástól számított időt írja", () => {
  const offer = mailOffer({ ...base, access_until: null, duration_months: 3 }, "x");
  assert.equal(offer.values.ar_mondat, "A középszintű csomag ára 14 999 Ft, egyszeri fizetés, a vásárlástól számított 3 hónapig használható.".replace("14 999", (14999).toLocaleString("hu-HU")));
});
