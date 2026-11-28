import { createServerClient } from "@supabase/ssr";
import { NextResponse, type NextRequest } from "next/server";

const PUBLIC_PAGE_PATHS = new Set(["/", "/belepes", "/auth/callback"]);
const PUBLIC_DEMO_TASK = "/feladatok/demo-001";
const PUBLIC_API_PATHS = new Set(["/api/stripe/webhook"]);

function isProtectedPath(pathname: string) {
  if (pathname.startsWith("/_next/") || pathname === "/favicon.ico") return false;
  if (PUBLIC_PAGE_PATHS.has(pathname) || pathname === PUBLIC_DEMO_TASK) return false;
  if (PUBLIC_API_PATHS.has(pathname)) return false;
  // Private by default: task bank, topics, exams, account pages and all other APIs.
  return true;
}

export async function updateSession(request: NextRequest) {
  let response = NextResponse.next({ request });
  const url = process.env.NEXT_PUBLIC_SUPABASE_URL;
  const key = process.env.NEXT_PUBLIC_SUPABASE_PUBLISHABLE_KEY;
  const pathname = request.nextUrl.pathname;

  if (!url || !key) {
    if (!isProtectedPath(pathname)) return response;
    if (pathname.startsWith("/api/")) return NextResponse.json({ error: "Bejelentkezés szükséges." }, { status: 503 });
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
    if (pathname.startsWith("/api/")) return NextResponse.json({ error: "Bejelentkezés szükséges." }, { status: 401 });
    const target = request.nextUrl.clone();
    target.pathname = "/belepes";
    target.searchParams.set("next", pathname);
    return NextResponse.redirect(target);
  }

  if (user && !["/jelszo-csere", "/auth/callback", "/belepes"].includes(pathname)) {
    const { data: profile } = await supabase.from("profiles").select("must_change_password").eq("id", user.id).maybeSingle();
    if (profile?.must_change_password) {
      const target = request.nextUrl.clone();
      target.pathname = "/jelszo-csere";
      target.search = "";
      return NextResponse.redirect(target);
    }
  }
  return response;
}
