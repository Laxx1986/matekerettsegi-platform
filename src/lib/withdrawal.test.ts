import test from "node:test";
import assert from "node:assert/strict";
import { openWithdrawals, withdrawalDeadline } from "./withdrawal.ts";

const payment = (id: string, paid_at: string, plan_code = "kozep") => ({ id, paid_at, plan_code, amount_huf: 4999 });

test("a határidő a vásárlástól 14 nap, magyar idő szerint", () => {
  assert.equal(withdrawalDeadline("2027-01-05T10:00:00Z"), "2027-01-19");
  assert.equal(withdrawalDeadline("2027-01-05T23:30:00Z"), "2027-01-20");
});

test("hétvégéről és ünnepről a következő munkanapra csúszik", () => {
  assert.equal(withdrawalDeadline("2027-01-02T10:00:00Z"), "2027-01-18");
  assert.equal(withdrawalDeadline("2027-03-15T10:00:00Z"), "2027-03-30");
});

test("14 nap után eltűnik", () => {
  const list = [payment("a", "2027-01-05T10:00:00Z")];
  assert.equal(openWithdrawals(list, new Date("2027-01-19T22:00:00Z")).length, 1);
  assert.equal(openWithdrawals(list, new Date("2027-01-19T23:30:00Z")).length, 0);
});

test("ugyanannak a csomagnak a megújítása nem nyit új határidőt, másik csomag igen", () => {
  const list = [payment("b", "2027-03-01T10:00:00Z"), payment("a", "2027-01-05T10:00:00Z"), payment("c", "2027-03-01T10:00:00Z", "emelt")];
  assert.deepEqual(openWithdrawals(list, new Date("2027-03-02T10:00:00Z")).map(p => p.id), ["c"]);
});
