import { test } from "node:test";
import assert from "node:assert/strict";
import { budapestEndOfDay } from "./budapest-date.ts";

test("nyári időszámításban a nap vége UTC+2", () => {
  assert.equal(budapestEndOfDay("2027-04-30"), "2027-04-30T21:59:59.999Z");
});
test("téli időszámításban a nap vége UTC+1", () => {
  assert.equal(budapestEndOfDay("2027-01-15"), "2027-01-15T22:59:59.999Z");
});
test("hibás dátumot elutasít", () => {
  for (const bad of ["2027-02-30", "2027/04/30", "", "\\d\\d\\d\\d-\\d\\d-\\d\\d"]) assert.throws(() => budapestEndOfDay(bad));
});
