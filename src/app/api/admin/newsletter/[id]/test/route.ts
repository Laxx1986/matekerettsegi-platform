import { NextResponse } from "next/server";
import { getNewsletterProvider } from "@/lib/newsletter/provider";
import { EDITABLE_STATUSES, campaignPayload, errorMessage, jsonError, requireAdmin, validateForSend, type CampaignRow } from "@/lib/newsletter/server";

const EMAIL_RE = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;

export async function POST(request: Request, context: { params: Promise<{ id: string }> }) {
  const gate = await requireAdmin();
  if (!gate.ok) return gate.response;
  const { id } = await context.params;
  const body = await request.json().catch(() => ({})) as { emails?: string[] };

  const emails = (body.emails ?? []).map(e => e.trim().toLowerCase()).filter(Boolean);
  if (!emails.length && gate.auth.profile?.email) emails.push(gate.auth.profile.email.toLowerCase());
  if (!emails.length || emails.length > 5 || !emails.every(e => EMAIL_RE.test(e))) {
    return jsonError("Adj meg 1-5 érvényes tesztcímet.");
  }

  const { data: campaign, error } = await gate.db.from("newsletter_campaigns").select("*").eq("id", id).maybeSingle<CampaignRow>();
  if (error) return jsonError(error.message, 500);
  if (!campaign) return jsonError("A levél nem található.", 404);
  if (!(EDITABLE_STATUSES as readonly string[]).includes(campaign.status)) return jsonError("Elküldött levélből nem küldhető teszt.", 409);
  const invalid = validateForSend(campaign);
  if (invalid) return jsonError(invalid);

  try {
    const provider = getNewsletterProvider();
    const providerId = await provider.upsertCampaign(campaign.provider_campaign_id, campaignPayload(campaign));
    await provider.sendTest(providerId, emails);
    await gate.db.from("newsletter_campaigns").update({
      provider: provider.name,
      provider_campaign_id: providerId,
      last_test_at: new Date().toISOString(),
      last_error: null
    }).eq("id", id);
    return NextResponse.json({ ok: true, sent_to: emails });
  } catch (err) {
    return jsonError(errorMessage(err), 502);
  }
}
