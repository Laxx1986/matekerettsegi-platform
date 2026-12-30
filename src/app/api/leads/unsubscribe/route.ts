import { NextResponse } from "next/server";
import { createAdminClient } from "@/lib/supabase/admin";
import { appOrigin } from "@/lib/server/app-origin";
import { readUnsubscribeToken } from "@/lib/server/lead-token";

// Az oldal gombja és a levelezők egykattintásos leiratkozása is ide küld. Csak POST, hogy linkellenőrző ne iratkoztasson le.
export async function POST(request: Request) {
  const form = await request.formData().catch(() => null);
  const fromPage = Boolean(form?.get("t"));
  const token = String(form?.get("t") ?? new URL(request.url).searchParams.get("t") ?? "");
  const email = readUnsubscribeToken(token, process.env.SUPABASE_SERVICE_ROLE_KEY!);
  if (!email) return NextResponse.json({ error: "A leiratkozó link hibás." }, { status: 400 });

  const now = new Date().toISOString();
  const { error } = await createAdminClient().from("newsletter_subscribers")
    .update({ status: "unsubscribed", unsubscribed_at: now, updated_at: now })
    .eq("email", email).in("status", ["pending", "subscribed"]);
  if (error) {
    console.error("Leiratkozás:", error.message);
    return NextResponse.json({ error: "Most nem sikerült, próbáld újra később." }, { status: 500 });
  }
  return fromPage ? NextResponse.redirect(new URL("/leiratkozas?kesz=1", appOrigin(request)), 303) : NextResponse.json({ ok: true });
}
