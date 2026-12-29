import test from "node:test";
import assert from "node:assert/strict";
import { temporaryPassword } from "./temp-password.ts";

test("kezdő jelszó: hossz, vegyes karakterek, egyediség", () => {
  const seen = new Set<string>();
  for (let i = 0; i < 200; i++) {
    const password = temporaryPassword();
    assert.equal(password.length, 12);
    assert.match(password, /[a-z]/);
    assert.match(password, /[A-Z]/);
    assert.match(password, /[2-9]/);
    assert.doesNotMatch(password, /[0O1lI]/);
    seen.add(password);
  }
  assert.equal(seen.size, 200);
});
