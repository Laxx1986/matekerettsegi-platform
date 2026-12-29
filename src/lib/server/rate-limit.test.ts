import assert from "node:assert/strict";
import test from "node:test";
import { allowRequest, clientIp } from "./rate-limit.ts";

test("az ablakon belül csak a megengedett számú kérés megy át", () => {
  for (let i = 0; i < 3; i++) assert.equal(allowRequest("a", 3, 1000, i), true);
  assert.equal(allowRequest("a", 3, 1000, 4), false);
  assert.equal(allowRequest("b", 3, 1000, 4), true);
  assert.equal(allowRequest("a", 3, 1000, 1500), true);
});

test("a proxy által hozzáfűzött címet veszi", () => {
  assert.equal(clientIp(new Request("http://x", { headers: { "x-forwarded-for": "1.1.1.1, 2.2.2.2" } })), "2.2.2.2");
  assert.equal(clientIp(new Request("http://x")), "ismeretlen");
});
