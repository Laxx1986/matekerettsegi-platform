import { NextResponse, type NextRequest } from "next/server";
import { createClient } from "@/lib/supabase/server";
import { safeNextPath } from "@/lib/safe-redirect";

export async function GET(request: NextRequest) {
  const { searchParams, origin: requestOrigin } = new URL(request.url);
  // Az Apache mögött a kérés címe belső lehet, ezért a nyilvános cím az irányadó.
  const origin = process.env.NEXT_PUBLIC_APP_URL ?? requestOrigin;
  const code = searchParams.get("code");
  const supabase = await createClient();

  if (code) {
    const { error } = await supabase.auth.exchangeCodeForSession(code);
    if (error) {
      const target = new URL("/belepes", origin);
      target.searchParams.set("auth_error", "invite");
      return NextResponse.redirect(target);
    }
  }

  const { data: { user } } = await supabase.auth.getUser();
  if (user) {
    const { data: profile } = await supabase
      .from("profiles")
      .select("role,is_active")
      .eq("id", user.id)
      .maybeSingle();

    if (profile?.role === "admin" && profile.is_active) {
      return NextResponse.redirect(new URL("/admin", origin));
    }
  }

  const safeNext = safeNextPath(searchParams.get("next"));
  return NextResponse.redirect(new URL(safeNext, origin));
}
