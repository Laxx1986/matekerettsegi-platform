/**
 * Kiszivárgott jelszavak ellenőrzése a Have I Been Pwned adatbázisban (k-anonimitás):
 * a jelszó SHA-1 lenyomatának csak az első 5 karaktere hagyja el a böngészőt.
 * Ha az ellenőrzés nem érhető el, nem akadályozza a regisztrációt.
 */
export const PWNED_PASSWORD_MESSAGE =
  "Ez a jelszó már szerepelt adatszivárgásban. Válassz másik, egyedi jelszót.";

async function sha1Hex(text: string) {
  const digest = await crypto.subtle.digest("SHA-1", new TextEncoder().encode(text));
  return Array.from(new Uint8Array(digest), byte => byte.toString(16).padStart(2, "0")).join("").toUpperCase();
}

export async function isPwnedPassword(password: string, fetcher: typeof fetch = fetch): Promise<boolean> {
  try {
    const hash = await sha1Hex(password);
    const response = await fetcher(`/api/password-check?prefix=${hash.slice(0, 5)}`, {
      signal: AbortSignal.timeout(4000)
    });
    if (!response.ok) return false;
    const suffix = hash.slice(5);
    return (await response.text()).split("\n").some(line => {
      const [candidate, count] = line.trim().split(":");
      return candidate === suffix && Number(count) > 0;
    });
  } catch {
    return false;
  }
}
