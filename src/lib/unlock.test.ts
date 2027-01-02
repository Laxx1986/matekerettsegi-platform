import { test } from "node:test";
import assert from "node:assert/strict";
import { DEFAULT_UNLOCK, lockedText, onDay, parseUnlock, unlockSummary } from "./unlock.ts";

test("ütem ellenőrzése", () => {
  assert.equal(parseUnlock(null), null);
  assert.deepEqual(parseUnlock(DEFAULT_UNLOCK), DEFAULT_UNLOCK);
  assert.equal(parseUnlock({ ...DEFAULT_UNLOCK, day1_sets: 0 }), undefined);
  assert.equal(parseUnlock({ ...DEFAULT_UNLOCK, day8_percent: 101 }), undefined);
  assert.equal(parseUnlock("x"), undefined);
});

test("dátum ragozása és zárt szöveg", () => {
  assert.equal(onDay("2027-01-08"), "január 8-án");
  assert.equal(onDay("2027-02-01"), "február 1-én");
  assert.equal(onDay("2027-03-15"), "március 15-én");
  assert.equal(lockedText({ opens_on: "2027-01-08", after_access: false }), "Ezt neked tartogatjuk. Január 8-án nyílik.");
  assert.match(lockedText({ opens_on: "2027-01-08", after_access: true }), /Hosszabbítás után/);
});

test("vásárlás előtti mondat", () => {
  assert.equal(unlockSummary(null), "");
  assert.match(unlockSummary(DEFAULT_UNLOCK), /induláskor 2, a 8\. naptól 4, a 15\. naptól pedig hetente még 3/);
});
