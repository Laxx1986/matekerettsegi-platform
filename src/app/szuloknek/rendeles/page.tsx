import type { Metadata } from "next";
import { BrandLogo } from "@/components/brand-logo";
import { createAdminClient } from "@/lib/supabase/admin";
import { LEGAL } from "@/lib/legal-config";
import { OrderForm, type OrderOption } from "./order-form";
import styles from "../page.module.css";

export const metadata: Metadata = { title: "Megrendelés | EduUp", robots: { index: false } };
export const dynamic = "force-dynamic";

async function loadOptions(): Promise<OrderOption[]> {
  try {
    const { data, error } = await createAdminClient()
      .from("billing_plans")
      .select("code,name,sort_order,billing_prices!inner(id,amount_huf,interval,access_until,active)")
      .eq("status", "active")
      .eq("billing_prices.active", true)
      .order("sort_order");
    if (error) throw error;
    return (data ?? []).flatMap(plan => (plan.billing_prices as unknown as { id: string; amount_huf: number; interval: string; access_until: string | null }[])
      .filter(price => !price.access_until || new Date(price.access_until) > new Date())
      .map(price => ({ priceId: price.id, code: plan.code, name: plan.name, amount: Number(price.amount_huf), interval: price.interval, accessUntil: price.access_until })));
  } catch (error) {
    console.error("Megrendelő oldal árai:", error);
    return [];
  }
}

export default async function OrderPage({ searchParams }: { searchParams: Promise<{ csomag?: string }> }) {
  const [options, { csomag }] = await Promise.all([loadOptions(), searchParams]);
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
            ? <OrderForm options={options} initialCode={csomag ?? ""} />
            : <div className="callout">A megrendelés most nem elérhető. Írj nekünk: <a href={`mailto:${LEGAL.email}`}>{LEGAL.email}</a></div>}
        </section>
        <p className={styles.orderBack}><a href="/szuloknek">Vissza az oldalra</a></p>
      </main>
    </div>
  );
}
