import { test } from "node:test";
import assert from "node:assert/strict";
import { dueExpiryKind, fillSubscriberText, unknownPlaceholders } from "./subscriber-mail.ts";

test("helyőrzők kitöltése, kupon nélkül a kuponos sor kimarad", () => {
  const text = "Csomag: {{csomag}}\nKód: {{kupon}}\nÉrvényes: {{kupon_hatarido}}\nVége";
  assert.equal(fillSubscriberText(text, { csomag: "Közép", kupon: "ABC", kupon_hatarido: "holnap" }), "Csomag: Közép\nKód: ABC\nÉrvényes: holnap\nVége");
  assert.equal(fillSubscriberText(text, { csomag: "Közép" }), "Csomag: Közép\nVége");
  assert.deepEqual(unknownPlaceholders("{{csomag}} {{nev}}"), ["nev"]);
});

test("lejárati levél időzítése", () => {
  const now = Date.parse("2027-01-01T10:00:00Z");
  assert.equal(dueExpiryKind("2027-01-20T10:00:00Z", now), null);
  assert.equal(dueExpiryKind("2027-01-07T10:00:00Z", now), "expiry_7");
  assert.equal(dueExpiryKind("2027-01-03T10:00:00Z", now), "expiry_3");
  assert.equal(dueExpiryKind("2026-12-31T10:00:00Z", now), null);
});
