import type { Metadata } from "next";
import Link from "next/link";
import { BrandLogo } from "@/components/brand-logo";
import { LEGAL } from "@/lib/legal-config";

export const metadata: Metadata = { title: "Köszönjük | EduUp", robots: { index: false } };

export default function ThanksPage() {
  return (
    <div className="shell">
      <main className="container" style={{ maxWidth: 620, paddingTop: 24, paddingBottom: 48 }}>
        <div className="brand" style={{ marginBottom: 18 }}><BrandLogo /></div>
        <section className="card panel-glow">
          <h1 style={{ fontSize: 32 }}>Köszönjük a megrendelést!</h1>
          <p style={{ lineHeight: 1.75 }}>
            Néhány percen belül levelet küldünk a megadott e-mail címre a belépéshez szükséges adatokkal. Ha nem
            látod, nézd meg a spam és a promóciók mappát is.
          </p>
          <p className="muted small" style={{ lineHeight: 1.7 }}>
            Fél óra múlva sincs meg? Írj ide: <a href={`mailto:${LEGAL.email}`}>{LEGAL.email}</a>
          </p>
          <Link href="/belepes" className="btn btn-primary" style={{ marginTop: 12 }}>Belépés</Link>
        </section>
      </main>
    </div>
  );
}
