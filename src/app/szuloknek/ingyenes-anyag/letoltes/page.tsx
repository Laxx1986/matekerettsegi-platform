import type { Metadata } from "next";
import Link from "next/link";
import { SiteHeader } from "@/components/site-header";
import { SiteFooter } from "@/components/site-footer";

export const metadata: Metadata = { title: "Feladatsor letöltése | EduUp", robots: { index: false }, referrer: "no-referrer" };

export default async function DownloadPage({ searchParams }: { searchParams: Promise<{ t?: string }> }) {
  const { t } = await searchParams;
  return (
    <div className="shell">
      <SiteHeader />
      <main className="container" style={{ maxWidth: 620, paddingTop: 32, paddingBottom: 48 }}>
        <h1 style={{ fontSize: 34 }}>Itt a feladatsor</h1>
        {t ? (
          <form method="post" action="/api/leads/download" className="card">
            <input type="hidden" name="t" value={t} />
            <p style={{ lineHeight: 1.7, marginBottom: 14 }}>A letöltéssel megerősíted az e-mail címedet.</p>
            <button type="submit" className="btn btn-primary">Letöltöm a PDF-et</button>
          </form>
        ) : (
          <div className="callout">Ez a link hiányos. <Link href="/szuloknek/ingyenes-anyag">Kérd újra az anyagot.</Link></div>
        )}
        <p style={{ marginTop: 18 }}><Link href="/szuloknek">Megnézem a csomagokat</Link></p>
      </main>
      <SiteFooter />
    </div>
  );
}
