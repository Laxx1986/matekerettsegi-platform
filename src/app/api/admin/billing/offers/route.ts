import { NextResponse } from "next/server";
import { requireRole } from "@/lib/server/auth";
import { loadPublicPlans } from "@/lib/server/pricing";

export const dynamic = "force-dynamic";

/** A most fizetendő árak a futó akciókkal együtt, az Árak oldalhoz. */
export async function GET() {
  const auth = await requireRole(["admin"]);
  if (auth.status !== 200) return NextResponse.json({ error: "Admin jogosultság szükséges." }, { status: auth.status });
  try {
    return NextResponse.json({ plans: await loadPublicPlans() });
  } catch (error) {
    console.error("Akciók betöltése:", error);
    return NextResponse.json({ error: "Az akciók nem tölthetők be." }, { status: 500 });
  }
}
