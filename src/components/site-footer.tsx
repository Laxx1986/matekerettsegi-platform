import Link from "next/link";
import { BrandLogo } from "@/components/brand-logo";
import { CookieSettingsButton } from "@/components/cookie-consent";
import { WithdrawalLink } from "@/components/withdrawal-link";

export function SiteFooter() {
  return (
    <footer className="footer">
      <div className="container">
        <div className="row" style={{ alignItems: "flex-start", flexWrap: "wrap" }}>
          <div>
            <div className="brand"><BrandLogo /></div>
            <p style={{ maxWidth: 360, lineHeight: 1.7, margin: "12px 0 0" }}>
              Tudatos felkészülés a központi felvételire és a matematikaérettségire.
            </p>
          </div>
          <nav aria-label="Lábléc navigáció" style={{ display: "flex", gap: 18, flexWrap: "wrap", fontWeight: 700 }}>
            <Link href="/temakorok">Témakörök</Link>
            <Link href="/feladatok">Feladatbank</Link>
            <Link href="/vizsgak">Vizsgaszimuláció</Link>
            <Link href="/elofizetes">Csomagok</Link>
          </nav>
        </div>
        <div className="row" style={{ borderTop: "1px solid var(--line)", paddingTop: 18, marginTop: 25, fontSize: 13 }}>
          <span>© {new Date().getFullYear()} EduUp · online tanulási platform</span>
          <nav aria-label="Jogi információk" style={{ display: "flex", gap: 14, flexWrap: "wrap" }}>
            <Link href="/aszf">ÁSZF</Link>
            <Link href="/adatkezeles">Adatkezelés</Link>
            <Link href="/sutik">Sütik</Link>
            <CookieSettingsButton />
            <Link href="/impresszum">Impresszum</Link>
            <WithdrawalLink />
          </nav>
        </div>
      </div>
    </footer>
  );
}
