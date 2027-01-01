import { NextResponse } from "next/server";
import { requireRole } from "@/lib/server/auth";
import { createAdminClient } from "@/lib/supabase/admin";
import { budapestEndOfDay } from "@/lib/budapest-date";

const fail = (error: string, status: number) => NextResponse.json({ error }, { status });

/** Határidős akció indítása: a megadott nap végén a normál ár magától visszaáll. */
export async function POST(request: Request) {
  const auth = await requireRole(["admin"]);
  if (auth.status !== 200) return fail("Admin jogosultság szükséges.", auth.status);
  const body = await request.json().catch(() => null) as { price_id?: string; amount_huf?: number; ends_on?: string } | null;
  if (!body?.price_id || !Number.isSafeInteger(body.amount_huf) || body.amount_huf! < 175) return fail("Adj meg legalább 175 Ft-os akciós árat.", 400);
  let endsAt: string;
  try { endsAt = budapestEndOfDay(body.ends_on ?? ""); } catch { return fail("Add meg az akció utolsó napját.", 400); }
  if (new Date(endsAt) <= new Date()) return fail("Az akció utolsó napja nem lehet a múltban.", 400);

  const db = createAdminClient();
  const { data: price } = await db.from("billing_prices")
    .select("id,plan_id,amount_huf,interval,access_until")
    .eq("id", body.price_id).eq("active", true).maybeSingle();
  if (!price) return fail("Ez az ár már nem aktív. Töltsd újra az oldalt.", 409);
  if (price.interval !== "one_time") return fail("Akciót csak egyszeri fizetésű csomagra lehet indítani.", 400);
  if (body.amount_huf! >= Number(price.amount_huf)) return fail("Az akciós ár legyen alacsonyabb a normál árnál.", 400);
  if (price.access_until && new Date(endsAt) > new Date(price.access_until)) return fail("Az akció nem tarthat tovább, mint a csomag hozzáférése.", 400);
  const now = new Date().toISOString();
  const closed = await db.from("price_promotions").update({ ended_at: now }).eq("price_id", price.id).is("ended_at", null);
  if (closed.error) return fail(closed.error.message, 500);
  const { data: saved, error } = await db.from("price_promotions")
    .insert({ price_id: price.id, amount_huf: body.amount_huf, starts_at: now, ends_at: endsAt, created_by: auth.user!.id })
    .select("id").single();
  if (error) return fail(error.message, 500);
  await db.from("admin_audit_log").insert({ admin_id: auth.user!.id, action: "promotion_started", entity_type: "price_promotion", entity_id: saved.id, details: { price_id: price.id, amount_huf: body.amount_huf, regular_huf: price.amount_huf, ends_at: endsAt } });
  return NextResponse.json({ ok: true });
}

export async function DELETE(request: Request) {
  const auth = await requireRole(["admin"]);
  if (auth.status !== 200) return fail("Admin jogosultság szükséges.", auth.status);
  const priceId = new URL(request.url).searchParams.get("price_id");
  if (!priceId) return fail("Árazási azonosító szükséges.", 400);
  const db = createAdminClient();
  const { data, error } = await db.from("price_promotions").update({ ended_at: new Date().toISOString() }).eq("price_id", priceId).is("ended_at", null).select("id");
  if (error) return fail(error.message, 500);
  if (data?.length) await db.from("admin_audit_log").insert({ admin_id: auth.user!.id, action: "promotion_stopped", entity_type: "price_promotion", entity_id: data[0].id, details: { price_id: priceId } });
  return NextResponse.json({ ok: true });
}
