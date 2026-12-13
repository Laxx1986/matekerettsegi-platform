// Hírlevélküldő szolgáltató. Ma csak a Brevo van, de a felület ezen az interfészen keresztül hívja,
// így később cserélhető. Csak szerveren használható (API-kulcsot olvas).
//
// Szükséges környezeti változók (Vercel / szerver titkok, soha ne kerüljenek a repóba):
//   BREVO_API_KEY             Brevo > SMTP & API > API Keys
//   BREVO_LIST_ID             a Brevo lista azonosítója, ahová a feliratkozók kerülnek (szám)
//   NEWSLETTER_SENDER_EMAIL   a Brevóban hitelesített feladó cím
//   NEWSLETTER_SENDER_NAME    a feladó neve (pl. a márka neve)
//   NEWSLETTER_REPLY_TO       opcionális válaszcím
//   BREVO_WEBHOOK_SECRET      opcionális, a leiratkozás-webhook védelméhez

const BREVO_API = "https://api.brevo.com/v3";

export type SubscriberContact = { email: string };

export type CampaignPayload = {
  name: string;
  subject: string;
  previewText: string;
  html: string;
  scheduledAt?: string | null;
};

export interface NewsletterProvider {
  readonly name: string;
  /** Létrehozza vagy frissíti a kampányt a szolgáltatónál, és visszaadja az azonosítóját. */
  upsertCampaign(existingId: string | null, payload: CampaignPayload): Promise<string>;
  sendTest(campaignId: string, emails: string[]): Promise<void>;
  sendNow(campaignId: string): Promise<void>;
  /** A feliratkozott címeket a listára teszi, a leiratkozottakat leveszi róla. */
  syncContacts(subscribed: SubscriberContact[], removed: SubscriberContact[]): Promise<{ added: number; removed: number }>;
}

export type ProviderStatus = {
  configured: boolean;
  provider: "brevo" | null;
  missing: string[];
  sender: string | null;
  listId: number | null;
};

export function getProviderStatus(): ProviderStatus {
  const missing: string[] = [];
  if (!process.env.BREVO_API_KEY) missing.push("BREVO_API_KEY");
  const listId = Number(process.env.BREVO_LIST_ID);
  if (!Number.isInteger(listId) || listId <= 0) missing.push("BREVO_LIST_ID");
  if (!process.env.NEWSLETTER_SENDER_EMAIL) missing.push("NEWSLETTER_SENDER_EMAIL");
  if (!process.env.NEWSLETTER_SENDER_NAME) missing.push("NEWSLETTER_SENDER_NAME");
  return {
    configured: missing.length === 0,
    provider: missing.length === 0 ? "brevo" : null,
    missing,
    sender: process.env.NEWSLETTER_SENDER_EMAIL
      ? `${process.env.NEWSLETTER_SENDER_NAME ?? ""} <${process.env.NEWSLETTER_SENDER_EMAIL}>`.trim()
      : null,
    listId: missing.includes("BREVO_LIST_ID") ? null : listId
  };
}

export class ProviderNotConfiguredError extends Error {
  constructor(missing: string[]) {
    super(`A Brevo még nincs bekötve. Hiányzó beállítás: ${missing.join(", ")}.`);
  }
}

class BrevoProvider implements NewsletterProvider {
  readonly name = "brevo";

  constructor(
    private readonly apiKey: string,
    private readonly listId: number,
    private readonly sender: { name: string; email: string },
    private readonly replyTo: string | null
  ) {}

  private async call<T = unknown>(path: string, method: string, body?: unknown): Promise<T> {
    const response = await fetch(`${BREVO_API}${path}`, {
      method,
      headers: {
        "api-key": this.apiKey,
        accept: "application/json",
        "content-type": "application/json"
      },
      body: body === undefined ? undefined : JSON.stringify(body),
      cache: "no-store"
    });
    const text = await response.text();
    if (!response.ok) {
      let message = text;
      try {
        const json = JSON.parse(text) as { message?: string; code?: string };
        message = [json.code, json.message].filter(Boolean).join(": ") || text;
      } catch { /* nem JSON válasz */ }
      throw new Error(`Brevo hiba (${response.status}): ${message.slice(0, 300)}`);
    }
    return (text ? JSON.parse(text) : {}) as T;
  }

  async upsertCampaign(existingId: string | null, payload: CampaignPayload) {
    const body: Record<string, unknown> = {
      name: payload.name,
      subject: payload.subject,
      previewText: payload.previewText || undefined,
      htmlContent: payload.html,
      sender: this.sender,
      recipients: { listIds: [this.listId] },
      ...(this.replyTo ? { replyTo: this.replyTo } : {}),
      ...(payload.scheduledAt ? { scheduledAt: payload.scheduledAt } : {})
    };
    if (existingId) {
      await this.call(`/emailCampaigns/${encodeURIComponent(existingId)}`, "PUT", body);
      return existingId;
    }
    const created = await this.call<{ id: number }>("/emailCampaigns", "POST", body);
    return String(created.id);
  }

  async sendTest(campaignId: string, emails: string[]) {
    await this.call(`/emailCampaigns/${encodeURIComponent(campaignId)}/sendTest`, "POST", { emailTo: emails });
  }

  async sendNow(campaignId: string) {
    await this.call(`/emailCampaigns/${encodeURIComponent(campaignId)}/sendNow`, "POST");
  }

  async syncContacts(subscribed: SubscriberContact[], removed: SubscriberContact[]) {
    let added = 0;
    // Kis listáknál egyenként, szerény párhuzamossággal: a művelet azonnal érvényes, nem aszinkron import.
    const queue = [...subscribed];
    const worker = async () => {
      for (let contact = queue.shift(); contact; contact = queue.shift()) {
        await this.call("/contacts", "POST", {
          email: contact.email,
          listIds: [this.listId],
          updateEnabled: true
        });
        added++;
      }
    };
    await Promise.all(Array.from({ length: Math.min(4, queue.length) }, worker));

    let removedCount = 0;
    for (let i = 0; i < removed.length; i += 150) {
      const emails = removed.slice(i, i + 150).map(c => c.email);
      try {
        await this.call(`/contacts/lists/${this.listId}/contacts/remove`, "POST", { emails });
        removedCount += emails.length;
      } catch (error) {
        // Ha a cím nincs is a listán, a Brevo hibát adhat; ez nem akadályozza a küldést.
        if (!(error instanceof Error) || !/\(400\)|\(404\)/.test(error.message)) throw error;
      }
    }
    return { added, removed: removedCount };
  }
}

export function getNewsletterProvider(): NewsletterProvider {
  const status = getProviderStatus();
  if (!status.configured || status.listId === null) throw new ProviderNotConfiguredError(status.missing);
  return new BrevoProvider(
    process.env.BREVO_API_KEY!,
    status.listId,
    { name: process.env.NEWSLETTER_SENDER_NAME!, email: process.env.NEWSLETTER_SENDER_EMAIL! },
    process.env.NEWSLETTER_REPLY_TO || null
  );
}
