import { NextResponse } from "next/server";
import { getNewsletterProvider } from "@/lib/newsletter/provider";
import {
  EDITABLE_STATUSES, campaignPayload, countSubscribed, errorMessage, jsonError,
  requireAdmin, syncSubscribers, validateForSend, type CampaignRow
} from "@/lib/newsletter/server";

export async function POST(request: Request, context: { params: Promise<{ id: string }> }) {
  const gate = await requireAdmin();
  if (!gate.ok) return gate.response;
  const { db } = gate;
  const { id } = await context.params;
  const body = await request.json().catch(() => ({})) as { confirm_count?: number; scheduled_at?: string | null };

  let provider;
  try {
    provider = getNewsletterProvider();
  } catch (err) {
    return jsonError(errorMessage(err), 503);
  }

  let scheduledAt: string | null = null;
  if (body.scheduled_at) {
    const when = new Date(body.scheduled_at);
    const minutesAhead = (when.getTime() - Date.now()) / 60_000;
    if (Number.isNaN(when.getTime()) || minutesAhead < 10 || minutesAhead > 60 * 24 * 60) {
      return jsonError("Az ütemezés legalább 10 perccel későbbi és 60 napon belüli legyen.");
    }
    scheduledAt = when.toISOString();
  }

  const recipients = await countSubscribed(db).catch(() => -1);
  if (recipients <= 0) return jsonError("Nincs feliratkozott címzett.");
  if (body.confirm_count !== recipients) {
    return jsonError(`A megerősítéshez írd be a címzettek pontos számát (${recipients}).`, 409);
  }

  // Zárolás: csak egyszer indulhat el, dupla kattintás vagy két admin esetén sem.
  const { data: locked, error: lockError } = await db.from("newsletter_campaigns")
    .update({ status: "sending", last_error: null, updated_at: new Date().toISOString() })
    .eq("id", id)
    .in("status", [...EDITABLE_STATUSES])
    .select("*")
    .maybeSingle<CampaignRow>();
  if (lockError) return jsonError(lockError.message, 500);
  if (!locked) return jsonError("Ez a levél már elindult vagy el lett küldve.", 409);

  const invalid = validateForSend(locked);
  if (invalid) {
    await db.from("newsletter_campaigns").update({ status: "draft" }).eq("id", id);
    return jsonError(invalid);
  }

  try {
    await syncSubscribers(db, provider);
    const providerId = await provider.upsertCampaign(locked.provider_campaign_id, campaignPayload(locked, scheduledAt));
    if (!scheduledAt) await provider.sendNow(providerId);

    const { data: done } = await db.from("newsletter_campaigns").update({
      status: scheduledAt ? "scheduled" : "sent",
      provider: provider.name,
      provider_campaign_id: providerId,
      scheduled_at: scheduledAt,
      sent_at: scheduledAt ? null : new Date().toISOString(),
      recipient_count: recipients,
      updated_at: new Date().toISOString()
    }).eq("id", id).select("*").single();
    return NextResponse.json({ campaign: done });
  } catch (err) {
    const message = errorMessage(err);
    await db.from("newsletter_campaigns").update({ status: "failed", last_error: message.slice(0, 1000) }).eq("id", id);
    return jsonError(message, 502);
  }
}
