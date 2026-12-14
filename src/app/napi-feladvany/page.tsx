import { SiteHeader } from "@/components/site-header";
import { SiteFooter } from "@/components/site-footer";
import { DailyPuzzle } from "@/components/daily-puzzle";

export const metadata = {
  title: "Napi feladvány | Tudástér"
};

export default function DailyPuzzlePage() {
  return (
    <div className="shell">
      <SiteHeader />
      <main className="container" style={{ maxWidth: 900, paddingTop: 36, paddingBottom: 40 }}>
        <div className="section-heading" style={{ marginTop: 0 }}>
          <div className="section-kicker">Napi feladvány</div>
          <h2>Egy feladvány minden napra</h2>
          <p className="section-intro">A feladványt az előfizetett szintedhez igazítva látod. A megoldás a következő napon kerül ki.</p>
        </div>
        <DailyPuzzle />
      </main>
      <SiteFooter />
    </div>
  );
}
