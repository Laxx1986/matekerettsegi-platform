import test from "node:test";
import assert from "node:assert/strict";
import { leadToken, readLeadToken } from "./lead-token.ts";

test("letöltő link aláírása", () => {
  const token = leadToken("anya@pelda.hu", "emelt", "titok", 0);
  assert.deepEqual(readLeadToken(token, "titok", 1000), { email: "anya@pelda.hu", level: "emelt" });
  assert.equal(readLeadToken(token, "masik", 1000), null);
  assert.equal(readLeadToken(token.slice(0, -2) + "xx", "titok", 1000), null);
  assert.equal(readLeadToken(token, "titok", 91 * 86_400_000), null);
  assert.equal(readLeadToken("", "titok"), null);
});
