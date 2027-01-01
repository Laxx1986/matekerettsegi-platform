"use client";

import { useState } from "react";
import { priceTitle } from "@/lib/price-label";
import { lowestLabel } from "@/lib/price-history";
import type { PublicPlan, PublicPrice } from "@/lib/server/pricing";

const forint = (value: number) => `${value.toLocaleString("hu-HU")} Ft`;
const day = (value: string) => new Intl.DateTimeFormat("hu-HU", { timeZone: "Europe/Budapest", dateStyle: "long" }).format(new Date(value));

async function call(url: string, init: RequestInit) {
  const response = await fetch(url, { ...init, headers: { "content-type": "application/json" } });
  const json = await response.json().catch(() => ({}));
  if (!response.ok) throw new Error((json as { error?: string }).error ?? "Hiba történt.");
}

/** Határidős akció egy egyszeri fizetésű árra. A normál árat az Árak oldal fenti űrlapja módosítja. */
export function PromoEditor({ plan, price, reload }: { plan: PublicPlan; price: PublicPrice; reload: () => Promise<void> }) {
  const regular = price.regular_huf ?? price.amount_huf;
  const running = price.regular_huf !== null;
  const [promo, setPromo] = useState(running ? String(price.amount_huf) : "");
  const [endsOn, setEndsOn] = useState(price.promo_ends_at ? new Intl.DateTimeFormat("en-CA", { timeZone: "Europe/Budapest" }).format(new Date(price.promo_ends_at)) : "");
  const [busy, setBusy] = useState(false);
  const [message, setMessage] = useState("");

  async function run(work: () => Promise<unknown>) {
    setBusy(true);
    setMessage("");
    try { await work(); await reload(); }
    catch (error) { setMessage(error instanceof Error ? error.message : "Hiba történt."); }
    finally { setBusy(false); }
  }

  const start = () => {
    const risk = price.lowest_huf <= Number(promo)
      ? `\n\nFIGYELEM: ${lowestLabel().toLowerCase()} ${forint(price.lowest_huf)}, ez nem magasabb az akciós árnál. Így a „${forint(regular)} helyett” felirat félrevezetőnek számíthat.`
      : "";
    if (!window.confirm(`${plan.name}, ${priceTitle(price)}: ${forint(regular)} helyett ${forint(Number(promo))} induljon most?${risk}`)) return;
    void run(() => call("/api/admin/billing/promo", { method: "POST", body: JSON.stringify({ price_id: price.id, amount_huf: Number(promo), ends_on: endsOn }) }));
  };

  return (
    <div className="card">
      <div className="row"><h3>{plan.name} · {priceTitle(price)}</h3><span className={`pill ${running ? "pill-green" : ""}`}>{running ? "Akció fut" : "Normál ár"}</span></div>
      <p className="small muted" style={{ lineHeight: 1.7 }}>
        Most látszik: {running && <><s>{forint(regular)}</s> helyett </>}<strong>{forint(price.amount_huf)}</strong>
        {price.promo_ends_at && <> · utolsó nap: {day(price.promo_ends_at)}</>}
        <br />{lowestLabel()}: {forint(price.lowest_huf)}
      </p>
      <div className="field-wrap">
      <label className="label" htmlFor={`a-${price.id}`}>Akciós ár (Ft)</label>
      <input id={`a-${price.id}`} className="field" style={{ maxWidth: 160 }} type="number" min={175} step={1} value={promo} onChange={e => setPromo(e.target.value)} placeholder="pl. 4990" />
      </div>
      <div className="field-wrap" style={{ marginTop: 10 }}>
      <label className="label" htmlFor={`d-${price.id}`}>Az akció utolsó napja</label>
      <input id={`d-${price.id}`} className="field" style={{ maxWidth: 200 }} type="date" value={endsOn} onChange={e => setEndsOn(e.target.value)} />
      </div>
      <div style={{ display: "flex", gap: 8, flexWrap: "wrap", marginTop: 10 }}>
        <button type="button" className="btn btn-primary" disabled={busy || !promo || !endsOn} onClick={start}>{running ? "Akció módosítása" : "Akció indítása"}</button>
        {running && <button type="button" className="btn btn-outline" disabled={busy} onClick={() => run(() => call(`/api/admin/billing/promo?price_id=${price.id}`, { method: "DELETE" }))}>Akció leállítása</button>}
      </div>
      {message && <div className="callout" role="alert" style={{ marginTop: 12 }}>{message}</div>}
    </div>
  );
}
