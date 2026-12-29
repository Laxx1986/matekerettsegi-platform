"use client";

import Link from "next/link";
import { useCallback, useEffect, useState } from "react";
import { SiteHeader } from "@/components/site-header";
import { SiteFooter } from "@/components/site-footer";
import { AdminTabs } from "@/components/admin-tabs";

type Row = {
  id: string; name: string; email: string; plan: string; state: string; stateLabel: string; amount: number | null;
  registeredAt: string; renewsAt: string | null; endsAt: string | null; lastSeenAt: string | null; stripeCustomerId: string | null;
};

const day = (value: string | null) => (value ? new Intl.DateTimeFormat("en-CA", { timeZone: "Europe/Budapest" }).format(new Date(value)) : "");
const EMPTY = { search: "", plan: "", state: "", regMonth: "", regDay: "", renewMonth: "", renewDay: "", inactive: "" };

function exportCsv(rows: Row[]) {
  const head = ["Ügyfél", "E-mail", "Csomag", "Státusz", "Összeg (Ft)", "Regisztrált", "Megújul", "Lejár", "Utolsó belépés"];
  const cell = (value: string | number | null) => {
    const text = String(value ?? "");
    // A táblázatkezelő ne értelmezze képletnek a felhasználótól származó szöveget.
    return `"${(/^[=+\-@\t\r]/.test(text) ? `'${text}` : text).replaceAll('"', '""')}"`;
  };
  const lines = rows.map(r => [r.name, r.email, r.plan, r.stateLabel, r.amount, day(r.registeredAt), day(r.renewsAt), day(r.endsAt), day(r.lastSeenAt)].map(cell).join(";"));
  const blob = new Blob(["﻿" + [head.map(cell).join(";"), ...lines].join("\r\n")], { type: "text/csv;charset=utf-8" });
  const link = document.createElement("a");
  link.href = URL.createObjectURL(blob);
  link.download = `eduup-ugyfelek-${day(new Date().toISOString())}.csv`;
  link.click();
  URL.revokeObjectURL(link.href);
}

export default function AdminCrmPage() {
  const [rows, setRows] = useState<Row[] | null>(null);
  const [error, setError] = useState("");
  const [filters, setFilters] = useState(EMPTY);
  const [now] = useState(() => Date.now());

  const load = useCallback(async () => {
    try {
      const response = await fetch("/api/admin/crm");
      const json = await response.json();
      if (!response.ok) throw new Error(json.error ?? "Betöltési hiba.");
      setRows(json.rows);
      setError("");
    } catch (err) {
      setError(err instanceof Error ? err.message : "Betöltési hiba.");
    }
  }, []);

  useEffect(() => {
    const timer = window.setTimeout(() => void load(), 0);
    return () => window.clearTimeout(timer);
  }, [load]);

  const set = (key: keyof typeof EMPTY) => (e: React.ChangeEvent<HTMLInputElement | HTMLSelectElement>) => setFilters({ ...filters, [key]: e.target.value });
  const needle = filters.search.trim().toLocaleLowerCase("hu-HU");
  const shown = (rows ?? []).filter(r =>
    (!needle || `${r.name} ${r.email}`.toLocaleLowerCase("hu-HU").includes(needle))
    && (!filters.plan || r.plan.split(", ").includes(filters.plan))
    && (!filters.state || r.stateLabel === filters.state)
    && (!filters.regMonth || day(r.registeredAt).startsWith(filters.regMonth))
    && (!filters.regDay || day(r.registeredAt) === filters.regDay)
    && (!filters.renewMonth || day(r.renewsAt).startsWith(filters.renewMonth))
    && (!filters.renewDay || day(r.renewsAt) === filters.renewDay)
    && (!filters.inactive || !r.lastSeenAt || now - Date.parse(r.lastSeenAt) > Number(filters.inactive) * 86_400_000));
  const plans = [...new Set((rows ?? []).flatMap(r => (r.plan ? r.plan.split(", ") : [])))].sort();
  const states = [...new Set((rows ?? []).map(r => r.stateLabel))].sort();
  const paying = shown.filter(r => r.state === "active" || r.state === "cancelling");
  const total = paying.reduce((sum, r) => sum + (r.amount ?? 0), 0);

  return (
    <div className="shell">
      <SiteHeader />
      <main className="container" style={{ paddingTop: 32, paddingBottom: 48 }}>
        <AdminTabs />
        <h1 style={{ fontSize: 34 }}>CRM: ügyfelek</h1>
        <p className="lead">{rows ? `${shown.length} találat · aktív fizető ${paying.length} · csomagérték ${total.toLocaleString("hu-HU")} Ft` : "Betöltés…"}</p>
        {error && <div className="callout">{error}</div>}
        <div className="admin-filters">
          <button type="button" className="btn btn-outline" onClick={() => void load()}>Frissítés</button>
          <button type="button" className="btn btn-primary" disabled={!shown.length} onClick={() => exportCsv(shown)}>Excel export (CSV)</button>
        </div>
        <details className="card" style={{ marginTop: 16 }}>
          <summary>Mit jelentenek a státuszok?</summary>
          <p className="small muted" style={{ marginTop: 10 }}>
            Fizetve / aktív: kifizetett, élő hozzáférés. Lemondta: nem újul meg, de az időszak végéig használhatja. Lemondva: megszűnt. Lejárt: a hozzáférés ideje letelt. Sikertelen fizetés: a megújítás nem ment át. Fizetésre vár: elindította a vásárlást, de nem fizetett. Ingyenes hozzáférés: te adtad az adminból. Csak regisztrált: még nem vásárolt.
          </p>
        </details>

        <section className="card admin-block">
          <div className="admin-filters">
            <div className="field-wrap"><label className="label">Keresés (név, e-mail)</label><input className="field" value={filters.search} onChange={set("search")} /></div>
            <div className="field-wrap"><label className="label">Csomag</label><select className="select" value={filters.plan} onChange={set("plan")}><option value="">Összes</option>{plans.map(p => <option key={p}>{p}</option>)}</select></div>
            <div className="field-wrap"><label className="label">Státusz</label><select className="select" value={filters.state} onChange={set("state")}><option value="">Összes</option>{states.map(p => <option key={p}>{p}</option>)}</select></div>
            <div className="field-wrap"><label className="label">Regisztráció hónapja</label><input className="field" type="month" value={filters.regMonth} onChange={set("regMonth")} /></div>
            <div className="field-wrap"><label className="label">Regisztráció napja</label><input className="field" type="date" value={filters.regDay} onChange={set("regDay")} /></div>
            <div className="field-wrap"><label className="label">Megújulás hónapja</label><input className="field" type="month" value={filters.renewMonth} onChange={set("renewMonth")} /></div>
            <div className="field-wrap"><label className="label">Megújulás napja</label><input className="field" type="date" value={filters.renewDay} onChange={set("renewDay")} /></div>
            <div className="field-wrap"><label className="label">Utolsó belépés több mint (nap)</label><input className="field" type="number" min="0" value={filters.inactive} onChange={set("inactive")} /></div>
            <button type="button" className="btn btn-outline" onClick={() => setFilters(EMPTY)}>Szűrők törlése</button>
          </div>
        </section>

        <div className="admin-table-wrap card">
          <table className="admin-table">
            <thead><tr>{["Ügyfél", "Csomag", "Státusz", "Összeg", "Regisztrált", "Megújul / lejár", "Utolsó belépés", "Műveletek"].map(h => <th key={h}>{h}</th>)}</tr></thead>
            <tbody>
              {shown.map(r => (
                <tr key={r.id}>
                  <td>{r.name && <><strong>{r.name}</strong><br /></>}{r.email}</td>
                  <td>{r.plan || "–"}</td>
                  <td>{r.stateLabel}</td>
                  <td>{r.amount === null ? "–" : `${r.amount.toLocaleString("hu-HU")} Ft`}</td>
                  <td>{day(r.registeredAt)}</td>
                  <td>{r.renewsAt ? `megújul ${day(r.renewsAt)}` : r.endsAt ? `lejár ${day(r.endsAt)}` : "–"}</td>
                  <td>{r.lastSeenAt ? day(r.lastSeenAt) : "Még nem lépett be"}</td>
                  <td>
                    <Link href="/admin/felhasznalok">Hozzáférés</Link>
                    {r.stripeCustomerId && <> · <a href={`https://dashboard.stripe.com/customers/${encodeURIComponent(r.stripeCustomerId)}`} target="_blank" rel="noreferrer">Stripe</a></>}
                  </td>
                </tr>
              ))}
            </tbody>
          </table>
          {rows && !shown.length && <p className="muted small" style={{ marginTop: 12 }}>Nincs a szűrőknek megfelelő ügyfél.</p>}
        </div>
      </main>
      <SiteFooter />
    </div>
  );
}
