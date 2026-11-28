import Stripe from "stripe";
import { NextResponse } from "next/server";
import { requireRole } from "@/lib/server/auth";
import { createAdminClient } from "@/lib/supabase/admin";

export async function POST(request: Request) {
  const auth = await requireRole(["student"]);
  if (auth.status !== 200) return NextResponse.json({ error: "Aktív tanulói fiók és bejelentkezés szükséges." }, { status: auth.status });
  const user = auth.user!;
  const secret = process.env.STRIPE_SECRET_KEY;
  if (!secret) return NextResponse.json({ error: "Stripe még nincs konfigurálva." }, { status: 503 });
  const db = createAdminClient();
  const { data } = await db.from("subscriptions").select("stripe_customer_id").eq("user_id", user.id).maybeSingle();
  if (!data?.stripe_customer_id) return NextResponse.json({ error: "Nincs Stripe ügyfélfiók." }, { status: 404 });
  const stripe = new Stripe(secret);
  const origin = process.env.NEXT_PUBLIC_APP_URL ?? new URL(request.url).origin;
  const portal = await stripe.billingPortal.sessions.create({ customer: data.stripe_customer_id, return_url: `${origin}/elofizetes` });
  return NextResponse.json({ url: portal.url });
}
