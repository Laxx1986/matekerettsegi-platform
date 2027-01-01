import assert from "node:assert/strict";
import { test } from "node:test";
import { cleanLandingOverrides, faqItems, landingContent } from "./landing-content.ts";

test("üres mező az eredeti szöveget hozza vissza, ismeretlen kulcs kimarad", () => {
  assert.deepEqual(cleanLandingOverrides({ "hero.title": "  ", "x.y": "a", "cta": "Kezdjük" }), { cta: "Kezdjük" });
});

test("kiürített kérdés eltűnik, új kérdés megjelenik", () => {
  const items = faqItems(landingContent({ "faq.0.q": "", "faq.7.q": "Új?", "faq.7.a": "Igen." }));
  assert.equal(items.length, 6);
  assert.equal(items.at(-1)?.q, "Új?");
});
