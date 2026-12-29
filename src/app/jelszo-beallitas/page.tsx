"use client";

import { useState } from "react";
import { useRouter } from "next/navigation";
import { createClient } from "@/lib/supabase/client";
import { authErrorMessage } from "@/lib/auth-errors";
import { isPwnedPassword, PWNED_PASSWORD_MESSAGE } from "@/lib/pwned-password";
import { SiteHeader } from "@/components/site-header";
import { SiteFooter } from "@/components/site-footer";

export default function SetPasswordPage() {
  const router = useRouter();
  const [password, setPassword] = useState("");
  const [confirmPassword, setConfirmPassword] = useState("");
  const [message, setMessage] = useState("");
  const [busy, setBusy] = useState(false);

  async function savePassword(event: React.FormEvent<HTMLFormElement>) {
    event.preventDefault();
    setMessage("");
    if (password.length < 8) {
      setMessage("A jelszónak legalább 8 karakter hosszúnak kell lennie.");
      return;
    }
    if (password !== confirmPassword) {
      setMessage("A két jelszó nem egyezik.");
      return;
    }

    setBusy(true);
    try {
      if (await isPwnedPassword(password)) throw new Error(PWNED_PASSWORD_MESSAGE);
      const supabase = createClient();
      const { data: { user }, error: userError } = await supabase.auth.getUser();
      if (userError || !user) {
        throw new Error("A hivatkozás már nem érvényes, vagy lejárt. Kérj új levelet az Elfelejtett jelszó oldalon, vagy új meghívót az adminisztrátortól.");
      }
      if (user.app_metadata?.must_change_password === true) {
        const response = await fetch("/api/account/password", { method: "POST", headers: { "Content-Type": "application/json" }, body: JSON.stringify({ password }) });
        const json = await response.json();
        if (!response.ok) throw new Error(json.error ?? "A jelszó mentése nem sikerült.");
        // Friss munkamenet az új jelszóval.
        const signedIn = await supabase.auth.signInWithPassword({ email: user.email!, password });
        // Teljes betöltés, mert az útválasztó még a jelszócsere előtti átirányítást tárolhatja.
        window.location.assign(signedIn.error ? "/belepes" : "/");
        return;
      } else {
        const { error } = await supabase.auth.updateUser({ password });
        if (error) throw new Error(authErrorMessage(error, "A jelszó mentése nem sikerült."));
      }
      router.replace("/");
      router.refresh();
    } catch (error) {
      setMessage(error instanceof Error ? error.message : "A jelszó mentése nem sikerült.");
    } finally {
      setBusy(false);
    }
  }

  return (
    <div className="shell">
      <SiteHeader />
      <main className="container" style={{ maxWidth: 600, paddingBottom: 45 }}>
        <section className="card auth-card panel-glow">
          <div className="eyebrow">Fiók</div>
          <h1 style={{ fontSize: 36, marginTop: 10 }}>Állítsd be az új jelszavadat</h1>
          <p className="muted" style={{ lineHeight: 1.75, fontSize: 14 }}>
            Adj meg egy saját jelszót. Első belépéskor ez kötelező, utána már ezzel tudsz bejelentkezni.
          </p>
          <form onSubmit={savePassword} className="field-wrap" style={{ marginTop: 24 }}>
            <label className="label" htmlFor="password">Új jelszó</label>
            <input id="password" className="field" type="password" minLength={8} autoComplete="new-password" required value={password} onChange={event => setPassword(event.target.value)} placeholder="Legalább 8 karakter" />
            <label className="label" htmlFor="confirm-password" style={{ marginTop: 8 }}>Jelszó megerősítése</label>
            <input id="confirm-password" className="field" type="password" minLength={8} autoComplete="new-password" required value={confirmPassword} onChange={event => setConfirmPassword(event.target.value)} placeholder="Írd be újra a jelszót" />
            <button className="btn btn-primary" type="submit" disabled={busy} style={{ marginTop: 14 }}>
              {busy ? "Mentés…" : "Jelszó mentése"}
            </button>
          </form>
          {message && <div className="callout" role="alert" style={{ marginTop: 16 }}>{message}</div>}
        </section>
      </main>
      <SiteFooter />
    </div>
  );
}
