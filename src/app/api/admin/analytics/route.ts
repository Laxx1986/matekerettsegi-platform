import { NextResponse } from "next/server";
import { requireRole } from "@/lib/server/auth";
import { createAdminClient } from "@/lib/supabase/admin";
import { fetchAll } from "@/lib/server/fetch-all";
import { budapestDay, customerState, dayRange, summarizeActivity, type MinuteRow, type SubscriptionRow } from "@/lib/admin-analytics";
import { budapestEndOfDay } from "@/lib/budapest-date";
import { materialKind } from "@/lib/activity-paths";

type Sub = SubscriptionRow & { user_id: string; plan_code: string | null; billing_price_id: string | null };
type Profile = { id: string; email: string | null; full_name: string | null };
type Payment = { user_id: string | null; plan_code: string | null; amount_huf: number; is_first: boolean; utm_source: string | null; utm_campaign: string | null; paid_at: string };
type View = { user_id: string; path: string; viewed_at: string };

export async function GET(request: Request) {
  const auth = await requireRole(["admin"]);
  if (auth.status !== 200) return NextResponse.json({ error: "Admin jogosultság szükséges." }, { status: auth.status });
  const params = new URL(request.url).searchParams;
  const isDay = (value: string | null): value is string => !!value && /^\d{4}-\d{2}-\d{2}$/.test(value) && !Number.isNaN(Date.parse(value));
  const today = budapestDay(new Date());
  const to = isDay(params.get("to")) ? params.get("to")! : today;
  const from = isDay(params.get("from")) ? params.get("from")! : budapestDay(new Date(Date.now() - 6 * 86_400_000));
  const days = dayRange(from, to);
  if (!days.length) return NextResponse.json({ error: "A kezdő dátum nem lehet későbbi a záró dátumnál." }, { status: 400 });
  const since = new Date(Date.parse(budapestEndOfDay(days[0])) - 86_400_000).toISOString();
  const until = budapestEndOfDay(days[days.length - 1]);

  const db = createAdminClient();
  try {
    const [profiles, subs, prices, plans] = await Promise.all([
      fetchAll<Profile>((a, b) => db.from("profiles").select("id,email,full_name").eq("role", "user").order("id").range(a, b)),
      fetchAll<Sub>((a, b) => db.from("subscriptions").select("user_id,plan_code,billing_price_id,status,current_period_end,cancel_at_period_end,stripe_subscription_id").order("user_id").range(a, b)),
      fetchAll<{ id: string; amount_huf: number }>((a, b) => db.from("billing_prices").select("id,amount_huf").order("id").range(a, b)),
      fetchAll<{ code: string; name: string }>((a, b) => db.from("billing_plans").select("code,name").order("code").range(a, b))
    ]);

    // Az új táblák a migráció futtatásáig hiányozhatnak; a dashboard ekkor is betölt.
    let tracking = true;
    let payments: Payment[] = [];
    let minutes: MinuteRow[] = [];
    let views: View[] = [];
    try {
      [payments, minutes, views] = await Promise.all([
        fetchAll<Payment>((a, b) => db.from("billing_payments").select("user_id,plan_code,amount_huf,is_first,utm_source,utm_campaign,paid_at").gt("paid_at", since).lte("paid_at", until).order("paid_at", { ascending: false }).range(a, b)),
        fetchAll<MinuteRow>((a, b) => db.from("activity_minutes").select("user_id,minute,device").gt("minute", since).lte("minute", until).order("minute").order("user_id").range(a, b)),
        fetchAll<View>((a, b) => db.from("activity_views").select("user_id,path,viewed_at").gt("viewed_at", since).lte("viewed_at", until).order("viewed_at", { ascending: false }).range(a, b))
      ]);
      // 1 éves megőrzés.
      const limit = new Date(Date.now() - 365 * 86_400_000).toISOString();
      await db.from("activity_minutes").delete().lt("minute", limit);
      await db.from("activity_views").delete().lt("viewed_at", limit);
    } catch (error) {
      console.error("Dashboard mérési adatok:", error);
      tracking = false;
    }

    const userIds = new Set(profiles.map(p => p.id));
    const name = (id: string | null) => {
      const profile = profiles.find(p => p.id === id);
      return profile?.full_name || profile?.email || "Törölt fiók";
    };
    const priceOf = new Map(prices.map(p => [p.id, Number(p.amount_huf)]));
    // Akciós vásárlásnál a ténylegesen fizetett összeg számít, nem a normál ár.
    const paid = await fetchAll<{ user_id: string | null; amount_huf: number }>((a, b) => db.from("billing_payments").select("user_id,amount_huf").order("paid_at").range(a, b));
    const paidBy = new Map(paid.map(p => [p.user_id, Number(p.amount_huf)]));

    const groups = { active: { count: 0, value: 0 }, cancelled: { count: 0, value: 0 }, unpaid: { count: 0, value: 0 }, oneTime: { count: 0, value: 0 } };
    const paying = new Set<string>();
    for (const sub of subs.filter(s => userIds.has(s.user_id))) {
      const state = customerState(sub);
      const value = paidBy.get(sub.user_id) ?? priceOf.get(sub.billing_price_id ?? "") ?? 0;
      const add = (key: keyof typeof groups) => { groups[key].count += 1; groups[key].value += value; };
      if (state === "active") { add("active"); if (!sub.stripe_subscription_id) add("oneTime"); }
      else if (state === "cancelling" || state === "canceled") add("cancelled");
      else if (state === "waiting" || state === "past_due" || (state === "expired" && sub.stripe_subscription_id)) add("unpaid");
      if (state === "active" || state === "cancelling") paying.add(sub.user_id);
    }

    const inRange = new Set(days);
    const activity = summarizeActivity(minutes.filter(row => userIds.has(row.user_id)), days);
    const rangedViews = views.filter(v => userIds.has(v.user_id) && inRange.has(budapestDay(v.viewed_at)));
    const firsts = payments.filter(p => p.is_first && inRange.has(budapestDay(p.paid_at)));
    const popular = new Map<string, { count: number; users: Set<string> }>();
    for (const view of rangedViews) {
      const entry = popular.get(view.path) ?? { count: 0, users: new Set<string>() };
      entry.count += 1;
      entry.users.add(view.user_id);
      popular.set(view.path, entry);
    }

    // Az azonosítók helyett a feladat és a feladatsor neve jelenjen meg.
    const idsOf = (prefix: string) => [...new Set([...popular.keys()].filter(p => p.startsWith(prefix)).map(p => p.slice(prefix.length)))].slice(0, 200);
    const [{ data: tasks }, { data: papers }] = await Promise.all([
      db.from("tasks").select("id,task_number,title").in("id", idsOf("/feladatok/")),
      db.from("exam_papers").select("id,title").in("id", idsOf("/vizsgak/"))
    ]);
    const titles = new Map<string, string>([
      ...(tasks ?? []).map(t => [`/feladatok/${t.id}`, `${t.task_number} ${t.title ?? ""}`.trim()] as [string, string]),
      ...(papers ?? []).map(p => [`/vizsgak/${p.id}`, p.title] as [string, string])
    ]);
    const material = (path: string) => {
      const kind = materialKind(path) ?? "Oldal";
      const detail = titles.get(path) ?? (path === "/napi-feladvany" ? "" : decodeURIComponent(path.split("/").pop() ?? ""));
      return detail ? `${kind}: ${detail}` : kind;
    };

    const seen = new Set(activity.users.map(u => u.userId));
    return NextResponse.json({
      from: days[0],
      to: days[days.length - 1],
      tracking,
      subscriptions: groups,
      sales: days.map(day => ({ day, amount: firsts.filter(p => budapestDay(p.paid_at) === day).reduce((s, p) => s + Number(p.amount_huf), 0) })),
      orders: firsts.map(p => ({ at: p.paid_at, buyer: name(p.user_id), plan: plans.find(plan => plan.code === p.plan_code)?.name ?? p.plan_code, amount: Number(p.amount_huf), source: p.utm_source, campaign: p.utm_campaign })),
      activity: {
        ...activity,
        openedMaterials: rangedViews.length,
        users: activity.users.slice(0, 100).map(u => ({ ...u, name: name(u.userId), views: rangedViews.filter(v => v.user_id === u.userId).length }))
      },
      recentViews: rangedViews.slice(0, 50).map(v => ({ at: v.viewed_at, user: name(v.user_id), material: material(v.path) })),
      popular: [...popular].sort((a, b) => b[1].count - a[1].count).slice(0, 15).map(([path, v]) => ({ material: material(path), count: v.count, users: v.users.size })),
      absentPaying: tracking ? [...paying].filter(id => !seen.has(id)).map(id => ({ name: name(id), email: profiles.find(p => p.id === id)?.email ?? "" })) : []
    });
  } catch (error) {
    console.error("Dashboard betöltése:", error);
    return NextResponse.json({ error: "A dashboard adatai most nem tölthetők be." }, { status: 500 });
  }
}
