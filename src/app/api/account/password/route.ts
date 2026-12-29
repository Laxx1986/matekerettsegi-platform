import { createClient } from "@supabase/supabase-js";
import { NextResponse } from "next/server";
import { getVerifiedUser } from "@/lib/server/auth";
import { createAdminClient } from "@/lib/supabase/admin";

// A kezdő jelszó kötelező cseréje. A jelzőt (app_metadata) csak a szerver tudja törölni.
export async function POST(request: Request) {
  const user = await getVerifiedUser();
  if (!user?.email) return NextResponse.json({ error: "Előbb lépj be." }, { status: 401 });
  if (user.app_metadata?.must_change_password !== true) return NextResponse.json({ error: "Nincs kötelező jelszócsere." }, { status: 409 });
  const body = await request.json().catch(() => null) as { password?: unknown } | null;
  const password = typeof body?.password === "string" ? body.password : "";
  if (password.length < 8 || password.length > 72) return NextResponse.json({ error: "A jelszó 8 és 72 karakter között lehet." }, { status: 400 });

  // Ha az új jelszóval most is be lehet lépni, akkor az a kezdő jelszó.
  const probe = createClient(process.env.NEXT_PUBLIC_SUPABASE_URL!, process.env.NEXT_PUBLIC_SUPABASE_PUBLISHABLE_KEY!, { auth: { persistSession: false, autoRefreshToken: false } });
  const same = await probe.auth.signInWithPassword({ email: user.email, password });
  if (same.data.session) return NextResponse.json({ error: "Az új jelszó nem egyezhet a kezdő jelszóval." }, { status: 400 });

  const { error } = await createAdminClient().auth.admin.updateUserById(user.id, {
    password,
    app_metadata: { must_change_password: false, welcome_pending: false }
  });
  if (error) return NextResponse.json({ error: "A jelszó mentése nem sikerült. Próbálj hosszabb, egyedi jelszót." }, { status: 400 });
  return NextResponse.json({ ok: true });
}
