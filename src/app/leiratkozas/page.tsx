import type { Metadata } from "next";
import { SiteHeader } from "@/components/site-header";
import { SiteFooter } from "@/components/site-footer";

export const metadata: Metadata = { title: "Leiratkozás | EduUp", robots: { index: false }, referrer: "no-referrer" };

export default async function UnsubscribePage({ searchParams }: { searchParams: Promise<{ t?: string; kesz?: string }> }) {
  const { t, kesz } = await searchParams;
  return (
    <div className="shell">
      <SiteHeader />
      <main className="container" style={{ maxWidth: 620, paddingTop: 32, paddingBottom: 48 }}>
        <h1 style={{ fontSize: 34 }}>Leiratkozás</h1>
        {kesz ? (
          <div className="callout" role="status">Leiratkoztál, több levelet nem küldünk.</div>
        ) : t ? (
          <form method="post" action="/api/leads/unsubscribe" className="card">
            <input type="hidden" name="t" value={t} />
            <p style={{ lineHeight: 1.7, marginBottom: 14 }}>Ha a gombra kattintasz, nem küldünk több levelet erre a címre.</p>
            <button type="submit" className="btn btn-primary">Leiratkozom</button>
          </form>
        ) : (
          <div className="callout">Ez a link hiányos. Írj a hello.eduup@gmail.com címre, és leveszünk a listáról.</div>
        )}
      </main>
      <SiteFooter />
    </div>
  );
}
