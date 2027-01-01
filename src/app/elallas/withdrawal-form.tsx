"use client";

import { useEffect, useState, type FormEvent } from "react";
import { LEGAL } from "@/lib/legal-config";

type Item = { id: string; plan_code: string | null; amount_huf: number; paid_at: string; deadline: string };
const PLAN: Record<string, string> = { felveteli: "8. osztályos felvételi", kozep: "Középszintű érettségi", emelt: "Emelt szintű érettségi" };
const day = (value: string) => new Intl.DateTimeFormat("hu-HU", { timeZone: "Europe/Budapest", dateStyle: "long" }).format(new Date(value));

export function WithdrawalForm() {
  const [items, setItems] = useState<Item[] | null>(null);
  const [selected, setSelected] = useState("");
  const [name, setName] = useState("");
  const [busy, setBusy] = useState(false);
  const [message, setMessage] = useState("");
  const [done, setDone] = useState("");

  useEffect(() => {
    void fetch("/api/billing/withdrawal")
      .then(async response => {
        const json = await response.json();
        if (!response.ok) throw new Error(json.error);
        setItems(json.items);
        setSelected(json.items[0]?.id ?? "");
      })
      .catch(() => setMessage(`A vásárlások most nem tölthetők be. Az elállást elküldheted ide is: ${LEGAL.email}`));
  }, []);

  async function submit(event: FormEvent) {
    event.preventDefault();
    setBusy(true);
    setMessage("");
    try {
      const response = await fetch("/api/billing/withdrawal", {
        method: "POST",
        headers: { "content-type": "application/json" },
        body: JSON.stringify({ paymentId: selected, name })
      });
      const json = await response.json();
      if (!response.ok) throw new Error(json.error);
      setDone(json.sentAt);
    } catch (error) {
      setMessage(error instanceof Error ? error.message : "A beküldés nem sikerült.");
    } finally {
      setBusy(false);
    }
  }

  if (done) return <div className="callout" role="status">Megkaptuk a nyilatkozatodat ({done}). A visszaigazolást e-mailben is elküldtük.</div>;
  if (!items) return message ? <div className="callout" role="alert">{message}</div> : <p className="muted">Betöltés…</p>;
  if (!items.length) return <p>Nincs olyan vásárlásod, amelytől itt el tudnál állni. Kérdés esetén írj ide: {LEGAL.email}</p>;

  return (
    <form onSubmit={submit} style={{ display: "grid", gap: 14, maxWidth: 460 }}>
      {items.map(item => (
        <label key={item.id} style={{ display: "flex", gap: 10, alignItems: "flex-start" }}>
          <input type="radio" name="vasarlas" checked={selected === item.id} onChange={() => setSelected(item.id)} />
          <span>
            <strong>{PLAN[item.plan_code ?? ""] ?? "Csomag"}, {item.amount_huf} Ft</strong><br />
            Vásárlás: {day(item.paid_at)}<br />
            Elállni eddig lehet: {day(`${item.deadline}T12:00:00Z`)}
          </span>
        </label>
      ))}
      <label style={{ display: "grid", gap: 6 }}>
        Neved
        <input value={name} onChange={event => setName(event.target.value)} required maxLength={120} autoComplete="name" style={{ padding: "10px 12px", borderRadius: 10, border: "1px solid var(--line)", background: "transparent", color: "inherit", font: "inherit" }} />
      </label>
      {message && <div className="callout" role="alert">{message}</div>}
      <button type="submit" className="btn btn-primary" disabled={busy}>{busy ? "Küldés…" : "Elállás megerősítése"}</button>
    </form>
  );
}
