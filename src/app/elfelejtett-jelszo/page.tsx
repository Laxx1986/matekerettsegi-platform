"use client";

import Link from "next/link";
import { useState } from "react";
import { createClient } from "@/lib/supabase/client";
import { authErrorMessage } from "@/lib/auth-errors";
import { SiteHeader } from "@/components/site-header";
import { SiteFooter } from "@/components/site-footer";

export default function ForgotPasswordPage() {
  const [email, setEmail] = useState("");
  const [message, setMessage] = useState("");
  const [busy, setBusy] = useState(false);

  async function sendReset(event: React.FormEvent<HTMLFormElement>) {
    event.preventDefault();
    setMessage("");
    setBusy(true);
    try {
      const supabase = createClient();
      const { error } = await supabase.auth.resetPasswordForEmail(email.trim(), {
        redirectTo: `${window.location.origin}/auth/callback?next=/jelszo-beallitas`
      });
      if (error) throw error;
      setMessage("Ha ehhez az e-mail címhez tartozik fiók, küldtünk egy levelet az új jelszó beállításához. Nézd meg a spam mappát is.");
    } catch (error) {
      setMessage(authErrorMessage(error, "A levél küldése nem sikerült. Próbáld újra később."));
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
          <h1 style={{ fontSize: 36, marginTop: 10 }}>Elfelejtett jelszó</h1>
          <p className="muted" style={{ lineHeight: 1.75, fontSize: 14 }}>
            Add meg a regisztrált e-mail címedet, és küldünk egy hivatkozást, amellyel új jelszót állíthatsz be.
          </p>
          <form onSubmit={sendReset} className="field-wrap" style={{ marginTop: 24 }}>
            <label className="label" htmlFor="email">E-mail cím</label>
            <input id="email" className="field" type="email" required autoComplete="email" value={email} onChange={event => setEmail(event.target.value)} placeholder="nev@email.hu" />
            <button className="btn btn-primary" type="submit" disabled={busy} style={{ marginTop: 14 }}>
              {busy ? "Küldés…" : "Levél küldése"}
            </button>
          </form>
          {message && <div className="callout" role="status" style={{ marginTop: 16 }}>{message}</div>}
          <div className="row" style={{ borderTop: "1px solid var(--line)", marginTop: 23, paddingTop: 18 }}>
            <Link href="/belepes" className="small" style={{ color: "var(--brand)", fontWeight: 800 }}>← Vissza a belépéshez</Link>
          </div>
        </section>
      </main>
      <SiteFooter />
    </div>
  );
}
