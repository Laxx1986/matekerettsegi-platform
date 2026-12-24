"use client";

import Link from "next/link";
import { useEffect, useState } from "react";
import { createClient } from "@/lib/supabase/client";
import { authErrorMessage } from "@/lib/auth-errors";
import { isPwnedPassword, PWNED_PASSWORD_MESSAGE } from "@/lib/pwned-password";
import { safeNextPath } from "@/lib/safe-redirect";
import { SiteHeader } from "@/components/site-header";
import { SiteFooter } from "@/components/site-footer";


const NEWSLETTER_CONSENT_TEXT = "Kérek hírlevelet e-mailben a platform újdonságairól és gyakorlási tippekről. Bármikor leiratkozhatok a levelek alján lévő linkkel.";

export default function LoginPage() {
  const [mode, setMode] = useState<"login" | "register">("login");
  const [email, setEmail] = useState("");
  const [password, setPassword] = useState("");
  const [message, setMessage] = useState("");
  const [busy, setBusy] = useState(false);
  const [accepted, setAccepted] = useState(false);
  const [newsletter, setNewsletter] = useState(false);

  useEffect(() => {
    const params = new URLSearchParams(window.location.search);
    if (params.get("mod") === "regisztracio") setMode("register");
    if (params.get("auth_error")) {
      setMessage("A megerősítő vagy meghívó hivatkozás nem érvényes, vagy már felhasználták. Ha új fiókot hoztál létre, kérj új levelet; ha elfelejtetted a jelszavad, használd az Elfelejtett jelszó linket.");
    }
  }, []);

  const register = mode === "register";

  function switchMode(next: "login" | "register") {
    setMode(next);
    setMessage("");
  }

  async function signIn() {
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

        const next = new URLSearchParams(window.location.search).get("next");
        window.location.href = next ? safeNextPath(next) : profile?.role === "admin" && profile.is_active ? "/admin" : "/";
      } else {
        window.location.href = "/";
      }
    } catch (err) {
      setMessage(authErrorMessage(err, "Nem sikerült bejelentkezni. Próbáld újra később."));
    } finally {
      setBusy(false);
    }
  }

  async function signUp() {
    setMessage("");
    if (!accepted) {
      setMessage("A regisztrációhoz fogadd el az ÁSZF-et és az adatkezelési tájékoztatót.");
      return;
    }
    if (password.length < 8) {
      setMessage("A jelszónak legalább 8 karakter hosszúnak kell lennie.");
      return;
    }
    setBusy(true);
    try {
      if (await isPwnedPassword(password)) {
        setMessage(PWNED_PASSWORD_MESSAGE);
        return;
      }
      const supabase = createClient();
      const { error } = await supabase.auth.signUp({
        email,
        password,
        options: {
          emailRedirectTo: `${window.location.origin}/auth/callback`,
          data: newsletter ? { newsletter_opt_in: true, newsletter_consent_text: NEWSLETTER_CONSENT_TEXT } : {}
        }
      });
      if (error) throw error;
      setMessage("Ha az e-mail cím érvényes, küldtünk egy megerősítő levelet.");
    } catch (err) {
      setMessage(authErrorMessage(err, "A regisztráció nem sikerült. Próbáld újra később."));
    } finally {
      setBusy(false);
    }
  }

  return (
    <div className="shell">
      <SiteHeader />
      <main className="container" style={{ maxWidth: 600, paddingBottom: 45 }}>
        <section className="card auth-card panel-glow">
          <div className="eyebrow">Felhasználói fiók</div>
          <div className="auth-tabs" role="group" aria-label="Belépés vagy regisztráció">
            <button type="button" className={`btn ${register ? "btn-outline" : "btn-primary"}`} aria-pressed={!register} onClick={() => switchMode("login")}>Belépés</button>
            <button type="button" className={`btn ${register ? "btn-primary" : "btn-outline"}`} aria-pressed={register} onClick={() => switchMode("register")}>Regisztráció</button>
          </div>
          <h1 style={{ fontSize: 38, marginTop: 18 }}>{register ? "Hozd létre a fiókodat." : "Folytasd a felkészülést."}</h1>
          <p className="muted" style={{ lineHeight: 1.75, fontSize: 14 }}>
            {register
              ? "Add meg az e-mail címedet és egy jelszót. A megerősítő levélben lévő linkkel tudod aktiválni a fiókot."
              : "Jelentkezz be a feladatbank, a témakörök és a vizsgaszimuláció eléréséhez."}
          </p>
          <form
            onSubmit={event => { event.preventDefault(); void (register ? signUp() : signIn()); }}
            className="field-wrap"
            style={{ marginTop: 25 }}
          >
            <label className="label" htmlFor="email">E-mail cím</label>
            <input id="email" className="field" type="email" autoComplete="email" required value={email} onChange={e => setEmail(e.target.value)} placeholder="nev@email.hu" />
            <label className="label" htmlFor="password" style={{ marginTop: 8 }}>Jelszó</label>
            <input id="password" className="field" type="password" autoComplete={register ? "new-password" : "current-password"} required minLength={register ? 8 : undefined} value={password} onChange={e => setPassword(e.target.value)} placeholder={register ? "Legalább 8 karakter" : "A jelszavad"} />
            {!register && (
              <div style={{ textAlign: "right" }}>
                <Link href="/elfelejtett-jelszo" className="small" style={{ color: "var(--brand)", fontWeight: 800 }}>Elfelejtett jelszó</Link>
              </div>
            )}
            {register && (
              <>
                <label className="small muted" style={{ display: "flex", gap: 8, alignItems: "flex-start", lineHeight: 1.6, marginTop: 6 }}>
                  <input type="checkbox" checked={accepted} onChange={e => setAccepted(e.target.checked)} style={{ marginTop: 3 }} />
                  <span>
                    Elfogadom az <Link href="/aszf" target="_blank" style={{ color: "var(--brand)" }}>ÁSZF</Link>-et, megismertem az <Link href="/adatkezeles" target="_blank" style={{ color: "var(--brand)" }}>adatkezelési tájékoztatót</Link>, és elmúltam 16 éves, vagy a szülőm, gondviselőm hozzájárult a regisztrációhoz.
                  </span>
                </label>
                <label className="small muted" style={{ display: "flex", gap: 8, alignItems: "flex-start", lineHeight: 1.6 }}>
                  <input type="checkbox" checked={newsletter} onChange={e => setNewsletter(e.target.checked)} style={{ marginTop: 3 }} />
                  <span>Nem kötelező: {NEWSLETTER_CONSENT_TEXT}</span>
                </label>
              </>
            )}
            <button className="btn btn-primary" disabled={busy} type="submit" style={{ marginTop: 12 }}>
              {busy ? "Folyamatban…" : register ? "Fiók létrehozása" : "Bejelentkezés"}
            </button>
          </form>
          {message && <div className="callout" style={{ marginTop: 16 }}>{message}</div>}
          <div className="row" style={{ borderTop: "1px solid var(--line)", marginTop: 23, paddingTop: 18 }}>
            <span className="muted small">Még nincs hozzáférésed?</span>
            <Link href="/elofizetes" className="small" style={{ color: "var(--brand)", fontWeight: 800 }}>Csomagok megtekintése →</Link>
          </div>
        </section>
      </main>
      <SiteFooter />
    </div>
  );
}
