"use client";

import Link from "next/link";
import { useCallback, useEffect, useState } from "react";
import { SiteHeader } from "@/components/site-header";
import { SiteFooter } from "@/components/site-footer";
import { AdminTabs } from "@/components/admin-tabs";
import { lowestLabel } from "@/lib/price-history";
import { LANDING_GROUPS, MAX_FIELD_LENGTH, type LandingContent } from "@/lib/landing-content";
import type { PublicPlan, PublicPrice } from "@/lib/server/pricing";

type Data = { content: LandingContent; plans: PublicPlan[] };

const forint = (value: number) => `${value.toLocaleString("hu-HU")} Ft`;
const day = (value: string) => new Intl.DateTimeFormat("hu-HU", { timeZone: "Europe/Budapest", dateStyle: "long" }).format(new Date(value));

async function api<T>(url: string, init?: RequestInit): Promise<T> {
  const response = await fetch(url, { ...init, headers: { "content-type": "application/json" } });
  const json = await response.json().catch(() => ({}));
  if (!response.ok) throw new Error((json as { error?: string }).error ?? "Hiba történt.");
  return json as T;
}

function Offer({ plan, price, reload }: { plan: PublicPlan; price: PublicPrice; reload: () => Promise<void> }) {
  const regular = price.regular_huf ?? price.amount_huf;
  const [normal, setNormal] = useState(String(regular));
  const [promo, setPromo] = useState(price.regular_huf !== null ? String(price.amount_huf) : "");
  const [endsOn, setEndsOn] = useState(price.promo_ends_at ? new Intl.DateTimeFormat("en-CA", { timeZone: "Europe/Budapest" }).format(new Date(price.promo_ends_at)) : "");
  const [busy, setBusy] = useState(false);
  const [message, setMessage] = useState("");
  const running = price.regular_huf !== null;
  const oneTime = price.interval === "one_time";

  async function run(work: () => Promise<unknown>) {
    setBusy(true);
    setMessage("");
    try { await work(); await reload(); }
    catch (error) { setMessage(error instanceof Error ? error.message : "Hiba történt."); }
    finally { setBusy(false); }
  }

  const saveNormal = () => {
    if (!window.confirm(`${plan.name}: a normál ár ${forint(regular)} helyett ${forint(Number(normal))} legyen? Azonnal élesedik.${running ? " A futó akció leáll." : ""}`)) return;
    void run(() => api("/api/admin/billing/prices", { method: "POST", body: JSON.stringify({
      plan_id: plan.id, amount_huf: Number(normal), interval: price.interval, replace_price_id: price.id,
      access_until: price.access_until ? new Intl.DateTimeFormat("en-CA", { timeZone: "Europe/Budapest" }).format(new Date(price.access_until)) : null
    }) }));
  };

  const start = () => {
    const risk = price.lowest_huf <= Number(promo)
      ? `\n\nFIGYELEM: ${lowestLabel().toLowerCase()} ${forint(price.lowest_huf)}, ez nem magasabb az akciós árnál. Így a „${forint(regular)} helyett” felirat félrevezetőnek számíthat.`
      : "";
    if (!window.confirm(`${plan.name}: ${forint(regular)} helyett ${forint(Number(promo))} induljon most?${risk}`)) return;
    void run(() => api("/api/admin/landing/promo", { method: "POST", body: JSON.stringify({ price_id: price.id, amount_huf: Number(promo), ends_on: endsOn }) }));
  };

  return (
    <div className="card">
      <div className="row"><h3>{plan.name}</h3><span className={`pill ${running ? "pill-green" : ""}`}>{running ? "Akció fut" : "Normál ár"}</span></div>
      <p className="small muted" style={{ lineHeight: 1.7 }}>
        Most látszik: {running && <><s>{forint(regular)}</s> helyett </>}<strong>{forint(price.amount_huf)}</strong>
        {price.promo_ends_at && <> · utolsó nap: {day(price.promo_ends_at)}</>}
        <br />{lowestLabel()}: {forint(price.lowest_huf)}
      </p>
      <div className="field-wrap">
        <label className="label" htmlFor={`n-${price.id}`}>Normál ár (Ft), ez a „helyett” ár</label>
        <div style={{ display: "flex", gap: 8, flexWrap: "wrap" }}>
          <input id={`n-${price.id}`} className="field" style={{ maxWidth: 160 }} type="number" min={175} step={1} value={normal} onChange={e => setNormal(e.target.value)} />
          <button type="button" className="btn btn-outline" disabled={busy || Number(normal) === regular || !normal} onClick={saveNormal}>Normál ár mentése</button>
        </div>
      </div>
      {oneTime ? (
        <div className="field-wrap" style={{ marginTop: 14 }}>
          <label className="label" htmlFor={`a-${price.id}`}>Akciós ár (Ft)</label>
          <input id={`a-${price.id}`} className="field" style={{ maxWidth: 160 }} type="number" min={175} step={1} value={promo} onChange={e => setPromo(e.target.value)} placeholder="pl. 4990" />
          <label className="label" htmlFor={`d-${price.id}`} style={{ marginTop: 10 }}>Az akció utolsó napja</label>
          <input id={`d-${price.id}`} className="field" style={{ maxWidth: 200 }} type="date" value={endsOn} onChange={e => setEndsOn(e.target.value)} />
          <div style={{ display: "flex", gap: 8, flexWrap: "wrap", marginTop: 10 }}>
            <button type="button" className="btn btn-primary" disabled={busy || !promo || !endsOn} onClick={start}>{running ? "Akció módosítása" : "Akció indítása"}</button>
            {running && <button type="button" className="btn btn-outline" disabled={busy} onClick={() => run(() => api(`/api/admin/landing/promo?price_id=${price.id}`, { method: "DELETE" }))}>Akció leállítása</button>}
          </div>
        </div>
      ) : <p className="small muted" style={{ marginTop: 12 }}>Megújuló előfizetésre itt nem indítható akció.</p>}
      {message && <div className="callout" role="alert" style={{ marginTop: 12 }}>{message}</div>}
    </div>
  );
}

export default function LandingAdminPage() {
  const [data, setData] = useState<Data | null>(null);
  const [content, setContent] = useState<LandingContent>({});
  const [dirty, setDirty] = useState(false);
  const [busy, setBusy] = useState(false);
  const [message, setMessage] = useState("");

  const fail = (error: unknown) => setMessage(error instanceof Error ? error.message : "Hiba történt.");
  // Az árak újratöltése nem írja felül a még nem mentett szövegeket.
  const reload = useCallback(async () => setData(await api<Data>("/api/admin/landing")), []);

  useEffect(() => {
    api<Data>("/api/admin/landing").then(loaded => { setData(loaded); setContent(loaded.content); }).catch(fail);
  }, []);

  useEffect(() => {
    if (!dirty) return;
    const warn = (event: BeforeUnloadEvent) => event.preventDefault();
    window.addEventListener("beforeunload", warn);
    return () => window.removeEventListener("beforeunload", warn);
  }, [dirty]);

  async function save() {
    setBusy(true);
    setMessage("");
    try {
      const result = await api<{ content: LandingContent }>("/api/admin/landing", { method: "PUT", body: JSON.stringify({ content }) });
      setContent(result.content);
      setDirty(false);
      setMessage("Mentve, az oldalon már ez látszik.");
    } catch (error) { fail(error); }
    finally { setBusy(false); }
  }

  const edit = (key: string, value: string) => { setContent(current => ({ ...current, [key]: value })); setDirty(true); setMessage(""); };

  return (
    <div className="shell">
      <SiteHeader />
      <main className="container" style={{ paddingTop: 36, paddingBottom: 40 }}>
        <div className="eyebrow">Admin · Szülői oldal</div>
        <h1 style={{ fontSize: 36 }}>Landing szerkesztő</h1>
        <AdminTabs />
        <p className="lead">A /szuloknek oldal szövegei, árai és akciója. <Link href="/szuloknek" target="_blank" style={{ color: "var(--brand)" }}>Oldal megnyitása</Link></p>

        <h2 style={{ marginTop: 24 }}>Árak és akció</h2>
        <section className="grid grid-3" style={{ marginTop: 12, alignItems: "start" }}>
          {data?.plans.flatMap(plan => plan.billing_prices.map(price => <Offer key={`${price.id}-${price.amount_huf}-${price.promo_ends_at}`} plan={plan} price={price} reload={reload} />))}
        </section>
        <div className="callout small" style={{ marginTop: 14, lineHeight: 1.7 }}>
          Az akció a megadott nap éjfeléig tart, utána a normál ár magától visszaáll az oldalon és a fizetésnél is.
          A „legalacsonyabb ár” sort a rendszer számolja az árelőzményből, kézzel nem írható át.
        </div>

        <h2 style={{ marginTop: 28 }}>Szövegek</h2>
        {!data && <div className="card muted">Betöltés…</div>}
        {data && LANDING_GROUPS.map(group => (
          <details key={group.title} className="card" style={{ marginTop: 12 }}>
            <summary style={{ cursor: "pointer", fontWeight: 800 }}>{group.title}</summary>
            {group.hint && <p className="small muted">{group.hint}</p>}
            {group.fields.map(field => (
              <div className="field-wrap" key={field.key} style={{ marginTop: 12 }}>
                <label className="label" htmlFor={field.key}>{field.label}</label>
                {field.multiline
                  ? <textarea id={field.key} className="field" rows={3} maxLength={MAX_FIELD_LENGTH} value={content[field.key] ?? ""} onChange={e => edit(field.key, e.target.value)} />
                  : <input id={field.key} className="field" maxLength={MAX_FIELD_LENGTH} value={content[field.key] ?? ""} onChange={e => edit(field.key, e.target.value)} />}
              </div>
            ))}
          </details>
        ))}
        <div style={{ position: "sticky", bottom: 0, paddingBlock: 12, background: "rgba(13, 19, 40, .96)", paddingInline: 12, borderRadius: 14, zIndex: 5, display: "flex", gap: 12, alignItems: "center", flexWrap: "wrap" }}>
          <button type="button" className="btn btn-primary" disabled={busy || !dirty} onClick={save}>{busy ? "Mentés…" : "Szövegek mentése"}</button>
          {message && <span className="callout" role="status">{message}</span>}
        </div>
      </main>
      <SiteFooter />
    </div>
  );
}
