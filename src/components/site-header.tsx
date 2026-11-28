import Link from "next/link";

export function SiteHeader() {
  return (
    <header className="topbar">
      <Link href="/" className="brand"><span className="brand-mark">M</span><span>MatekÉrettségi</span></Link>
      <nav className="nav">
        <Link href="/feladatok">Feladatbank</Link>
        <Link href="/vizsgak">Vizsgaszimuláció</Link>
        <Link href="/feladataim">Feladataim</Link>
        <Link href="/elofizetes">Csomagok</Link>
        <Link href="/temakorok">Témakörök</Link>
        <Link href="/eredmenyeim">Eredményeim</Link>
        <Link href="/belepes" className="btn btn-primary">Belépés</Link>
      </nav>
    </header>
  );
}
