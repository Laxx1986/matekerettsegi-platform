import Stripe from "stripe";
import { NextResponse } from "next/server";
import { requireRole } from "@/lib/server/auth";
import { createAdminClient } from "@/lib/supabase/admin";
import { parseUnlock, type UnlockPlan } from "@/lib/unlock";

/** Név, megjegyzés, kiemelés és megnyitási ütem módosítása. Az ütem az új vásárlókra vonatkozik. Az összeg nem változik, ezért az ár és a futó akció megmarad. */
export async function PATCH(request: Request, context: { params: Promise<{ id: string }> }) {
  const auth = await requireRole(["admin"]);
  if (auth.status !== 200) return NextResponse.json({ error: "Admin jogosultság szükséges." }, { status: auth.status });
  const { id } = await context.params;
  const body = await request.json().catch(() => null) as { name?: unknown; is_popular?: unknown; note?: unknown; note_important?: unknown; unlock_plan?: unknown } | null;
  const changes: { name?: string | null; is_popular?: boolean; note?: string | null; note_important?: boolean; unlock_plan?: UnlockPlan | null } = {};
  if (typeof body?.name === "string") changes.name = body.name.trim() || null;
  if (typeof body?.is_popular === "boolean") changes.is_popular = body.is_popular;
  if (typeof body?.note === "string") changes.note = body.note.trim() || null;
  if (typeof body?.note_important === "boolean") changes.note_important = body.note_important;
  if (body?.unlock_plan !== undefined) {
    const unlock = parseUnlock(body.unlock_plan);
    if (unlock === undefined) return NextResponse.json({ error: "Az ütemben egész számok lehetnek: sor legalább 1, százalék 0 és 100 között." }, { status: 400 });
    changes.unlock_plan = unlock;
  }
  if (!Object.keys(changes).length || (changes.name?.length ?? 0) > 60 || (changes.note?.length ?? 0) > 200) {
    return NextResponse.json({ error: "A név legfeljebb 60, a megjegyzés 200 karakter lehet." }, { status: 400 });
  }

  const db = createAdminClient();
  const { data: price } = await db.from("billing_prices").select("id,plan_id,name,is_popular,note,note_important,unlock_plan").eq("id", id).eq("active", true).maybeSingle();
  if (!price) return NextResponse.json({ error: "Ez az ár már nem aktív." }, { status: 404 });
  if (changes.is_popular) {
    const { error } = await db.from("billing_prices").update({ is_popular: false }).eq("plan_id", price.plan_id).eq("is_popular", true);
    if (error) return NextResponse.json({ error: error.message }, { status: 500 });
  }
  const { error } = await db.from("billing_prices").update(changes).eq("id", price.id);
  if (error) return NextResponse.json({ error: error.message }, { status: 500 });
  await db.from("admin_audit_log").insert({ admin_id: auth.user!.id, action: "billing_price_updated", entity_type: "billing_price", entity_id: price.id, details: { before: { name: price.name, is_popular: price.is_popular, note: price.note, note_important: price.note_important, unlock_plan: price.unlock_plan }, after: changes } });
  return NextResponse.json({ ok: true });
}

// Az ár nem törlődik fizikailag, mert a korábbi vásárlások hivatkozhatnak rá: inaktív lesz.
// A csomag státusza szándékosan nem változik, a meglévő hozzáférés attól függ.
export async function DELETE(_request: Request, context: { params: Promise<{ id: string }> }) {
  const auth = await requireRole(["admin"]);
  if (auth.status !== 200) return NextResponse.json({ error: "Admin jogosultság szükséges." }, { status: auth.status });
  const { id } = await context.params;

  const db = createAdminClient();
  const { data: price, error } = await db.from("billing_prices")
    .select("id,plan_id,amount_huf,interval,stripe_price_id,active")
    .eq("id", id)
    .maybeSingle();
  if (error) return NextResponse.json({ error: error.message }, { status: 500 });
  if (!price || !price.active) return NextResponse.json({ error: "Ez az ár már nem aktív." }, { status: 404 });

  if (price.stripe_price_id) {
    const secret = process.env.STRIPE_SECRET_KEY;
    if (!secret) return NextResponse.json({ error: "A Stripe titkos kulcs még nincs konfigurálva." }, { status: 503 });
    try {
      await new Stripe(secret).prices.update(price.stripe_price_id, { active: false });
    } catch (stripeError) {
      // Ha a Stripe-ban már nem létezik, az appban akkor is levehető.
      if ((stripeError as { code?: string }).code !== "resource_missing") {
        console.error("Stripe ár archiválása:", stripeError);
        return NextResponse.json({ error: "A Stripe nem fogadta el az ár archiválását, ezért semmi nem változott." }, { status: 502 });
      }
    }
  }

  const { error: updateError } = await db.from("billing_prices").update({ active: false }).eq("id", price.id);
  if (updateError) return NextResponse.json({ error: updateError.message }, { status: 500 });
  await db.from("admin_audit_log").insert({ admin_id: auth.user!.id, action: "billing_price_deactivated", entity_type: "billing_price", entity_id: price.id, details: { plan_id: price.plan_id, amount_huf: price.amount_huf, interval: price.interval, stripe_price_id: price.stripe_price_id } });
  return NextResponse.json({ ok: true });
}
