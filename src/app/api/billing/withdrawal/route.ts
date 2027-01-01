import { NextResponse } from "next/server";
import { LEGAL } from "@/lib/legal-config";
import { getVerifiedUser } from "@/lib/server/auth";
import { sendMail } from "@/lib/server/mail";
import { allowRequest } from "@/lib/server/rate-limit";
import { userWithdrawals } from "@/lib/server/withdrawal";
import { createAdminClient } from "@/lib/supabase/admin";

const PLAN: Record<string, string> = { felveteli: "8. osztályos felvételi", kozep: "középszintű érettségi", emelt: "emelt szintű érettségi" };
const stamp = (value: Date) => new Intl.DateTimeFormat("hu-HU", { timeZone: "Europe/Budapest", dateStyle: "long", timeStyle: "short" }).format(value);

export async function GET() {
  const user = await getVerifiedUser();
  if (!user) return NextResponse.json({ error: "Bejelentkezés szükséges." }, { status: 401 });
  try {
    const items = await userWithdrawals(createAdminClient(), user.id);
    return NextResponse.json({ email: user.email, items }, { headers: { "cache-control": "no-store" } });
  } catch (error) {
    console.error("Elállás lekérdezése:", error);
    return NextResponse.json({ error: "A vásárlások most nem tölthetők be." }, { status: 500 });
  }
}

export async function POST(request: Request) {
  const user = await getVerifiedUser();
  if (!user?.email) return NextResponse.json({ error: "Bejelentkezés szükséges." }, { status: 401 });
  if (!allowRequest(`elallas:${user.id}`, 5, 3_600_000)) return NextResponse.json({ error: `Túl sok próbálkozás. Írj ide: ${LEGAL.email}` }, { status: 429 });
  const body = await request.json().catch(() => null);
  const name = String(body?.name ?? "").replace(/\s+/g, " ").trim().slice(0, 120);
  if (!name) return NextResponse.json({ error: "Add meg a neved." }, { status: 400 });
  try {
    const item = (await userWithdrawals(createAdminClient(), user.id)).find(entry => entry.id === body?.paymentId);
    if (!item) return NextResponse.json({ error: `Ehhez a vásárláshoz itt nem indítható elállás. Írj ide: ${LEGAL.email}` }, { status: 409 });
    const sentAt = stamp(new Date());
    const statement = `Alulírott ${name} elállok az alábbi szerződéstől.\n\nSzolgáltatás: EduUp hozzáférés, ${PLAN[item.plan_code ?? ""] ?? item.plan_code ?? "csomag"}\nÖsszeg: ${item.amount_huf} Ft\nVásárlás ideje: ${stamp(new Date(item.paid_at))}\nFiók e-mail címe: ${user.email}\nBeküldve: ${sentAt}`;
    // Előbb a szolgáltató kapja meg a nyilatkozatot, utána megy a vevőnek a visszaigazolás.
    await sendMail(LEGAL.email, `Elállás: ${user.email}`, `${statement}\n\nTeendő: visszatérítés a Stripe-ban az arányos díj levonásával, 14 napon belül, majd a hozzáférés lezárása.`);
    await sendMail(user.email, "Megkaptuk az elállási nyilatkozatodat", `Szia!\n\nMegkaptuk a nyilatkozatodat:\n\n${statement}\n\nA visszajáró összeget 14 napon belül térítjük vissza a vásárláskor használt fizetési módra. Az addig eltelt időre arányos díj jár, ahogy az ÁSZF 6. pontja írja.\n\nKérdés esetén: ${LEGAL.email}\n\nEduUp`);
    return NextResponse.json({ ok: true, sentAt });
  } catch (error) {
    console.error("Elállás beküldése:", error);
    return NextResponse.json({ error: `A beküldés nem sikerült. Küldd el e-mailben ide: ${LEGAL.email}` }, { status: 502 });
  }
}
