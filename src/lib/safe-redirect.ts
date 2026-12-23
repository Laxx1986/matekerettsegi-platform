/**
 * Csak az alkalmazáson belüli, relatív útvonalat enged át (nyílt átirányítás ellen).
 * A "/\evil.com" és a "//evil.com" alakot a böngésző külső címnek értelmezi, ezért a feloldott cím origin-jét is ellenőrizzük.
 */
export function safeNextPath(value: string | null | undefined, fallback = "/"): string {
  if (!value || !value.startsWith("/") || value.startsWith("//") || value.includes("\\")) return fallback;
  if (/[\u0000-\u001f]/.test(value)) return fallback;
  try {
    const base = "https://app.invalid";
    const url = new URL(value, base);
    if (url.origin !== base) return fallback;
    return url.pathname + url.search + url.hash;
  } catch {
    return fallback;
  }
}
