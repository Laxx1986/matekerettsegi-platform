import { NextResponse } from "next/server";
import { requireRole } from "@/lib/server/auth";
import { createAdminClient } from "@/lib/supabase/admin";

export async function GET() {
  const auth = await requireRole(["user"]);
  if (auth.status !== 200) {
    return NextResponse.json({ error: "Aktív felhasználói bejelentkezés szükséges." }, { status: auth.status });
  }

  const db = createAdminClient();
  const [subscriptionResult, grantsResult] = await Promise.all([
    db.from("subscriptions")
      .select("status,plan_code,current_period_start,current_period_end,cancel_at_period_end,billing_price_id,stripe_subscription_id,past_due_since,pending_price_id")
      .eq("user_id", auth.user!.id)
      .maybeSingle(),
    db.from("manual_access_grants")
      .select("id,access_level,access_until,reason,created_at")
      .eq("user_id", auth.user!.id)
      .is("revoked_at", null)
      .or(`access_until.is.null,access_until.gt.${new Date().toISOString()}`)
      .order("created_at", { ascending: false })
  ]);

  if (subscriptionResult.error) {
    return NextResponse.json({ error: subscriptionResult.error.message }, { status: 500 });
  }
  if (grantsResult.error) {
    return NextResponse.json({ error: grantsResult.error.message }, { status: 500 });
  }

  // A váltógombok közül kimarad a mostanival azonos hosszúság.
  const current = subscriptionResult.data?.billing_price_id
    ? await db.from("billing_prices").select("interval").eq("id", subscriptionResult.data.billing_price_id).maybeSingle()
    : null;
  return NextResponse.json({
    subscription: subscriptionResult.data ? { ...subscriptionResult.data, interval: current?.data?.interval ?? null } : null,
    manual_access_grants: grantsResult.data ?? []
  });
}
