import { createServerClient } from "@supabase/ssr";
import { NextResponse, type NextRequest } from "next/server";

const PUBLIC_PAGE_PATHS = new Set(["/", "/belepes", "/auth/callback", "/auth/confirm", "/jelszo-beallitas", "/elofizetes", "/feladatok", "/vizsgak", "/elfelejtett-jelszo", "/aszf", "/adatkezeles", "/sutik", "/impresszum"]);
const PUBLIC_API_PATHS = new Set(["/api/stripe/webhook", "/api/newsletter/brevo-webhook"]);

function isProtectedPath(pathname: string) {
  if (pathname.startsWith("/_next/") || pathname === "/favicon.ico") return false;
  if (PUBLIC_PAGE_PATHS.has(pathname)) return false;
  if (PUBLIC_API_PATHS.has(pathname)) return false;
  return true;
}

export async function updateSession(request: NextRequest) {
  let response = NextResponse.next({ request });
  const url = process.env.NEXT_PUBLIC_SUPABASE_URL;
  const key = process.env.NEXT_PUBLIC_SUPABASE_PUBLISHABLE_KEY;
  const pathname = request.nextUrl.pathname;

  if (!url || !key) {
    if (!isProtectedPath(pathname)) return response;
    if (pathname.startsWith("/api/")) {
      return NextResponse.json({ error: "Bejelentkezés szükséges." }, { status: 503 });
    }
    const target = request.nextUrl.clone();
    target.pathname = "/belepes";
    target.searchParams.set("next", pathname);
    return NextResponse.redirect(target);
  }

  const supabase = createServerClient(url, key, {
    cookies: {
      getAll() { return request.cookies.getAll(); },
      setAll(cookiesToSet) {
        cookiesToSet.forEach(({ name, value }) => request.cookies.set(name, value));
        response = NextResponse.next({ request });
        cookiesToSet.forEach(({ name, value, options }) => response.cookies.set(name, value, options));
      }
    }
  });

  const { data: { user } } = await supabase.auth.getUser();

  if (isProtectedPath(pathname) && !user) {
    if (pathname.startsWith("/api/")) {
      return NextResponse.json({ error: "Bejelentkezés szükséges." }, { status: 401 });
    }
    const target = request.nextUrl.clone();
    target.pathname = "/belepes";
    target.searchParams.set("next", pathname);
    return NextResponse.redirect(target);
  }

  return response;
}
