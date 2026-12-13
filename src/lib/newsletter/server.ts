import { NextResponse } from "next/server";
import { requireRole } from "@/lib/server/auth";
import { createAdminClient } from "@/lib/supabase/admin";
import { getNewsletterProvider, type NewsletterProvider } from "./provider";
import { renderNewsletterHtml } from "./render";

export const EDITABLE_STATUSES = ["draft", "failed"] as const;

export type CampaignRow = {
  id: string;
  subject: string;
  preview_text: string;
  body_md: string;
  status: "draft" | "sending" | "scheduled" | "sent" | "failed";
  provider: string | null;
  provider_campaign_id: string | null;
  scheduled_at: string | null;
  sent_at: string | null;
  recipient_count: number | null;
  last_test_at: string | null;
  last_error: string | null;
  created_at: string;
  updated_at: string;
};

export async function requireAdmin() {
  const auth = await requireRole(["admin"]);
  if (auth.status !== 200) {
    return { ok: false as const, response: NextResponse.json({ error: "Admin jogosultság szükséges." }, { status: auth.status }) };
  }
  return { ok: true as const, auth, db: createAdminClient() };
}

export function jsonError(message: string, status = 400) {
  return NextResponse.json({ error: message }, { status });
}

export function errorMessage(error: unknown) {
  return error instanceof Error ? error.message : "Ismeretlen hiba.";
}

export function validateForSend(campaign: Pick<CampaignRow, "subject" | "body_md">) {
  if (campaign.subject.trim().length < 3) return "Adj meg tárgyat (legalább 3 karakter).";
  if (campaign.body_md.trim().length < 20) return "A levél szövege túl rövid.";
  return null;
}

export function campaignPayload(campaign: CampaignRow, scheduledAt?: string | null) {
  const date = new Date().toISOString().slice(0, 10);
  return {
    name: `Hírlevél ${date}: ${campaign.subject}`.slice(0, 200),
    subject: campaign.subject,
    previewText: campaign.preview_text,
    html: renderNewsletterHtml({ subject: campaign.subject, previewText: campaign.preview_text, bodyMd: campaign.body_md }),
    scheduledAt: scheduledAt ?? null
  };
}

type Db = ReturnType<typeof createAdminClient>;

export async function countSubscribed(db: Db) {
  const { count, error } = await db
    .from("newsletter_subscribers")
    .select("id", { count: "exact", head: true })
    .eq("status", "subscribed");
  if (error) throw error;
  return count ?? 0;
}

/** Az adatbázis az igazság forrása: feliratkozottak fel a listára, minden más le róla. */
export async function syncSubscribers(db: Db, provider: NewsletterProvider = getNewsletterProvider()) {
  const { data, error } = await db.from("newsletter_subscribers").select("id,email,status");
  if (error) throw error;
  const rows = data ?? [];
  const subscribed = rows.filter(r => r.status === "subscribed");
  const removed = rows.filter(r => r.status !== "subscribed");
  const result = await provider.syncContacts(subscribed, removed);
  const now = new Date().toISOString();
  for (let i = 0; i < rows.length; i += 200) {
    await db.from("newsletter_subscribers")
      .update({ synced_at: now })
      .in("id", rows.slice(i, i + 200).map(r => r.id));
  }
  return result;
}
