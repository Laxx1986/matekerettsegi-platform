import { createHmac, timingSafeEqual } from "node:crypto";
import type { LeadLevel } from "../lead.ts";

// A letöltő link aláírása. Tárolni nem kell: a cím, a szint és a lejárat benne van, hamisítani a titok nélkül nem lehet.
const DAYS = 90;
const sign = (payload: string, secret: string) => createHmac("sha256", `lead:${secret}`).update(payload).digest("base64url");

export function leadToken(email: string, level: LeadLevel, secret: string, now = Date.now()) {
  const payload = Buffer.from(JSON.stringify([email, level, now + DAYS * 86_400_000])).toString("base64url");
  return `${payload}.${sign(payload, secret)}`;
}

export function readLeadToken(token: string, secret: string, now = Date.now()): { email: string; level: LeadLevel } | null {
  const [payload, signature] = token.split(".");
  if (!payload || !signature) return null;
  const expected = Buffer.from(sign(payload, secret));
  const given = Buffer.from(signature);
  if (given.length !== expected.length || !timingSafeEqual(given, expected)) return null;
  const [email, level, expires] = JSON.parse(Buffer.from(payload, "base64url").toString("utf8"));
  return expires > now && (level === "kozep" || level === "emelt") ? { email, level } : null;
}

// A leiratkozó link nem jár le: egy régi levélből is működnie kell. Külön kulccsal, hogy a két token ne cserélhető fel.
const signUnsubscribe = (payload: string, secret: string) => createHmac("sha256", `unsub:${secret}`).update(payload).digest("base64url");

export function unsubscribeToken(email: string, secret: string) {
  const payload = Buffer.from(email).toString("base64url");
  return `${payload}.${signUnsubscribe(payload, secret)}`;
}

export function readUnsubscribeToken(token: string, secret: string): string | null {
  const [payload, signature] = token.split(".");
  if (!payload || !signature) return null;
  const expected = Buffer.from(signUnsubscribe(payload, secret));
  const given = Buffer.from(signature);
  if (given.length !== expected.length || !timingSafeEqual(given, expected)) return null;
  return Buffer.from(payload, "base64url").toString("utf8");
}
