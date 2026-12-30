import { createServerClient } from "@supabase/ssr";
import { NextResponse, type NextRequest } from "next/server";
import { appOrigin } from "@/lib/server/app-origin";

// Bejelentkezés nélkül is megnyitható oldalak. Minden más oldal és API belépést kér.
const PUBLIC_PAGE_PATHS = new Set([
  "/", "/szuloknek", "/belepes", "/elfelejtett-jelszo", "/jelszo-beallitas", "/auth/callback", "/auth/confirm",
  "/elofizetes", "/feladatok", "/vizsgak", "/temakorok", "/napi-feladvany",
  "/aszf", "/adatkezeles", "/sutik", "/impresszum", "/szuloknek/rendeles", "/szuloknek/koszonjuk", "/mintafeladatok", "/szuloknek/ingyenes-anyag", "/szuloknek/ingyenes-anyag/letoltes", "/leiratkozas"
]);
const PUBLIC_API_PATHS = new Set(["/api/stripe/webhook", "/api/newsletter/brevo-webhook", "/api/billing/plans", "/api/password-check", "/api/checkout/parent", "/api/samples/check", "/api/leads", "/api/leads/download", "/api/leads/unsubscribe"]);
// Kezdő jelszóval belépve csak ezek érhetők el, amíg a felhasználó nem állít be sajátot.
const BEFORE_PASSWORD_CHANGE = new Set([
  "/jelszo-beallitas", "/api/account/password", "/api/password-check", "/auth/callback", "/auth/confirm",
  "/aszf", "/adatkezeles", "/sutik", "/impresszum"
]);

function isProtectedPath(pathname: string) {
  if (pathname.startsWith("/_next/") || pathname === "/favicon.ico") return false;
  if (PUBLIC_PAGE_PATHS.has(pathname)) return false;
  if (PUBLIC_API_PATHS.has(pathname)) return false;
  return true;
}

function loginRedirect(request: NextRequest) {
  // Az Apache mögött a kérés címe belső lehet, ezért a nyilvános cím az irányadó.
  const target = new URL("/belepes", appOrigin(request));
  target.searchParams.set("next", request.nextUrl.pathname);
  return NextResponse.redirect(target);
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
    return loginRedirect(request);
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

  if (user?.app_metadata?.must_change_password === true && !BEFORE_PASSWORD_CHANGE.has(pathname) && !pathname.startsWith("/_next/") && pathname !== "/favicon.ico") {
    if (pathname.startsWith("/api/")) {
      return NextResponse.json({ error: "Előbb állíts be saját jelszót." }, { status: 403 });
    }
    return NextResponse.redirect(new URL("/jelszo-beallitas", appOrigin(request)));
  }

  if (isProtectedPath(pathname) && !user) {
    if (pathname.startsWith("/api/")) {
      return NextResponse.json({ error: "Bejelentkezés szükséges." }, { status: 401 });
    }
    return loginRedirect(request);
  }

  return response;
}
