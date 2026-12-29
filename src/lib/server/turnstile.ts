// Cloudflare Turnstile. Csak akkor kötelező, ha mindkét kulcs be van állítva a szerveren.
export function turnstileSiteKey() {
  return process.env.TURNSTILE_SITE_KEY && process.env.TURNSTILE_SECRET_KEY ? process.env.TURNSTILE_SITE_KEY : "";
}

export async function verifyTurnstile(token: unknown, ip: string) {
  if (!turnstileSiteKey()) return true;
  if (typeof token !== "string" || !token || token.length > 2048) return false;
  try {
    const response = await fetch("https://challenges.cloudflare.com/turnstile/v0/siteverify", {
      method: "POST",
      body: new URLSearchParams({ secret: process.env.TURNSTILE_SECRET_KEY!, response: token, remoteip: ip }),
      cache: "no-store",
      signal: AbortSignal.timeout(10_000)
    });
    const result = await response.json() as { success?: boolean; "error-codes"?: string[] };
    if (!result.success) console.warn("Turnstile elutasítás:", result["error-codes"]?.join(", "));
    return result.success === true;
  } catch (error) {
    console.error("Turnstile:", error);
    return false;
  }
}
