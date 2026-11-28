import { NextResponse, type NextRequest } from "next/server";
import { createClient } from "@/lib/supabase/server";

export async function GET(request: NextRequest) {
  const { searchParams, origin } = new URL(request.url);
  const code = searchParams.get("code");
  const supabase = await createClient();
  if (code) await supabase.auth.exchangeCodeForSession(code);
  const { data: { user } } = await supabase.auth.getUser();
  if (user) {
    const { data: profile } = await supabase.from("profiles").select("role,must_change_password,is_active,teacher_access_expires_at").eq("id",user.id).maybeSingle();
    if (profile?.must_change_password) return NextResponse.redirect(`${origin}/jelszo-csere`);
    if (profile?.role === "teacher") return NextResponse.redirect(`${origin}/tanar`);
    if (profile?.role === "admin") return NextResponse.redirect(`${origin}/admin`);
  }
  const next = searchParams.get("next");
  const safeNext = next?.startsWith("/") && !next.startsWith("//") ? next : "/";
  return NextResponse.redirect(`${origin}${safeNext}`);
}
