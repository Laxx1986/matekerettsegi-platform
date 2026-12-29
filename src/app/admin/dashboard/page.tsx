"use client";

import { useCallback, useEffect, useState } from "react";
import { SiteHeader } from "@/components/site-header";
import { SiteFooter } from "@/components/site-footer";
import { AdminTabs } from "@/components/admin-tabs";

type Group = { count: number; value: number };
type Data = {
  from: string; to: string; tracking: boolean;
  subscriptions: { active: Group; cancelled: Group; unpaid: Group; oneTime: Group };
  sales: { day: string; amount: number }[];
  orders: { at: string; buyer: string; plan: string | null; amount: number; source: string | null; campaign: string | null }[];
  activity: {
    visitors: number; mobileVisitors: number; desktopVisitors: number; totalMinutes: number; averageVisitMinutes: number;
    openedMaterials: number; peakHour: number | null; byHour: number[]; byWeekday: number[];
    visitorsByDay: { day: string; count: number }[];
    users: { userId: string; name: string; minutes: number; visits: number; views: number; lastSeen: string }[];
  };
  recentViews: { at: string; user: string; material: string }[];
  popular: { material: string; count: number; users: number }[];
  absentPaying: { name: string; email: string }[];
};

const day = (offset: number) => new Intl.DateTimeFormat("en-CA", { timeZone: "Europe/Budapest" }).format(new Date(Date.now() - offset * 86_400_000));
const ft = (value: number) => `${value.toLocaleString("hu-HU")} Ft`;
const time = (value: string) => new Date(value).toLocaleString("hu-HU", { timeZone: "Europe/Budapest", month: "2-digit", day: "2-digit", hour: "2-digit", minute: "2-digit" });
const duration = (minutes: number) => (minutes >= 60 ? `${Math.floor(minutes / 60)} ó ${minutes % 60} p` : `${minutes} p`);
const WEEKDAYS = ["H", "K", "Sze", "Cs", "P", "Szo", "V"];

function Bars({ items, unit }: { items: { label: string; value: number }[]; unit: string }) {
  const max = Math.max(1, ...items.map(item => item.value));
  const step = Math.ceil(items.length / 8);
  return (
    <div className="admin-bars">
      {items.map((item, i) => (
        <div className="admin-bar" key={i} title={`${item.label}: ${item.value.toLocaleString("hu-HU")} ${unit}`}>
          <i style={{ height: `${(item.value / max) * 100}%` }} />
          <span>{i % step === 0 ? item.label : ""}</span>
        </div>
      ))}
    </div>
  );
}

function Table({ head, rows, empty }: { head: string[]; rows: (string | number)[][]; empty: string }) {
  if (!rows.length) return <p className="muted small">{empty}</p>;
  return (
    <div className="admin-table-wrap">
      <table className="admin-table">
        <thead><tr>{head.map(h => <th key={h}>{h}</th>)}</tr></thead>
        <tbody>{rows.map((row, i) => <tr key={i}>{row.map((cell, j) => <td key={j}>{cell}</td>)}</tr>)}</tbody>
      </table>
    </div>
  );
}

function Stat({ label, value, note }: { label: string; value: string | number; note?: string }) {
  return (
    <div className="card">
      <div className="stat-label">{label}</div>
      <div className="stat-value">{value}</div>
      {note && <div className="stat-note">{note}</div>}
    </div>
  );
}

export default function AdminDashboardPage() {
  const [from, setFrom] = useState(() => day(6));
  const [to, setTo] = useState(() => day(0));
  const [data, setData] = useState<Data | null>(null);
  const [error, setError] = useState("");

  const load = useCallback(async (start: string, end: string) => {
    try {
      const response = await fetch(`/api/admin/analytics?from=${start}&to=${end}`);
      const json = await response.json();
      if (!response.ok) throw new Error(json.error ?? "Betöltési hiba.");
      setData(json);
      setError("");
    } catch (err) {
      setError(err instanceof Error ? err.message : "Betöltési hiba.");
    }
  }, []);

  useEffect(() => {
    const timer = window.setTimeout(() => void load(from, to), 0);
    return () => window.clearTimeout(timer);
  }, [from, to, load]);

  function preset(days: number) {
    setFrom(day(days - 1));
    setTo(day(0));
  }

  const s = data?.subscriptions;
  const a = data?.activity;
  const sold = data?.sales.reduce((sum, item) => sum + item.amount, 0) ?? 0;

  return (
    <div className="shell">
      <SiteHeader />
      <main className="container" style={{ paddingTop: 32, paddingBottom: 48 }}>
        <AdminTabs />
        <h1 style={{ fontSize: 34 }}>Dashboard</h1>
        <p className="lead">Előfizetések, értékesítés és tagi aktivitás.</p>
        {error && <div className="callout">{error}</div>}
        {data && !data.tracking && <div className="callout">A mérési táblák még nincsenek létrehozva az adatbázisban, ezért az értékesítés és az aktivitás üres.</div>}

        <section className="admin-block">
          <h2>Előfizetések most</h2>
          <div className="grid grid-4">
            <Stat label="Aktív" value={`${s?.active.count ?? "–"} db`} note={s && ft(s.active.value)} />
            <Stat label="Ebből egyszeri fizetés" value={`${s?.oneTime.count ?? "–"} db`} note={s && ft(s.oneTime.value)} />
            <Stat label="Lemondott" value={`${s?.cancelled.count ?? "–"} db`} note={s && ft(s.cancelled.value)} />
            <Stat label="Nem fizetett" value={`${s?.unpaid.count ?? "–"} db`} note={s && ft(s.unpaid.value)} />
          </div>
          <p className="muted small" style={{ marginTop: 8 }}>Az összeg a csomagok nyilvántartott ára, nem a befolyt bevétel.</p>
        </section>

        <section className="admin-block card">
          <div className="admin-filters">
            <div className="field-wrap"><label className="label">Dátum, tól</label><input className="field" type="date" value={from} max={to} onChange={e => e.target.value && setFrom(e.target.value)} /></div>
            <div className="field-wrap"><label className="label">Dátum, ig</label><input className="field" type="date" value={to} min={from} onChange={e => e.target.value && setTo(e.target.value)} /></div>
            {[["Ma", 1], ["7 nap", 7], ["30 nap", 30], ["90 nap", 90]].map(([label, days]) => (
              <button key={label} type="button" className="btn btn-outline" onClick={() => preset(Number(days))}>{label}</button>
            ))}
          </div>
          <p className="muted small" style={{ marginTop: 10 }}>Az alábbi adatok a kiválasztott időszakra vonatkoznak, budapesti idő szerint.</p>
        </section>

        {data && a && (
          <>
            <section className="admin-block card">
              <h2>Napi értékesítés, új vásárlások</h2>
              <p className="muted small">{data.orders.length} vásárlás · {ft(sold)}</p>
              <Bars unit="Ft" items={data.sales.map(item => ({ label: item.day.slice(5).replace("-", "."), value: item.amount }))} />
            </section>

            <section className="admin-block card">
              <h2>Rendelések forrása</h2>
              <Table head={["Időpont", "Vevő", "Csomag", "Összeg", "utm_source", "utm_campaign"]} empty="Ebben az időszakban nincs kifizetett rendelés."
                rows={data.orders.map(o => [time(o.at), o.buyer, o.plan ?? "", ft(o.amount), o.source ?? "–", o.campaign ?? "–"])} />
            </section>

            <section className="admin-block">
              <h2>Tagi aktivitás</h2>
              <div className="grid grid-4">
                <Stat label="Látogató tagok" value={a.visitors} />
                <Stat label="Telefonról" value={`${a.mobileVisitors} fő`} />
                <Stat label="Számítógépről" value={`${a.desktopVisitors} fő`} />
                <Stat label="Összes eltöltött idő" value={duration(a.totalMinutes)} />
                <Stat label="Átlagos látogatás" value={duration(a.averageVisitMinutes)} />
                <Stat label="Megnyitott anyagok" value={a.openedMaterials} />
                <Stat label="Legaktívabb óra" value={a.peakHour === null ? "–" : `${a.peakHour}:00`} />
              </div>
            </section>

            <section className="admin-block card">
              <h2>Különböző látogatók naponta (fő)</h2>
              <Bars unit="fő" items={a.visitorsByDay.map(item => ({ label: item.day.slice(5).replace("-", "."), value: item.count }))} />
            </section>

            <section className="admin-block grid grid-2">
              <div className="card">
                <h2>Aktív percek napszakonként</h2>
                <Bars unit="perc" items={a.byHour.map((value, hour) => ({ label: `${hour}h`, value }))} />
              </div>
              <div className="card">
                <h2>Aktív percek a hét napjain</h2>
                <Bars unit="perc" items={a.byWeekday.map((value, i) => ({ label: WEEKDAYS[i], value }))} />
              </div>
            </section>

            <section className="admin-block card">
              <h2>Felhasználók és eltöltött idő</h2>
              <Table head={["Felhasználó", "Eltöltött idő", "Látogatások", "Megnyitott anyagok", "Utoljára bent"]} empty="Nincs adat."
                rows={a.users.map(u => [u.name, duration(u.minutes), u.visits, u.views, time(u.lastSeen)])} />
            </section>

            <section className="admin-block card">
              <h2>Ki mit nézett meg</h2>
              <Table head={["Időpont", "Felhasználó", "Anyag"]} empty="Nincs megnyitott anyag."
                rows={data.recentViews.map(v => [time(v.at), v.user, v.material])} />
            </section>

            <section className="admin-block card">
              <h2>Legnépszerűbb anyagok</h2>
              <Table head={["Anyag", "Megnyitás", "Fő"]} empty="Nincs adat." rows={data.popular.map(p => [p.material, p.count, p.users])} />
            </section>

            <section className="admin-block card">
              <h2>Fizető tagok, akik nem voltak bent</h2>
              <Table head={["Név", "E-mail"]} empty={data.tracking ? "Minden aktív fizető tag bent volt." : "Még nincs mérési adat."}
                rows={data.absentPaying.map(p => [p.name, p.email])} />
            </section>
          </>
        )}
      </main>
      <SiteFooter />
    </div>
  );
}
