"use client";

import { useEffect, useState } from "react";
import { SiteHeader } from "@/components/site-header";
import { SiteFooter } from "@/components/site-footer";
import { AdminTabs } from "@/components/admin-tabs";

type Lead = { id: string; email: string; first_name: string | null; last_name: string | null; status: string; source: string; created_at: string; consented_at: string | null };

const LEVEL: Record<string, string> = { "anyag-kozep": "Középszint", "anyag-emelt": "Emelt szint" };
const STATUS: Record<string, string> = { pending: "Még nem töltötte le", subscribed: "Letöltötte, feliratkozva", unsubscribed: "Leiratkozott", bounced: "Visszapattant", complained: "Spamnek jelölte" };
const fullName = (r: Lead) => [r.last_name, r.first_name].filter(Boolean).join(" ");
const day = (value: string) => new Intl.DateTimeFormat("en-CA", { timeZone: "Europe/Budapest" }).format(new Date(value));

function exportCsv(rows: Lead[]) {
  const cell = (text: string) => `"${(/^[=+\-@\t\r]/.test(text) ? `'${text}` : text).replaceAll('"', '""')}"`;
  const lines = rows.map(r => [r.last_name ?? "", r.first_name ?? "", r.email, LEVEL[r.source] ?? r.source, STATUS[r.status] ?? r.status, day(r.created_at)].map(cell).join(";"));
  const blob = new Blob(["\uFEFF" + [["Vezetéknév", "Keresztnév", "E-mail", "Szint", "Állapot", "Kérte"].map(cell).join(";"), ...lines].join("\r\n")], { type: "text/csv;charset=utf-8" });
  const link = document.createElement("a");
  link.href = URL.createObjectURL(blob);
  link.download = `eduup-feliratkozok-${day(new Date().toISOString())}.csv`;
  link.click();
  URL.revokeObjectURL(link.href);
}

export default function AdminLeadsPage() {
  const [rows, setRows] = useState<Lead[] | null>(null);
  const [error, setError] = useState("");
  const [level, setLevel] = useState("");
  const [status, setStatus] = useState("");
  const [search, setSearch] = useState("");

  useEffect(() => {
    fetch("/api/admin/leads")
      .then(async response => {
        const json = await response.json();
        if (!response.ok) throw new Error(json.error ?? "Betöltési hiba.");
        setRows(json.leads);
      })
      .catch(err => setError(err instanceof Error ? err.message : "Betöltési hiba."));
  }, []);

  const needle = search.trim().toLowerCase();
  const shown = (rows ?? []).filter(r => (!level || r.source === level) && (!status || r.status === status) && (!needle || r.email.includes(needle) || fullName(r).toLowerCase().includes(needle)));

  return (
    <div className="shell">
      <SiteHeader />
      <main className="container" style={{ paddingTop: 32, paddingBottom: 48 }}>
        <AdminTabs />
        <h1 style={{ fontSize: 34 }}>Ingyenes anyag feliratkozói</h1>
        <p className="lead">{rows ? `${shown.length} cím` : "Betöltés…"}</p>
        {error && <div className="callout">{error}</div>}
        <div className="admin-filters">
          <input className="field" placeholder="Név vagy e-mail keresése" aria-label="Név vagy e-mail keresése" value={search} onChange={e => setSearch(e.target.value)} />
          <select className="field" aria-label="Szint" value={level} onChange={e => setLevel(e.target.value)}>
            <option value="">Minden szint</option>
            {Object.entries(LEVEL).map(([value, label]) => <option key={value} value={value}>{label}</option>)}
          </select>
          <select className="field" aria-label="Állapot" value={status} onChange={e => setStatus(e.target.value)}>
            <option value="">Minden állapot</option>
            {Object.entries(STATUS).map(([value, label]) => <option key={value} value={value}>{label}</option>)}
          </select>
          <button type="button" className="btn btn-outline" disabled={!shown.length} onClick={() => exportCsv(shown)}>CSV export</button>
        </div>
        <section className="card" style={{ marginTop: 16, overflowX: "auto" }}>
          <table style={{ width: "100%", borderCollapse: "collapse", fontSize: 13 }}>
            <thead>
              <tr className="small muted" style={{ textAlign: "left" }}>
                <th style={{ padding: 8 }}>Név</th><th style={{ padding: 8 }}>E-mail</th><th style={{ padding: 8 }}>Szint</th><th style={{ padding: 8 }}>Állapot</th><th style={{ padding: 8 }}>Kérte</th>
              </tr>
            </thead>
            <tbody>
              {shown.map(r => (
                <tr key={r.id} style={{ borderTop: "1px solid var(--line)" }}>
                  <td style={{ padding: 8 }}>{fullName(r) || "—"}</td>
                  <td style={{ padding: 8, wordBreak: "break-all" }}>{r.email}</td>
                  <td style={{ padding: 8 }}>{LEVEL[r.source] ?? r.source}</td>
                  <td style={{ padding: 8 }}>{STATUS[r.status] ?? r.status}</td>
                  <td style={{ padding: 8 }}>{day(r.created_at)}</td>
                </tr>
              ))}
            </tbody>
          </table>
          {rows && !shown.length && <p className="small muted">Nincs találat.</p>}
        </section>
      </main>
      <SiteFooter />
    </div>
  );
}
