// Rendszerlevél a Brevo tranzakciós felületén. A hírlevéllel közös kulcsot és feladót használja.
export function mailConfigured() {
  return !!(process.env.BREVO_API_KEY && process.env.NEWSLETTER_SENDER_EMAIL);
}

export async function sendMail(to: string, subject: string, text: string, extra: { html?: string; headers?: Record<string, string> } = {}) {
  if (!mailConfigured()) throw new Error("A levélküldés nincs beállítva (BREVO_API_KEY, NEWSLETTER_SENDER_EMAIL).");
  const response = await fetch("https://api.brevo.com/v3/smtp/email", {
    method: "POST",
    headers: { "api-key": process.env.BREVO_API_KEY!, accept: "application/json", "content-type": "application/json" },
    body: JSON.stringify({
      sender: { email: process.env.NEWSLETTER_SENDER_EMAIL, name: process.env.NEWSLETTER_SENDER_NAME || "EduUp" },
      replyTo: { email: process.env.NEWSLETTER_REPLY_TO || process.env.NEWSLETTER_SENDER_EMAIL },
      to: [{ email: to }],
      subject,
      textContent: text,
      ...(extra.html ? { htmlContent: extra.html } : {}),
      ...(extra.headers ? { headers: extra.headers } : {})
    }),
    cache: "no-store",
    signal: AbortSignal.timeout(10_000)
  });
  if (!response.ok) throw new Error(`Brevo hiba (${response.status}): ${(await response.text()).slice(0, 200)}`);
}
