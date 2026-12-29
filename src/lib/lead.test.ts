import test from "node:test";
import assert from "node:assert/strict";
import { parseLead } from "./lead.ts";

test("feliratkozás ellenőrzése", () => {
  assert.deepEqual(parseLead({ email: " Anya@Pelda.hu ", level: "emelt", consent: true }), { email: "anya@pelda.hu", level: "emelt" });
  assert.equal(typeof parseLead({ email: "anya@pelda", level: "emelt", consent: true }), "string");
  assert.equal(typeof parseLead({ email: "anya@pelda.hu", level: "egyeb", consent: true }), "string");
  assert.equal(typeof parseLead({ email: "anya@pelda.hu", level: "kozep" }), "string");
  assert.equal(typeof parseLead({ email: "anya@pelda.hu", level: "felveteli", consent: true }), "string");
  assert.equal(typeof parseLead(null), "string");
});
