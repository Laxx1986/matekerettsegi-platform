"use client";

import Link from "next/link";
import { usePathname } from "next/navigation";
import { useEffect, useState } from "react";
import { createClient } from "@/lib/supabase/client";
import { BrandLogo } from "@/components/brand-logo";
import { getPreviousVisit } from "@/lib/last-visit";
import type { User } from "@supabase/supabase-js";

type HeaderState = {
  loading: boolean;
  email: string | null;
  fullName: string | null;
  role: string | null;
};

export function SiteHeader() {
  const [account, setAccount] = useState<HeaderState>({
    loading: true,
    email: null,
    fullName: null,
    role: null
  });
  const [logoutError, setLogoutError] = useState("");
  const [hasPackage, setHasPackage] = useState(false);
  const [hasOral, setHasOral] = useState(false);
  const [menuOpen, setMenuOpen] = useState(false);
  const pathname = usePathname();

  const current = (href: string) =>
    pathname === href || pathname.startsWith(`${href}/`) ? ("page" as const) : undefined;

  useEffect(() => {
    const supabase = createClient();
    let mounted = true;

    async function syncAccount(user: User | null) {
      if (!user) {
        if (mounted) {
          setAccount({ loading: false, email: null, fullName: null, role: null });
        }
        return;
      }

      void getPreviousVisit();

      const { data: profile } = await supabase
        .from("profiles")
        .select("role,full_name,is_active")
        .eq("id", user.id)
        .maybeSingle();

      if (!mounted) return;
      if (profile?.is_active) {
        void supabase.rpc("get_oral_topics").then(({ data }) => {
          if (mounted && Array.isArray(data) && data.length > 0) setHasOral(true);
        });
      }
      if (profile?.is_active && profile.role === "user") {
        void fetch("/api/billing/status")
          .then(res => (res.ok ? res.json() : null))
          .then(status => {
            if (!mounted || !status) return;
            const sub = status.subscription;
            const subscribed = !!sub && ["active", "trialing", "past_due"].includes(sub.status);
            setHasPackage(subscribed || (status.manual_access_grants?.length ?? 0) > 0);
          })
          .catch(() => {});
      }
      setAccount({
        loading: false,
        email: user.email ?? null,
        fullName: profile?.full_name ?? null,
        role: profile?.is_active ? profile.role : null
      });
    }

    const { data: { subscription } } = supabase.auth.onAuthStateChange((_event, session) => {
      window.setTimeout(() => {
        void syncAccount(session?.user ?? null);
      }, 0);
    });

    void supabase.auth.getSession().then(({ data: { session } }) => {
      void syncAccount(session?.user ?? null);
    });

    return () => {
      mounted = false;
      subscription.unsubscribe();
    };
  }, []);

  async function signOut() {
    setLogoutError("");
    const supabase = createClient();
    const { error } = await supabase.auth.signOut();
    if (error) {
      setLogoutError("A kijelentkezés nem sikerült.");
      return;
    }
    window.location.assign("/");
  }

  const displayName = account.fullName || account.email;

  return (
    <header className="topbar">
      <Link href="/" className="brand" aria-label="EduUp – főoldal">
        <BrandLogo />
      </Link>
      <button
        type="button"
        className="nav-toggle"
        aria-expanded={menuOpen}
        aria-controls="fo-navigacio"
        onClick={() => setMenuOpen(open => !open)}
      >
        {menuOpen ? "Bezárás" : "Menü"}
      </button>
      <nav className="nav" id="fo-navigacio" data-open={menuOpen} aria-label="Fő navigáció" onClick={event => { if ((event.target as HTMLElement).closest("a")) setMenuOpen(false); }}>
        <Link href="/mintafeladatok" aria-current={current("/mintafeladatok")}>Mintafeladatok</Link>
        <Link href="/napi-feladvany" aria-current={current("/napi-feladvany")}>Napi feladvány</Link>
        <Link href="/temakorok" aria-current={current("/temakorok")}>Témakörök</Link>
        <Link href="/feladatok" aria-current={current("/feladatok")}>Feladatbank</Link>
        <Link href="/vizsgak" aria-current={current("/vizsgak")}>Vizsgák</Link>
        {hasOral && <Link href="/szobeli" aria-current={current("/szobeli")}>Szóbeli tételek</Link>}
        {account.email && <Link href="/kesz-vizsgaim" aria-current={current("/kesz-vizsgaim")}>Kész vizsgáim</Link>}
        {account.email && account.role !== "admin" && <Link href="/eredmenyeim" aria-current={current("/eredmenyeim")}>Eredményeim</Link>}
        <Link href="/elofizetes" className={hasPackage ? "btn btn-outline" : "btn btn-primary"}>{hasPackage ? "Előfizetésem" : "Csomagok"}</Link>
        {account.loading ? (
          <span className="nav-session-muted">Fiók ellenőrzése…</span>
        ) : account.email ? (
          <>
            {account.role === "admin" && (
              <Link href="/admin" className="btn btn-admin">Admin felület</Link>
            )}
            <span className="nav-user" title={displayName ?? undefined}>
              {account.role === "admin" ? "Admin" : displayName}
            </span>
            <button type="button" className="btn btn-outline nav-logout" onClick={signOut}>Kilépés</button>
          </>
        ) : (
          <Link href="/belepes" className="btn btn-outline">Belépés / Regisztráció</Link>
        )}
      </nav>
      {logoutError && <span className="nav-error" role="status">{logoutError}</span>}
    </header>
  );
}
