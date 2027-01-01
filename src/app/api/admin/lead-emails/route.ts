import { NextResponse } from "next/server";
import { jsonError, requireAdmin } from "@/lib/newsletter/server";
import { fetchAll } from "@/lib/server/fetch-all";
import { loadMailOffers } from "@/lib/server/lead-offer";

export async function GET() {
  const gate = await requireAdmin();
  if (!gate.ok) return gate.response;
  const { data, error } = await gate.db.from("lead_emails").select("*").order("delay_days").order("created_at");
  if (error) return jsonError(error.message, 500);
  const sent = await fetchAll<{ email_id: string }>((from, to) => gate.db.from("lead_email_sends")
    .select("email_id").order("subscriber_id").order("email_id").range(from, to));
  const counts: Record<string, number> = {};
  for (const row of sent) counts[row.email_id] = (counts[row.email_id] ?? 0) + 1;
  const offers = await loadMailOffers().catch(() => ({}));
  return NextResponse.json({ emails: data ?? [], offers, counts, adminEmail: gate.auth.profile?.email ?? "" });
}

export async function POST(request: Request) {
  const gate = await requireAdmin();
  if (!gate.ok) return gate.response;
  const body = await request.json().catch(() => ({})) as { level?: unknown };
  if (body.level !== "kozep" && body.level !== "emelt") return jsonError("Ismeretlen szint.");
  const { data, error } = await gate.db.from("lead_emails")
    .insert({ level: body.level, kind: "followup", delay_days: 7, subject: "", preview_text: "", body_md: "Szia {keresztnev}!\n\n\n\nSzép napot kívánok,\nLaci", active: false })
    .select("*").single();
  if (error) return jsonError(error.message, 500);
  return NextResponse.json({ email: data });
}
