import assert from "node:assert/strict";
import test from "node:test";
import { expiredAccounts, expiredSubscribers, type AccountRow, type SubscriberRow } from "./retention.ts";

const now = Date.parse("2030-01-01T00:00:00Z");
const ago = (days: number) => new Date(now - days * 86_400_000).toISOString();
const row = (status: string, days: number, extra: Partial<SubscriberRow> = {}): SubscriberRow =>
  ({ id: status + days, email: "a@b.hu", status, synced_at: null, created_at: ago(days), updated_at: ago(days), consented_at: null, unsubscribed_at: null, lead_started_at: null, ...extra });
const account = (days: number, extra: Partial<AccountRow> = {}): AccountRow =>
  ({ id: "u" + days, email: "a@b.hu", role: "user", createdAt: ago(days), lastSignInAt: null, lastSeenAt: null, subscription: null, grants: [], ...extra });

test("le nem töltött kérés 30, leiratkozott 365, feliratkozó 730 nap után jár le", () => {
  const rows = [row("pending", 29), row("pending", 31), row("unsubscribed", 900, { unsubscribed_at: ago(364) }),
    row("unsubscribed", 900, { unsubscribed_at: ago(366) }), row("subscribed", 729), row("subscribed", 731)];
  assert.deepEqual(expiredSubscribers(rows, [], now).map(r => r.id), ["pending31", "unsubscribed900", "subscribed731"]);
});

test("aki a fiókjában aktív vagy van hozzáférése, az nem jár le", () => {
  const old = row("subscribed", 900);
  assert.equal(expiredSubscribers([old], [account(900, { lastSeenAt: ago(10) })], now).length, 0);
  assert.equal(expiredSubscribers([old], [account(900, { grants: [{ access_until: null, revoked_at: null }] })], now).length, 0);
});

test("csak a 2 éve nem használt, hozzáférés nélküli sima fiók törlődik", () => {
  const accounts = [
    account(900), account(700),
    account(901, { role: "admin" }),
    account(902, { subscription: { status: "active", current_period_end: null } }),
    account(903, { subscription: { status: "active", current_period_end: ago(100) } }),
    account(904, { lastSignInAt: ago(5) })
  ];
  assert.deepEqual(expiredAccounts(accounts, now).map(a => a.id), ["u900"]);
});
