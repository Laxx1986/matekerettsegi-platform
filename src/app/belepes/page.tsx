"use client";

import Link from "next/link";
import { useState } from "react";
import { createClient } from "@/lib/supabase/client";
import { SiteHeader } from "@/components/site-header";
import { SiteFooter } from "@/components/site-footer";

export default function LoginPage() {
  const [email, setEmail] = useState("");
  const [password, setPassword] = useState("");
  const [message, setMessage] = useState("");
  const [busy, setBusy] = useState(false);

  async function signIn(e: React.FormEvent) {
    e.preventDefault();
    setMessage("");
    setBusy(true);
    try {
      const supabase = createClient();
      const { error } = await supabase.auth.signInWithPassword({ email, password });
      if (error) throw error;

      const { data: { user } } = await supabase.auth.getUser();
      if (user) {
        const { data: profile } = await supabase
          .from("profiles")
          .select("role,is_active")
          .eq("id", user.id)
          .maybeSingle();

        window.location.href = profile?.role === "admin" && profile.is_active ? "/admin" : "/";
      } else {
        window.location.href = "/";
      }
    } catch (err) {
      setMessage(err instanceof Error ? err.message : "Nem sikerült bejelentkezni. Ellenőrizd a Supabase beállításait.");
    } finally {
      setBusy(false);
    }
  }

  async function signUp() {
    setMessage("");
    setBusy(true);
    try {
      const supabase = createClient();
      const { error } = await supabase.auth.signUp({
        email,
        password,
        options: { emailRedirectTo: `${window.location.origin}/auth/callback` }
      });
      if (error) throw error;
      setMessage("Ha az e-mail cím érvényes, küldtünk egy megerősítő levelet.");
    } catch (err) {
      setMessage(err instanceof Error ? err.message : "A regisztráció nem sikerült.");
    } finally {
      setBusy(false);
    }
  }

  return (
    <div className="shell">
      <SiteHeader />
      <main className="container" style={{ maxWidth: 600, paddingBottom: 45 }}>
        <section className="card auth-card panel-glow">
          <div className="eyebrow">Személyes tanulói felület</div>
          <h1 style={{ fontSize: 38, marginTop: 10 }}>Folytasd a felkészülést.</h1>
          <p className="muted" style={{ lineHeight: 1.75, fontSize: 14 }}>
            Jelentkezz be a feladatbank, a témakörök és a vizsgaszimuláció eléréséhez.
            Még nincs fiókod? Ugyanitt néhány adat megadásával regisztrálhatsz.
          </p>
          <form onSubmit={signIn} className="field-wrap" style={{ marginTop: 25 }}>
            <label className="label" htmlFor="email">E-mail cím</label>
            <input id="email" className="field" type="email" required value={email} onChange={e => setEmail(e.target.value)} placeholder="nev@email.hu" />
            <label className="label" htmlFor="password" style={{ marginTop: 8 }}>Jelszó</label>
            <input id="password" className="field" type="password" required minLength={8} value={password} onChange={e => setPassword(e.target.value)} placeholder="Legalább 8 karakter" />
            <button className="btn btn-primary" disabled={busy} type="submit" style={{ marginTop: 12 }}>
              {busy ? "Folyamatban…" : "Bejelentkezés"}
            </button>
            <button className="btn btn-outline" disabled={busy} type="button" onClick={signUp}>Új fiók létrehozása</button>
          </form>
          {message && <div className="callout" style={{ marginTop: 16 }}>{message}</div>}
          <div className="row" style={{ borderTop: "1px solid var(--line)", marginTop: 23, paddingTop: 18 }}>
            <span className="muted small">Előbb kipróbálnád?</span>
            <Link href="/feladatok/demo-001" className="small" style={{ color: "var(--brand)", fontWeight: 800 }}>Mintafeladat megnyitása →</Link>
          </div>
        </section>
      </main>
      <SiteFooter />
    </div>
  );
}
