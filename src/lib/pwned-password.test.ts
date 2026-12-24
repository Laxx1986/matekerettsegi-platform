import { test } from "node:test";
import assert from "node:assert/strict";
import { isPwnedPassword } from "./pwned-password.ts";

// SHA-1("password") = 5BAA61E4C9B93F3F0682250B6CF8331B7EE68FD8
const SUFFIX = "1E4C9B93F3F0682250B6CF8331B7EE68FD8";
const reply = (body: string, status = 200) => (async () => new Response(body, { status })) as typeof fetch;

test("kiszivárgott jelszót felismer", async () => {
  assert.equal(await isPwnedPassword("password", reply(`0000:1\r\n${SUFFIX}:42\r\n`)), true);
});
test("ismeretlen jelszót átenged", async () => {
  assert.equal(await isPwnedPassword("password", reply("0000:1\r\n")), false);
});
test("hiba esetén nem akadályoz", async () => {
  assert.equal(await isPwnedPassword("password", reply("", 502)), false);
  assert.equal(await isPwnedPassword("password", (async () => { throw new Error("nincs hálózat"); }) as typeof fetch), false);
});
