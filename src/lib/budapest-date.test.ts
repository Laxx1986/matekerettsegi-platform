import { test } from "node:test";
import assert from "node:assert/strict";
import { budapestEndOfDay, accessEndAfter } from "./budapest-date.ts";

test("nyári időszámításban a nap vége UTC+2", () => {
  assert.equal(budapestEndOfDay("2027-04-30"), "2027-04-30T21:59:59.999Z");
});
test("téli időszámításban a nap vége UTC+1", () => {
  assert.equal(budapestEndOfDay("2027-01-15"), "2027-01-15T22:59:59.999Z");
});
test("hibás dátumot elutasít", () => {
  for (const bad of ["2027-02-30", "2027/04/30", "", "\\d\\d\\d\\d-\\d\\d-\\d\\d"]) assert.throws(() => budapestEndOfDay(bad));
});

test("a hozzáférés a vásárlástól számított hónapok végéig tart", () => {
  assert.equal(accessEndAfter(new Date("2027-01-01T20:00:00+01:00"), 1), "2027-02-01T22:59:59.999Z");
  assert.equal(accessEndAfter(new Date("2027-01-31T10:00:00+01:00"), 1), "2027-02-28T22:59:59.999Z");
  assert.equal(accessEndAfter(new Date("2027-01-01T20:00:00+01:00"), 3), "2027-04-01T21:59:59.999Z");
  assert.equal(accessEndAfter(new Date("2027-12-31T23:30:00+01:00"), 12), "2028-12-31T22:59:59.999Z");
});
