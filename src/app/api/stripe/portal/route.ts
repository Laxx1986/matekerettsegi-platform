import Stripe from "stripe";
import { NextResponse } from "next/server";
import { requireRole } from "@/lib/server/auth";
import { createAdminClient } from "@/lib/supabase/admin";
import { appOrigin } from "@/lib/server/app-origin";

export async function POST(request: Request) {
  const auth = await requireRole(["user"]);
  if (auth.status !== 200) {
    return NextResponse.json({ error: "Aktív felhasználói fiók és bejelentkezés szükséges." }, { status: auth.status });
  }

  const secret = process.env.STRIPE_SECRET_KEY;
  if (!secret) return NextResponse.json({ error: "Stripe még nincs konfigurálva." }, { status: 503 });

  const db = createAdminClient();
  const { data } = await db.from("subscriptions")
    .select("stripe_customer_id")
    .eq("user_id", auth.user!.id)
    .maybeSingle();

  if (!data?.stripe_customer_id) {
    return NextResponse.json({ error: "Ehhez a fiókhoz nincs Stripe-előfizetés." }, { status: 404 });
  }

  const stripe = new Stripe(secret);
  const origin = appOrigin(request);
  const portal = await stripe.billingPortal.sessions.create({
    customer: data.stripe_customer_id,
    return_url: `${origin}/elofizetes`
  });

  return NextResponse.json({ url: portal.url });
}
