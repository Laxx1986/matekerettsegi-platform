"use client";

import Link from "next/link";
import { useState } from "react";
import { LEAD_CONSENT, LEAD_LEVELS, type LeadLevel } from "@/lib/lead";
import { Turnstile } from "./turnstile";

export function LeadForm({ initialLevel, siteKey }: { initialLevel: LeadLevel | ""; siteKey: string }) {
  const [level, setLevel] = useState<string>(initialLevel);
  const [email, setEmail] = useState("");
  const [lastName, setLastName] = useState("");
  const [firstName, setFirstName] = useState("");
  const [consent, setConsent] = useState(false);
  const [message, setMessage] = useState("");
  const [busy, setBusy] = useState(false);
  const [done, setDone] = useState(false);
  const [token, setToken] = useState("");
  // Egy token egyszer használható, hiba után új ellenőrzést kérünk.
  const [attempt, setAttempt] = useState(0);

  async function submit(event: React.FormEvent) {
    event.preventDefault();
    setBusy(true);
    setMessage("");
    try {
      const response = await fetch("/api/leads", { method: "POST", headers: { "Content-Type": "application/json" }, body: JSON.stringify({ email, lastName, firstName, level, consent, token }) });
      const json = await response.json();
      if (!response.ok) throw new Error(json.error ?? "Most nem sikerült.");
      // A Meta Pixel csak marketing süti hozzájárulás után létezik.
      (window as unknown as { fbq?: (...args: unknown[]) => void }).fbq?.("track", "Lead", { content_category: level });
      setDone(true);
    } catch (error) {
      setMessage(error instanceof Error ? error.message : "Most nem sikerült.");
      setToken("");
      setAttempt(value => value + 1);
    } finally {
      setBusy(false);
    }
  }

  if (done) {
    return (
      <div className="card" role="status">
        <h2 style={{ fontSize: 24, marginBottom: 10 }}>Köszönjük!</h2>
        <p style={{ lineHeight: 1.7, marginBottom: 14 }}>Küldtünk egy levelet ide: <strong>{email}</strong>. A benne lévő linkről tudod letölteni a feladatsort. Ha pár percen belül nem látod, nézd meg a spam mappát is.</p>
        <Link href="/mintafeladatok" className="btn btn-outline">Addig nézzétek meg a mintafeladatokat</Link>
      </div>
    );
  }

  return (
    <form className="card" onSubmit={submit}>
      <div className="field-wrap">
        <label className="label" htmlFor="lead-level">Mire készül a gyereked?</label>
        <select id="lead-level" className="field" required value={level} onChange={e => setLevel(e.target.value)}>
          <option value="" disabled>Válassz</option>
          {LEAD_LEVELS.map(item => <option key={item.id} value={item.id}>{item.label}</option>)}
        </select>
      </div>
      <div style={{ display: "grid", gridTemplateColumns: "1fr 1fr", gap: 10 }}>
        <div className="field-wrap">
          <label className="label" htmlFor="lead-last-name">Vezetékneved</label>
          <input id="lead-last-name" className="field" required autoComplete="family-name" maxLength={50} value={lastName} onChange={e => setLastName(e.target.value)} />
        </div>
        <div className="field-wrap">
          <label className="label" htmlFor="lead-first-name">Keresztneved</label>
          <input id="lead-first-name" className="field" required autoComplete="given-name" maxLength={50} value={firstName} onChange={e => setFirstName(e.target.value)} />
        </div>
      </div>
      <div className="field-wrap">
        <label className="label" htmlFor="lead-email">A te e-mail címed</label>
        <input id="lead-email" className="field" type="email" required autoComplete="email" maxLength={200} value={email} onChange={e => setEmail(e.target.value)} />
      </div>
      <label style={{ display: "flex", gap: 10, fontSize: 13.5, lineHeight: 1.6, margin: "6px 0 16px" }}>
        <input type="checkbox" required checked={consent} onChange={e => setConsent(e.target.checked)} style={{ marginTop: 4, flex: "0 0 auto" }} />
        <span>{LEAD_CONSENT} <Link href="/adatkezeles" style={{ textDecoration: "underline" }}>Adatkezelés</Link></span>
      </label>
      {siteKey && <Turnstile key={attempt} siteKey={siteKey} onToken={setToken} />}
      {message && <div className="callout" role="alert" style={{ marginBottom: 12 }}>{message}</div>}
      <button type="submit" className="btn btn-primary" disabled={busy || Boolean(siteKey && !token)} style={{ width: "100%" }}>{busy ? "Küldés…" : "Kérem az ingyenes anyagot"}</button>
    </form>
  );
}
