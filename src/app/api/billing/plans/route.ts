import { NextResponse } from "next/server";
import { loadPublicPlans } from "@/lib/server/pricing";

export const dynamic = "force-dynamic";

export async function GET() {
  try {
    return NextResponse.json({ plans: await loadPublicPlans() });
  } catch (error) {
    console.error("Csomagok betöltése:", error);
    return NextResponse.json({ error: "A csomagok most nem tölthetők be." }, { status: 500 });
  }
}
