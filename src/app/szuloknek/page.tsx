import type { Metadata } from "next";
import Link from "next/link";
import { BrandLogo } from "@/components/brand-logo";
import { CookieSettingsButton } from "@/components/cookie-consent";
import { LEGAL } from "@/lib/legal-config";
import { createAdminClient } from "@/lib/supabase/admin";

const title = "Szülőknek: matek felvételi és érettségi gyakorlás | EduUp";
const description =
  "Feladatok azonnali ellenőrzéssel és lépésről lépésre levezetéssel, 8. osztályos felvételire, közép- és emelt szintű matekérettségire.";

export const metadata: Metadata = {
  title,
  description,
  openGraph: { title, description, locale: "hu_HU", type: "website" }
};

export const dynamic = "force-dynamic";

type Price = {
  amount_huf: number;
  interval: "one_time" | "month" | "three_month" | string;
  access_until: string | null;
  active: boolean;
};

type Plan = { id: string; code: string; name: string; billing_prices: Price[] };

async function loadPlans(): Promise<Plan[]> {
  try {
    // A látogató nem olvashatja közvetlenül az árakat, ezért a szerver kéri le, csak az aktívakat.
    const db = createAdminClient();
    const { data, error } = await db
      .from("billing_plans")
      .select("id,code,name,sort_order,billing_prices!inner(amount_huf,interval,access_until,active)")
      .eq("status", "active")
      .eq("billing_prices.active", true)
      .order("sort_order");
    if (error) return [];
    return ((data ?? []) as unknown as Plan[])
      .map(plan => ({
        ...plan,
        billing_prices: plan.billing_prices.filter(price => !price.access_until || new Date(price.access_until) > new Date())
      }))
      .filter(plan => plan.billing_prices.length > 0);
  } catch {
    return [];
  }
}

const forint = (amount: number) => `${new Intl.NumberFormat("hu-HU").format(amount)} Ft`;

function terms(price: Price) {
  if (price.interval === "one_time") {
    const until = price.access_until
      ? new Intl.DateTimeFormat("hu-HU", { timeZone: "Europe/Budapest", year: "numeric", month: "long", day: "numeric" })
          .format(new Date(price.access_until))
      : null;
    return until
      ? `Egyszer kell fizetni, nem újul meg. A hozzáférés eddig tart: ${until}`
      : "Egyszer kell fizetni, nem újul meg.";
  }
  const period = price.interval === "three_month" ? "3 havonta" : "havonta";
  return `A díjat ${period} vonjuk le, az előfizetés automatikusan megújul, és bármikor le tudod mondani.`;
}

const steps = [
  {
    title: "Kiválasztja, mivel foglalkozik",
    text: "Lehet egy témakör, egyetlen feladat vagy egy egész feladatsor, attól függ, mennyi ideje van aznap."
  },
  {
    title: "Megoldja és beküldi",
    text: "Az oldal rögtön megmondja, jó-e a válasz. Nem kell megvárnia, hogy valaki ráérjen kijavítani."
  },
  {
    title: "Megnézi, hogyan kellett volna",
    text: "Minden feladathoz van levezetés, lépésről lépésre, azzal együtt, hogy miért úgy érdemes megoldani."
  }
];

const faq = [
  {
    q: "Melyik vizsgára lehet vele készülni?",
    a: "Matematikából a 8. osztályos központi felvételire, a középszintű és az emelt szintű érettségire. Egy csomag egy szintre szól, a megfelelőt kell kiválasztani."
  },
  {
    q: "Ki regisztráljon, ha még nincs 18 éves?",
    a: "Te. A fiókot szülőként hozod létre, a gyereked pedig a te felügyeleteddel használja."
  },
  {
    q: "Telefonon is működik?",
    a: "Igen, a böngészőben fut telefonon, tableten és számítógépen is, nem kell hozzá alkalmazást letölteni."
  },
  {
    q: "Látom szülőként, mit csinált?",
    a: "Külön szülői felület nincs. A gyereked fiókjában az Eredményeim oldal témakörönként mutatja a helyes válaszok arányát, ezt együtt is meg tudjátok nézni."
  },
  {
    q: "Hogyan lehet lemondani az automatikusan megújuló előfizetést?",
    a: "A Csomagok menüpontban, az „Előfizetés kezelése” gombbal. A már kifizetett időszak végéig megmarad a hozzáférés, utána nem vonunk le többet."
  },
  {
    q: "Mi van, ha meggondoljuk magunkat?",
    a: "A vásárlástól számított 14 napon belül elállhatsz. Ha kérted, hogy a hozzáférés azonnal induljon, az addig eltelt időre arányos díjat kell fizetni. Pénzvisszafizetési garanciát ezen felül nem vállalunk."
  }
];

export default async function ParentLandingPage() {
  const plans = await loadPlans();

  return (
    <div className="shell sales">
      <header className="sales-header container">
        <Link href="/" className="brand" aria-label="EduUp kezdőlap"><BrandLogo /></Link>
        <a href="#csomagok" className="btn btn-outline">Csomagok</a>
      </header>

      <main className="container sales-main">
        <section className="sales-hero">
          <div className="eyebrow">Szülőknek · matek felvételi és érettségi</div>
          <h1>Matekvizsgára készül a gyereked? Adj neki egy helyet, ahol tényleg tud gyakorolni.</h1>
          <p className="lead">
            Az EduUp oldalán feladatokat old meg, rögtön kiderül, jó-e a válasza, és ha elakad, lépésről lépésre
            végig tudja nézni a megoldást.
          </p>
          <div className="hero-actions sales-actions">
            <Link href="/belepes?mod=regisztracio" className="btn btn-primary">Kipróbáljuk ingyen</Link>
            <a href="#csomagok" className="btn btn-outline">Megnézem az árakat</a>
          </div>
        </section>

        <section className="sales-letter">
          <p>Szia!</p>
          <p>
            Ha ezt olvasod, valószínűleg van otthon valaki, aki hamarosan matekból vizsgázik. Ilyenkor szülőként
            szívesen segítenél, csak nem mindig egyszerű. A logaritmust kevesen magyarázzák el fejből vacsora
            közben :) A különóra pedig sokat segíthet, de két alkalom között is gyakorolni kell valamin.
          </p>
          <p>
            Matekból az visz előre, ha az ember újra és újra feladatot old meg, és hamar megtudja, hol rontotta el.
            A bökkenő egy dolog: ehhez kell elég feladat, kell hozzá megoldás, és kell valami, ami rögtön
            visszajelez. Az EduUp oldalán ezt a hármat egy helyen találja meg.
          </p>
          <p>
            Neked közben nem kell matektanárnak lenned. Elég, ha néha leültök, és megnézitek, melyik témakör megy
            már neki, és melyikkel érdemes még foglalkozni.
          </p>
        </section>

        <section className="sales-section">
          <h2>Így néz ki egy gyakorlás</h2>
          <ol className="sales-steps">
            {steps.map((step, index) => (
              <li className="card" key={step.title}>
                <span className="pill">{index + 1}.</span>
                <h3>{step.title}</h3>
                <p className="muted">{step.text}</p>
              </li>
            ))}
          </ol>
        </section>

        <section className="sales-section sales-letter">
          <h2>Mit kap az előfizetéssel?</h2>
          <ul className="sales-list">
            <li>A választott szint összes feladatát, témakörönként rendezve.</li>
            <li>Teljes feladatsorokat, amikkel a vizsgahelyzetet is ki lehet próbálni.</li>
            <li>Lépésről lépésre levezetést minden feladathoz.</li>
            <li>Minden nap egy új feladványt, ha csak egy kicsit szeretne gondolkodni.</li>
            <li>Emelt szinten kvízt a szóbeli tételekhez is.</li>
            <li>Egy eredményoldalt, ahol látszik, melyik témakörben hogyan teljesít.</li>
          </ul>
        </section>

        <section className="sales-section sales-try card">
          <h2>Előbb próbáljátok ki</h2>
          <p>
            Ingyenes regisztráció után mindhárom szinten vár egy 3 feladatos mintafeladatsor, időkorlát nélkül.
            Nem kell hozzá bankkártya. Nézzétek meg együtt, tetszik-e neki, és csak utána döntsetek.
          </p>
          <Link href="/belepes?mod=regisztracio" className="btn btn-primary">Kipróbáljuk ingyen</Link>
        </section>

        <section className="sales-section" id="csomagok">
          <h2>Mennyibe kerül?</h2>
          {plans.length > 0 ? (
            <>
              <div className="grid grid-3">
                {plans.map(plan => (
                  <article className="card sales-plan" key={plan.id}>
                    <h3>{plan.name}</h3>
                    {plan.billing_prices.map(price => (
                      <div key={`${price.interval}-${price.amount_huf}`}>
                        <div className="sales-price">{forint(price.amount_huf)}</div>
                        <p className="muted">{terms(price)}</p>
                      </div>
                    ))}
                    <Link href={`/elofizetes#${plan.code}`} className="btn btn-primary">Ezt választom</Link>
                  </article>
                ))}
              </div>
              <p className="small muted">Az árak alanyi adómentesek, ÁFÁ-t nem tartalmaznak.</p>
            </>
          ) : (
            <p>
              Az aktuális árakat a <Link href="/elofizetes">Csomagok oldalon</Link> találod.
            </p>
          )}
        </section>

        <section className="sales-section sales-letter">
          <h2>Amit jó, ha előre tudsz</h2>
          <p>
            Ez gyakorlófelület. Élő tanár és elméleti tananyag nincs benne, a különórát vagy az iskolai órát nem
            váltja ki. A feladatok és a levezetések mesterséges intelligencia segítségével készülnek, ezek
            mintafeladatok, nem a hivatalos vizsgasorok. Ha valamelyikben hibát láttok, írjatok, és kijavítjuk.
          </p>
          <p>Jegyet vagy pontszámot nem tudok ígérni. Azt tudom adni, hogy legyen min gyakorolnia.</p>
        </section>

        <section className="sales-section">
          <h2>Kérdések, amik fel szoktak merülni</h2>
          <div className="parent-faq">
            {faq.map(item => (
              <details key={item.q}>
                <summary>{item.q}</summary>
                <p>{item.a}</p>
              </details>
            ))}
          </div>
        </section>

        <section className="sales-section sales-letter">
          <p>
            Ha bizonytalan vagy, kezdjétek az ingyenes mintával. Ha kérdésed van, írj a{" "}
            <a href={`mailto:${LEGAL.email}`}>{LEGAL.email}</a> címre.
          </p>
          <p>
            Szép napot kívánok,
            <br />
            Detti
          </p>
          <div className="hero-actions sales-actions">
            <Link href="/belepes?mod=regisztracio" className="btn btn-primary">Kipróbáljuk ingyen</Link>
            <a href="#csomagok" className="btn btn-outline">Megnézem az árakat</a>
          </div>
        </section>
      </main>

      <footer className="footer">
        <div className="container">
          <nav aria-label="Jogi információk" className="sales-legal">
            <Link href="/aszf">ÁSZF</Link>
            <Link href="/adatkezeles">Adatkezelés</Link>
            <Link href="/sutik">Sütik</Link>
            <CookieSettingsButton />
            <Link href="/impresszum">Impresszum</Link>
          </nav>
        </div>
      </footer>
    </div>
  );
}
