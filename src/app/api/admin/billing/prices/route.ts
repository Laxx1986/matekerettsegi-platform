import Stripe from "stripe";
import { NextResponse } from "next/server";
import { createRecurringPrice } from "@/lib/server/stripe-price";
import { DEFAULT_UNLOCK, parseUnlock } from "@/lib/unlock";
import { requireRole } from "@/lib/server/auth";
import { createAdminClient } from "@/lib/supabase/admin";
import { budapestEndOfDay } from "@/lib/budapest-date";
import { DURATIONS } from "@/lib/price-label";

// A Stripe legkisebb terhelhető összege forintban.
const MIN_AMOUNT_HUF = 175;
const fail = (error: string, status: number) => NextResponse.json({ error }, { status });

/** Ár létrehozása vagy cseréje: egyszeri fizetés, vagy 1, 3, 12 hónaponként megújuló előfizetés. */
export async function POST(request: Request) {
  const auth = await requireRole(["admin"]);
  if (auth.status !== 200) return fail("Admin jogosultság szükséges.", auth.status);
  const body = await request.json().catch(() => null) as { plan_id?: string; amount_huf?: number; duration_months?: number | null; access_until?: string | null; name?: string; is_popular?: boolean; note?: string; note_important?: boolean; replace_price_id?: string | null; renews?: boolean; unlock_plan?: unknown } | null;
  const renews = body?.renews === true;
  const unlock = body?.unlock_plan === undefined ? DEFAULT_UNLOCK : parseUnlock(body.unlock_plan);
  const months = body?.duration_months ?? null;
  const name = typeof body?.name === "string" ? body.name.trim() : "";
  const note = typeof body?.note === "string" ? body.note.trim() : "";
  if (!body?.plan_id || !Number.isSafeInteger(body.amount_huf) || body.amount_huf! < MIN_AMOUNT_HUF || body.amount_huf! > 999_999
    || (months !== null && !(DURATIONS as readonly number[]).includes(months)) || (months === null && (!body.access_until || renews)) || unlock === undefined || name.length > 60 || note.length > 200) {
    return fail("Válassz csomagot, legalább 175 Ft-os árat és időtartamot. A név legfeljebb 60, a megjegyzés 200 karakter.", 400);
  }
  let accessUntil: string | null = null;
  if (months === null) {
    try { accessUntil = budapestEndOfDay(body.access_until!); } catch (error) { return fail(error instanceof Error ? error.message : "Érvénytelen lejárati dátum.", 400); }
    if (new Date(accessUntil) <= new Date()) return fail("A fix hozzáférés lejárati dátuma csak jövőbeli dátum lehet.", 400);
  }

  const db = createAdminClient();
  const { data: plan } = await db.from("billing_plans").select("id,code,status").eq("id", body.plan_id).maybeSingle();
  if (!plan || !["felveteli", "kozep", "emelt"].includes(plan.code) || plan.status === "archived") return fail("A kiválasztott csomag nem található vagy archivált.", 404);

  const { data: all, error: readError } = await db.from("billing_prices").select("id,version,interval,duration_months,active").eq("plan_id", plan.id);
  if (readError) return fail(readError.message, 500);
  if (body.replace_price_id && !all?.some(p => p.id === body.replace_price_id && p.active)) return fail("A módosítandó ár már nem aktív. Töltsd újra az oldalt.", 409);

  const interval = !renews ? "one_time" : months === 12 ? "year" : months === 3 ? "three_month" : "month";
  let stripePriceId: string | null = null;
  if (renews) {
    const secret = process.env.STRIPE_SECRET_KEY;
    if (!secret) return fail("A Stripe titkos kulcs még nincs konfigurálva.", 503);
    try {
      stripePriceId = await createRecurringPrice(new Stripe(secret), { amount: body.amount_huf!, interval, name: `EduUp ${plan.code}` });
    } catch (error) {
      console.error("Stripe ár létrehozása:", error);
      return fail("A Stripe nem hozta létre az árat, ezért semmi nem változott.", 502);
    }
  }

  // Az azonos hosszúságú korábbi ár lekerül, a többi időtartam marad.
  const old = (all ?? []).filter(p => p.active && (p.id === body.replace_price_id || (months !== null && p.duration_months === months && (p.interval !== "one_time") === renews))).map(p => p.id);
  if (old.length) {
    const { error } = await db.from("billing_prices").update({ active: false }).in("id", old);
    if (error) return fail(error.message, 500);
  }
  if (body.is_popular) {
    const { error } = await db.from("billing_prices").update({ is_popular: false }).eq("plan_id", plan.id).eq("is_popular", true);
    if (error) return fail(error.message, 500);
  }

  const version = Math.max(0, ...(all ?? []).filter(p => p.interval === interval).map(p => Number(p.version))) + 1;
  const { data: saved, error } = await db.from("billing_prices").insert({
    plan_id: plan.id, amount_huf: body.amount_huf, currency: "huf", interval, interval_count: interval === "three_month" ? 3 : 1, stripe_price_id: stripePriceId, unlock_plan: unlock,
    duration_months: months, access_until: accessUntil, name: name || null, is_popular: !!body.is_popular,
    note: note || null, note_important: !!note && !!body.note_important,
    active: true, version, created_by: auth.user!.id
  }).select().single();
  if (error) {
    // A régi ár maradjon megvehető, ha az új nem mentődött el.
    if (old.length) await db.from("billing_prices").update({ active: true, deactivated_at: null }).in("id", old);
    return fail(error.message, 500);
  }
  await db.from("billing_plans").update({ status: "active", updated_at: new Date().toISOString() }).eq("id", plan.id);
  await db.from("admin_audit_log").insert({ admin_id: auth.user!.id, action: "billing_price_created", entity_type: "billing_price", entity_id: saved.id, details: { plan_id: plan.id, amount_huf: body.amount_huf, duration_months: months, access_until: accessUntil, name: name || null, is_popular: !!body.is_popular, note: note || null, renews, unlock_plan: unlock } });
  return NextResponse.json({ price: saved });
}
