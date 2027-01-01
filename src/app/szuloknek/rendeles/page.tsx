import type { Metadata } from "next";
import { BrandLogo } from "@/components/brand-logo";
import { loadPublicPlans } from "@/lib/server/pricing";
import { unlockSummary } from "@/lib/unlock";
import { priceTitle } from "@/lib/price-label";
import { LEGAL } from "@/lib/legal-config";
import { OrderForm, type OrderOption } from "./order-form";
import styles from "../page.module.css";

export const metadata: Metadata = { title: "Megrendelés | EduUp", robots: { index: false } };
export const dynamic = "force-dynamic";

async function loadOptions(): Promise<OrderOption[]> {
  try {
    return (await loadPublicPlans()).flatMap(plan => plan.billing_prices.map(price => ({
      priceId: price.id, code: plan.code, name: plan.name, amount: price.amount_huf, regular: price.regular_huf,
      lowest: price.lowest_huf, promoEndsAt: price.promo_ends_at, interval: price.interval, accessUntil: price.access_until,
      title: priceTitle(price), popular: price.is_popular, months: price.duration_months, note: price.note, noteImportant: price.note_important, unlock: unlockSummary(price.unlock_plan)
    })));
  } catch (error) {
    console.error("Megrendelő oldal árai:", error);
    return [];
  }
}

export default async function OrderPage({ searchParams }: { searchParams: Promise<{ csomag?: string; ar?: string }> }) {
  const [options, { csomag, ar }] = await Promise.all([loadOptions(), searchParams]);
  return (
    <div className="shell">
      <main className="container" style={{ maxWidth: 620, paddingTop: 24, paddingBottom: 48 }}>
        <div className="brand" style={{ marginBottom: 18 }}><BrandLogo /></div>
        <section className="card panel-glow">
          <h1 style={{ fontSize: 32 }}>Megrendelés</h1>
          <p className="muted" style={{ lineHeight: 1.7, fontSize: 14 }}>
            Válaszd ki a csomagot, add meg az adataidat, és fizess bankkártyával. A belépéshez szükséges jelszót a
            fizetés után e-mailben küldjük.
          </p>
          {options.length
            ? <OrderForm options={options} initialCode={csomag ?? ""} initialPrice={ar ?? ""} />
            : <div className="callout">A megrendelés most nem elérhető. Írj nekünk: <a href={`mailto:${LEGAL.email}`}>{LEGAL.email}</a></div>}
        </section>
        <p className={styles.orderBack}><a href="/szuloknek">Vissza az oldalra</a></p>
      </main>
    </div>
  );
}
