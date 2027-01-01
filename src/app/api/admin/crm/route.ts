import { NextResponse } from "next/server";
import { requireRole } from "@/lib/server/auth";
import { createAdminClient } from "@/lib/supabase/admin";
import { fetchAll } from "@/lib/server/fetch-all";
import { customerState, STATE_LABELS, type SubscriptionRow } from "@/lib/admin-analytics";

type Sub = SubscriptionRow & { user_id: string; plan_code: string | null; billing_price_id: string | null; stripe_customer_id: string | null };

export async function GET() {
  const auth = await requireRole(["admin"]);
  if (auth.status !== 200) return NextResponse.json({ error: "Admin jogosultság szükséges." }, { status: auth.status });
  const db = createAdminClient();
  try {
    const now = new Date();
    const [profiles, subs, prices, visits, grants, plans] = await Promise.all([
      fetchAll<{ id: string; email: string | null; full_name: string | null; created_at: string; is_active: boolean }>((a, b) => db.from("profiles").select("id,email,full_name,created_at,is_active").eq("role", "user").order("created_at", { ascending: false }).range(a, b)),
      fetchAll<Sub>((a, b) => db.from("subscriptions").select("user_id,plan_code,billing_price_id,stripe_customer_id,status,current_period_end,cancel_at_period_end,stripe_subscription_id").order("user_id").range(a, b)),
      fetchAll<{ id: string; amount_huf: number; interval: string }>((a, b) => db.from("billing_prices").select("id,amount_huf,interval").order("id").range(a, b)),
      fetchAll<{ user_id: string; last_seen_at: string | null }>((a, b) => db.from("user_visits").select("user_id,last_seen_at").order("user_id").range(a, b)),
      fetchAll<{ user_id: string; access_level: string; access_until: string | null }>((a, b) => db.from("manual_access_grants").select("user_id,access_level,access_until").is("revoked_at", null).order("user_id").range(a, b)),
      db.from("billing_plans").select("code,name")
    ]);
    // Akciós vásárlásnál a ténylegesen fizetett összeg számít, nem a normál ár.
    const paid = await fetchAll<{ user_id: string | null; amount_huf: number }>((a, b) => db.from("billing_payments").select("user_id,amount_huf").order("paid_at").range(a, b));
    const paidBy = new Map(paid.map(p => [p.user_id, Number(p.amount_huf)]));
    const planName = new Map((plans.data ?? []).map(p => [p.code, p.name]));
    const rows = profiles.map(profile => {
      const sub = subs.find(s => s.user_id === profile.id);
      const price = prices.find(p => p.id === sub?.billing_price_id);
      const grant = grants.filter(g => g.user_id === profile.id && (!g.access_until || new Date(g.access_until) > now));
      const state = sub ? customerState(sub, now) : null;
      const live = state === "active" || state === "cancelling";
      // Élő ingyenes hozzáférés elsőbbséget kap a félbehagyott vásárlással szemben.
      const free = grant.length > 0 && !live;
      return {
        id: profile.id,
        name: profile.full_name ?? "",
        email: profile.email ?? "",
        plan: free ? grant.map(g => planName.get(g.access_level) ?? g.access_level).join(", ") : sub?.plan_code ? planName.get(sub.plan_code) ?? sub.plan_code : "",
        state: !profile.is_active ? "blocked" : free ? "free" : state ?? "registered",
        stateLabel: !profile.is_active ? "Letiltva" : free ? "Ingyenes hozzáférés" : state ? STATE_LABELS[state] : "Csak regisztrált",
        amount: !free && price ? paidBy.get(profile.id) ?? Number(price.amount_huf) : null,
        registeredAt: profile.created_at,
        renewsAt: state === "active" && sub?.stripe_subscription_id ? sub.current_period_end : null,
        endsAt: free ? grant[0].access_until : sub && !(state === "active" && sub.stripe_subscription_id) && live ? sub.current_period_end : null,
        lastSeenAt: visits.find(v => v.user_id === profile.id)?.last_seen_at ?? null,
        stripeCustomerId: sub?.stripe_customer_id ?? null
      };
    });
    return NextResponse.json({ rows });
  } catch (error) {
    console.error("CRM betöltése:", error);
    return NextResponse.json({ error: "A CRM adatai most nem tölthetők be." }, { status: 500 });
  }
}
