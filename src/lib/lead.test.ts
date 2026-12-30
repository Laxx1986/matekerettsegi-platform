import test from "node:test";
import assert from "node:assert/strict";
import { parseLead } from "./lead.ts";

const ok = { email: " Anya@Pelda.hu ", level: "emelt", consent: true, lastName: " Kiss ", firstName: "Anna Mária" };

test("feliratkozás ellenőrzése", () => {
  assert.deepEqual(parseLead(ok), { email: "anya@pelda.hu", level: "emelt", lastName: "Kiss", firstName: "Anna Mária" });
  for (const bad of [{ email: "anya@pelda" }, { level: "egyeb" }, { level: "felveteli" }, { consent: false }, { lastName: "" }, { firstName: "www.csalas.hu" }, { firstName: "[x](http://y)" }]) {
    assert.equal(typeof parseLead({ ...ok, ...bad }), "string", JSON.stringify(bad));
  }
  assert.equal(typeof parseLead(null), "string");
});
