import Link from "next/link";

export function SiteHeader() {
  return (
    <header className="topbar">
      <Link href="/" className="brand" aria-label="MatekÉrettségi – főoldal">
        <span className="brand-mark">M</span>
        <span>MatekÉrettségi</span>
      </Link>
      <nav className="nav" aria-label="Fő navigáció">
        <Link href="/temakorok">Témakörök</Link>
        <Link href="/feladatok">Feladatbank</Link>
        <Link href="/vizsgak">Vizsgaszimuláció</Link>
        <Link href="/eredmenyeim">Eredményeim</Link>
        <Link href="/elofizetes" className="btn btn-primary">Csomagok</Link>
        <Link href="/belepes">Belépés</Link>
      </nav>
    </header>
  );
}
