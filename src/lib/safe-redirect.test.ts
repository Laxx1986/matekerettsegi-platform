// Futtatás: node --test --experimental-strip-types src/lib/safe-redirect.test.ts
import assert from "node:assert/strict";
import { test } from "node:test";
import { safeNextPath } from "./safe-redirect.ts";

test("belső útvonalat átenged", () => {
  assert.equal(safeNextPath("/feladatok?x=1"), "/feladatok?x=1");
});

test("külső vagy trükkös címet elutasít", () => {
  for (const bad of ["//evil.com", "/\\evil.com", "https://evil.com", "evil.com", "/\t/evil.com", "javascript:alert(1)"]) {
    assert.equal(safeNextPath(bad), "/");
  }
});

test("üres érték esetén a tartalék jön", () => {
  assert.equal(safeNextPath(null, "/x"), "/x");
});
