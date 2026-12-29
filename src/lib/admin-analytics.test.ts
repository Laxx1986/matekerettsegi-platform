import test from "node:test";
import assert from "node:assert/strict";
import { budapestDay, customerState, dayRange, summarizeActivity, weekdayOfDay } from "./admin-analytics.ts";

test("budapesti nap és hétfővel kezdődő hét", () => {
  assert.equal(budapestDay("2026-12-28T23:30:00Z"), "2026-12-29");
  assert.equal(weekdayOfDay("2026-12-28"), 0);
  assert.deepEqual(dayRange("2026-12-30", "2027-01-01"), ["2026-12-30", "2026-12-31", "2027-01-01"]);
});

test("ügyfél állapota", () => {
  const now = new Date("2026-12-29T12:00:00Z");
  const base = { status: "active", current_period_end: "2027-04-30T21:59:59Z", cancel_at_period_end: false, stripe_subscription_id: null };
  assert.equal(customerState(base, now), "active");
  assert.equal(customerState({ ...base, cancel_at_period_end: true }, now), "cancelling");
  assert.equal(customerState({ ...base, current_period_end: "2026-12-01T00:00:00Z" }, now), "expired");
  assert.equal(customerState({ ...base, status: "inactive" }, now), "waiting");
});

test("aktivitás: látogatások és órák", () => {
  const rows = ["10:00", "10:01", "12:00"].map(time => ({ user_id: "a", minute: `2026-12-29T${time}:00Z`, device: "mobile" }));
  const summary = summarizeActivity(rows, ["2026-12-29"]);
  assert.equal(summary.totalMinutes, 3);
  assert.equal(summary.users[0].visits, 2);
  assert.equal(summary.peakHour, 11);
  assert.equal(summary.mobileVisitors, 1);
});
