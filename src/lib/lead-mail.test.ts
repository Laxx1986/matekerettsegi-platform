import assert from "node:assert/strict";
import test from "node:test";
import { dueMails, fillPlaceholders, inSendingHours, type SequenceMail } from "./lead-mail.ts";

const values = { firstName: "Anna", lastName: "Kiss", downloadUrl: "https://x.hu/l", origin: "https://x.hu" };
const mails: SequenceMail[] = [
  { id: "b", level: "kozep", delay_days: 5, active: true },
  { id: "a", level: "kozep", delay_days: 2, active: true },
  { id: "c", level: "emelt", delay_days: 1, active: true },
  { id: "d", level: "kozep", delay_days: 1, active: false }
];
const now = Date.parse("2027-01-20T12:00:00Z");
const person = { id: "s", source: "anyag-kozep", lead_started_at: "2027-01-10T12:00:00Z" };

test("helyőrzők, név nélkül is szép megszólítás", () => {
  assert.equal(fillPlaceholders("Szia {keresztnev}! {csomagok_link}", values), "Szia Anna! https://x.hu/szuloknek");
  assert.equal(fillPlaceholders("Szia {keresztnev}!", { ...values, firstName: null }), "Szia!");
});

test("a sorrendben következő, saját szintű, bekapcsolt levél jön", () => {
  assert.equal(dueMails([person], mails, [], now)[0].mail.id, "a");
  assert.equal(dueMails([person], mails, [{ subscriber_id: "s", email_id: "a", sent_at: "2027-01-13T12:00:00Z" }], now)[0].mail.id, "b");
});

test("20 órán belül nem jön újabb, és idő előtt sem", () => {
  assert.equal(dueMails([person], mails, [{ subscriber_id: "s", email_id: "a", sent_at: "2027-01-20T01:00:00Z" }], now).length, 0);
  assert.equal(dueMails([{ ...person, lead_started_at: "2027-01-19T12:00:00Z" }], mails, [], now).length, 0);
});

test("csak nappal küld", () => {
  assert.equal(inSendingHours(Date.parse("2027-01-20T07:59:00Z")), false);
  assert.equal(inSendingHours(Date.parse("2027-01-20T08:00:00Z")), true);
  assert.equal(inSendingHours(Date.parse("2027-01-20T19:00:00Z")), false);
});
