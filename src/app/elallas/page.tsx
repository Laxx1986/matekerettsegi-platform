import type { Metadata } from "next";
import Link from "next/link";
import { SiteFooter } from "@/components/site-footer";
import { SiteHeader } from "@/components/site-header";
import { WithdrawalForm } from "./withdrawal-form";

export const metadata: Metadata = { title: "Elállás a szerződéstől", robots: { index: false } };

export default function WithdrawalPage() {
  return (
    <div className="shell">
      <SiteHeader />
      <main className="container" style={{ maxWidth: 720, paddingBottom: 45 }}>
        <section className="card" style={{ padding: 28 }}>
          <h1 style={{ fontSize: 30, marginTop: 0 }}>Elállás a szerződéstől</h1>
          <p className="muted">Az addig eltelt időre arányos díj jár, a többit visszatérítjük. Részletek az <Link href="/aszf">ÁSZF</Link> 6. pontjában.</p>
          <WithdrawalForm />
        </section>
      </main>
      <SiteFooter />
    </div>
  );
}
