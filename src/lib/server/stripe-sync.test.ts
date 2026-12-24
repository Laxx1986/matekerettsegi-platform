import { test } from "node:test";
import assert from "node:assert/strict";
import { localStatus, syncOneTimePurchase, syncSubscription } from "./stripe-sync.ts";

const future = "2099-01-01T00:00:00.000Z";

function fakeDb(row: Record<string, unknown> | null, upsertError: string | null = null) {
  const writes: Record<string, unknown>[] = [];
  const query = { select: () => query, eq: () => query, maybeSingle: async () => ({ data: row, error: null }) };
  const db = {
    from: () => ({
      ...query,
      upsert: async (value: Record<string, unknown>) => {
        writes.push(value);
        return { error: upsertError ? { message: upsertError } : null };
      }
    })
  };
  return { db: db as never, writes };
}

const subscription = (id: string, status: string) => ({
  id, status, customer: "cus_1", start_date: 1, cancel_at_period_end: false,
  metadata: { userId: "u1", billingPlanCode: "kozep", billingPriceId: "p1" },
  items: { data: [{ current_period_start: 1_800_000_000, current_period_end: 1_900_000_000 }] }
}) as never;

test("ismeretlen vagy kifizetetlen állapot nem ad hozzáférést", () => {
  assert.equal(localStatus("unpaid"), "incomplete");
  assert.equal(localStatus("paused"), "incomplete");
  assert.equal(localStatus("active"), "active");
});

test("aktív előfizetést beír", async () => {
  const { db, writes } = fakeDb(null);
  await syncSubscription(db, subscription("sub_1", "active"));
  assert.equal(writes[0].status, "active");
  assert.equal(writes[0].plan_code, "kozep");
});

test("régi előfizetés lemondása nem írja felül az új, élő hozzáférést", async () => {
  const { db, writes } = fakeDb({ status: "active", stripe_subscription_id: null, current_period_end: future });
  await syncSubscription(db, subscription("sub_regi", "canceled"));
  assert.equal(writes.length, 0);
});

test("a saját előfizetés lemondását beírja", async () => {
  const { db, writes } = fakeDb({ status: "active", stripe_subscription_id: "sub_1", current_period_end: future });
  await syncSubscription(db, subscription("sub_1", "canceled"));
  assert.equal(writes[0].status, "canceled");
});

test("adatbázis-hiba kivételt dob, így a Stripe újraküldi az eseményt", async () => {
  const { db } = fakeDb(null, "nincs kapcsolat");
  await assert.rejects(() => syncSubscription(db, subscription("sub_1", "active")), /nincs kapcsolat/);
});

test("kifizetetlen egyszeri vásárlás nem ad hozzáférést", async () => {
  const { db, writes } = fakeDb(null);
  await syncOneTimePurchase(db, { id: "cs_1", client_reference_id: "u1", payment_status: "unpaid" } as never);
  assert.equal(writes.length, 0);
});
