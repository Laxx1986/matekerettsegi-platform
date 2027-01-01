"use client";

import { useState } from "react";
import { priceTitle } from "@/lib/price-label";

export type ManagedSubscription = {
  status: string; plan_code: string | null; current_period_end: string | null; cancel_at_period_end: boolean;
  stripe_subscription_id: string | null; billing_price_id: string | null; past_due_since: string | null; pending_price_id: string | null; interval: string | null;
};
type SwitchPrice = { id: string; amount_huf: number; interval: string; name: string | null; duration_months: number | null };

const day = (value: number | string) => new Intl.DateTimeFormat("hu-HU", { timeZone: "Europe/Budapest", dateStyle: "long" }).format(new Date(value));

/** A saját megújuló előfizetés kezelése a Csomagok oldalon. */
export function SubscriptionManager({ subscription, prices }: { subscription: ManagedSubscription; prices: SwitchPrice[] }) {
  const [busy, setBusy] = useState(false);
  const [confirmCancel, setConfirmCancel] = useState(false);
  const [message, setMessage] = useState("");

  async function call(url: string, body?: object) {
    setBusy(true);
    setMessage("");
    try {
      const response = await fetch(url, { method: "POST", headers: { "content-type": "application/json" }, body: JSON.stringify(body ?? {}) });
      const json = await response.json();
      if (!response.ok) throw new Error(json.error ?? "Nem sikerült.");
      if (json.url) window.location.href = json.url;
      else window.location.reload();
    } catch (error) {
      setMessage(error instanceof Error ? error.message : "Nem sikerült.");
      setBusy(false);
    }
  }

  if (!subscription.stripe_subscription_id || subscription.status === "canceled") return null;
  const pastDue = subscription.status === "past_due";
  const restricted = pastDue && !!subscription.past_due_since && Date.parse(subscription.past_due_since) < Date.now() - 3 * 86_400_000;
  const switchable = subscription.status === "active" && !subscription.cancel_at_period_end
    ? prices.filter(price => price.interval !== "one_time" && price.interval !== subscription.interval && price.id !== subscription.billing_price_id)
    : [];
  const row = { display: "flex", gap: 8, flexWrap: "wrap", marginTop: 12 } as const;

  return (
    <div style={{ marginTop: 12 }}>
      {pastDue && (
        <div className="callout" role="alert">
          {restricted
            ? "A díjat nem sikerült levonni, ezért a fiókod korlátozva van. Fizetés után a hozzáférés visszaáll."
            : `A díjat nem sikerült levonni. Ha ${subscription.past_due_since ? day(Date.parse(subscription.past_due_since) + 3 * 86_400_000) : "3 napon belül"} sem sikerül, a fiókodat korlátozzuk.`}
          <div style={row}><button type="button" className="btn btn-primary" disabled={busy} onClick={() => call("/api/billing/subscription", { action: "pay" })}>Fizetés most</button></div>
        </div>
      )}
      {switchable.length > 0 && (
        <div style={{ marginTop: 12 }}>
          <div className="small muted">Váltás a következő levonástól, a mostani időszak a régi áron marad:</div>
          <div style={row}>
            {switchable.map(price => (
              <button key={price.id} type="button" className="btn btn-outline" disabled={busy || price.id === subscription.pending_price_id} onClick={() => call("/api/billing/subscription", { action: "switch", price_id: price.id })}>
                {price.id === subscription.pending_price_id ? "Beállítva: " : ""}{priceTitle(price)} · {Number(price.amount_huf).toLocaleString("hu-HU")} Ft
              </button>
            ))}
            {subscription.pending_price_id && <button type="button" className="btn btn-outline" disabled={busy} onClick={() => call("/api/billing/subscription", { action: "switch", price_id: subscription.billing_price_id })}>Maradok a mostaninál</button>}
          </div>
        </div>
      )}
      <div style={row}>
        <button type="button" className="btn btn-outline" disabled={busy} onClick={() => call("/api/stripe/portal")}>Bankkártya módosítása</button>
        {subscription.cancel_at_period_end
          ? <button type="button" className="btn btn-primary" disabled={busy} onClick={() => call("/api/billing/subscription", { action: "resume" })}>Lemondás visszavonása</button>
          : confirmCancel
            ? <>
                <button type="button" className="btn btn-primary" disabled={busy} onClick={() => call("/api/billing/subscription", { action: "cancel" })}>Biztosan lemondom</button>
                <button type="button" className="btn btn-outline" disabled={busy} onClick={() => setConfirmCancel(false)}>Mégse</button>
              </>
            : <button type="button" className="btn btn-outline" disabled={busy} onClick={() => setConfirmCancel(true)}>Előfizetés lemondása</button>}
      </div>
      {message && <div className="callout" role="alert" style={{ marginTop: 12 }}>{message}</div>}
    </div>
  );
}
