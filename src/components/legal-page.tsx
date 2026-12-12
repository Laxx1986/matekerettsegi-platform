import type { ReactNode } from "react";
import { SiteHeader } from "@/components/site-header";
import { SiteFooter } from "@/components/site-footer";
import { LEGAL } from "@/lib/legal-config";

export function LegalPage({ title, children }: { title: string; children: ReactNode }) {
  return (
    <div className="shell">
      <SiteHeader />
      <main className="container" style={{ maxWidth: 860, paddingBottom: 45 }}>
        <section className="card prose" style={{ padding: 28 }}>
          <div className="eyebrow">{LEGAL.brand} · jogi információk</div>
          <h1 style={{ fontSize: 34, margin: "10px 0 6px" }}>{title}</h1>
          <p className="muted small">Hatályos: {LEGAL.lastUpdated}</p>
          {children}
        </section>
      </main>
      <SiteFooter />
    </div>
  );
}
