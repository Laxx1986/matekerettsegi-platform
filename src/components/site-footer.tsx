import Link from "next/link";

export function SiteFooter() {
  return (
    <footer className="footer">
      <div className="container">
        <div className="row" style={{ alignItems: "flex-start", flexWrap: "wrap" }}>
          <div>
            <div className="brand"><span className="brand-mark">M</span><span>MatekÉrettségi</span></div>
            <p style={{ color: "#8795b3", maxWidth: 360, lineHeight: 1.7, margin: "12px 0 0" }}>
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
        <div className="row" style={{ borderTop: "1px solid var(--line)", paddingTop: 18, marginTop: 25, color: "#71809f", fontSize: 11 }}>
          <span>© {new Date().getFullYear()} MatekÉrettségi</span>
          <span>Tanulj rendszeresen. Értsd meg. Érj el jobb eredményt.</span>
        </div>
      </div>
    </footer>
  );
}
