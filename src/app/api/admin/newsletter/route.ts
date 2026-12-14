import { NextResponse } from "next/server";
import { getProviderStatus } from "@/lib/newsletter/provider";
import { errorMessage, jsonError, requireAdmin } from "@/lib/newsletter/server";

export async function GET() {
  const gate = await requireAdmin();
  if (!gate.ok) return gate.response;
  const { db } = gate;

  const [campaigns, subscribers] = await Promise.all([
    db.from("newsletter_campaigns")
      .select("id,subject,preview_text,body_md,status,provider,provider_campaign_id,scheduled_at,sent_at,recipient_count,last_test_at,last_error,created_at,updated_at")
      .order("created_at", { ascending: false })
      .limit(100),
    db.from("newsletter_subscribers").select("status")
  ]);
  if (campaigns.error) return jsonError(campaigns.error.message, 500);
  if (subscribers.error) return jsonError(subscribers.error.message, 500);

  const counts = { subscribed: 0, unsubscribed: 0, bounced: 0, complained: 0 };
  for (const row of subscribers.data ?? []) {
    if (row.status in counts) counts[row.status as keyof typeof counts]++;
  }

  const status = getProviderStatus();
  return NextResponse.json({
    provider: { configured: status.configured, provider: status.provider, missing: status.missing, sender: status.sender },
    counts,
    campaigns: campaigns.data ?? [],
    admin_email: gate.auth.profile?.email ?? null
  });
}

export async function POST(request: Request) {
  const gate = await requireAdmin();
  if (!gate.ok) return gate.response;
  const body = await request.json().catch(() => ({})) as { subject?: string; preview_text?: string; body_md?: string };

  try {
    const { data, error } = await gate.db.from("newsletter_campaigns").insert({
      subject: (body.subject ?? "").slice(0, 200),
      preview_text: (body.preview_text ?? "").slice(0, 200),
      body_md: (body.body_md ?? "").slice(0, 50_000),
      created_by: gate.auth.user?.id ?? null
    }).select("*").single();
    if (error) throw error;
    return NextResponse.json({ campaign: data });
  } catch (error) {
    return jsonError(errorMessage(error), 500);
  }
}
