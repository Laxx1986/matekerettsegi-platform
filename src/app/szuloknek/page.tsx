import type { Metadata } from "next";
import Link from "next/link";
import {
  ArrowDown,
  ArrowRight,
  BookOpen,
  CalendarClock,
  CalendarDays,
  ChartColumn,
  Check,
  CircleCheck,
  CircleX,
  ClipboardList,
  HandHelping,
  ListOrdered,
  MessageCircleQuestion,
  SearchX,
  ShieldCheck,
  ThumbsUp
} from "lucide-react";
import { BrandLogo } from "@/components/brand-logo";
import { CookieSettingsButton } from "@/components/cookie-consent";
import { SolutionView } from "@/components/solution-view";
import { LEGAL } from "@/lib/legal-config";
import { createAdminClient } from "@/lib/supabase/admin";
import styles from "./page.module.css";

const title = "Szülőknek: matekgyakorlás felvételire és érettségire | EduUp";
const description =
  "Feladatok azonnali javítással és lépésről lépésre megoldással, 8. osztályos felvételire, közép- és emelt szintű matekérettségire.";

export const metadata: Metadata = {
  title,
  description,
  openGraph: { title, description, locale: "hu_HU", type: "website" }
};

export const dynamic = "force-dynamic";

const REGISTER = "/belepes?mod=regisztracio";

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
    if (!price.access_until) return "Egyszeri fizetés, nem előfizetés.";
    const until = new Intl.DateTimeFormat("hu-HU", {
      timeZone: "Europe/Budapest",
      year: "numeric",
      month: "long",
      day: "numeric"
    }).format(new Date(price.access_until));
    return `Egyszeri fizetés, nem előfizetés. A hozzáférés utolsó napja: ${until}`;
  }
  const period = price.interval === "three_month" ? "3 havonta" : "havonta";
  return `Előfizetés, ${period} megújul, és bármikor lemondható.`;
}

const situations = [
  {
    icon: ThumbsUp,
    quote: "„Jól megy.”",
    text: "Csak azt nem tudni, melyik témakör megy tényleg, és melyiknél bizonytalan még."
  },
  {
    icon: CalendarClock,
    quote: "„Majd hétvégén gyakorlok.”",
    text: "A hétvége aztán elrepül, és a matek megint a végére marad."
  },
  {
    icon: SearchX,
    quote: "„Nem tudom, hol rontottam el.”",
    text: "Ha a hibát senki nem nézi meg vele időben, legközelebb ugyanúgy csinálja."
  },
  {
    icon: HandHelping,
    quote: "„Segítenél benne?”",
    text: "Szívesen segítenél, csak a logaritmust te is rég láttad utoljára."
  }
];

const features = [
  { icon: BookOpen, name: "Témakörök szerint", text: "Ami még nem megy, azt külön is gyakorolhatja." },
  { icon: ClipboardList, name: "Teljes feladatsorok", text: "Vizsgaszimuláció időre, hogy a vizsgahelyzet se érje váratlanul." },
  { icon: CircleCheck, name: "Azonnali javítás", text: "Beküldi a választ, és rögtön látja, jó lett-e." },
  { icon: ListOrdered, name: "Megoldás lépésről lépésre", text: "Ha elrontotta, végignézheti, hogyan kellett volna." },
  { icon: CalendarDays, name: "Napi feladvány", text: "Minden nap egy új, arra az estére is, amikor csak tíz perce van." },
  { icon: ChartColumn, name: "Eredmények témakörönként", text: "Látszik a helyes válaszok aránya, ezt együtt is meg tudjátok nézni." }
];

const gains = [
  "Látja, mi megy már neki, és mi nem",
  "Akkor gyakorol, amikor neki belefér",
  "Nem kell megvárnia, hogy valaki kijavítsa",
  "Bármikor ránézhetsz, hol tart"
];

const fits = [
  "a gyereked felvételire vagy matekérettségire készül",
  "azt szeretnéd, hogy rendszeresen, kisebb adagokban gyakoroljon",
  "jó, ha rögtön kiderül, hol akad el"
];

const notFits = [
  "élő tanárt keresel, aki elmagyarázza neki az anyagot",
  "videós órákat vagy elméleti tananyagot vársz",
  "garantált jegyet szeretnél"
];

const faq = [
  {
    q: "Tényleg használni fogja, vagy kifizetem, és rá se néz?",
    a: "Ezt helyette nem tudom megígérni. Azt javaslom, előbb oldjátok meg együtt az ingyenes mintát. Ha azt szívesen végigcsinálja, akkor érdemes fizetni."
  },
  {
    q: "Akkor is megéri, ha gyengébb matekból?",
    a: "Témakörönként, a saját tempójában haladhat, és a beküldött válasz után megnézheti a megoldást. Elméleti tananyag nincs az oldalon, ezért ha az alapok nagyon hiányoznak, tanári segítség is kellhet mellé."
  },
  {
    q: "Ki regisztráljon, ha még nincs 18 éves?",
    a: "Te. A fiókot szülőként hozod létre, ő pedig a te felügyeleteddel használja."
  },
  {
    q: "Hivatalos vizsgafeladatok vannak benne?",
    a: "Nem, saját mintafeladatok. A feladatok és a megoldások mesterséges intelligencia segítségével készülnek. Ha valamelyikben hibát láttok, írjatok, és kijavítjuk."
  },
  {
    q: "Telefonon is működik?",
    a: "Igen, a böngészőben fut telefonon, tableten és számítógépen is, nem kell alkalmazást letölteni."
  },
  {
    q: "Megújul magától?",
    a: "Ami előfizetés, az megújul, ami egyszeri fizetés, az nem. Ezt minden csomagnál odaírjuk az ár alá. Az előfizetést a Csomagok menüpontban, az „Előfizetés kezelése” gombbal tudod lemondani, és a kifizetett időszak végéig használható marad."
  },
  {
    q: "Mi van, ha meggondoljuk magunkat?",
    a: "A vásárlástól számított 14 napon belül elállhatsz. Ha kérted, hogy a hozzáférés azonnal induljon, az addig eltelt időre arányos díjat kell fizetni. Ezen felül pénzvisszafizetési garanciát nem vállalunk."
  }
];

export default async function ParentLandingPage() {
  const plans = await loadPlans();
  const lowest = plans.length
    ? Math.min(...plans.flatMap(plan => plan.billing_prices.map(price => price.amount_huf)))
    : null;

  return (
    <div className={styles.page}>
      <section className={styles.hero}>
        <div className={styles.wrap}>
          <header className={styles.top}>
            <Link href="/" className="brand" aria-label="EduUp kezdőlap"><BrandLogo /></Link>
            <a href="#arak" className={styles.join}>Elkezdjük</a>
          </header>

          <div className={styles.heroGrid}>
            <div>
              <p className={styles.kickerLight}>Szülőknek · felvételire és érettségire</p>
              <h1 className={styles.h1}>Könnyebb matekgyakorlás az új évben, neki is, neked is.</h1>
              <p className={styles.lead}>
                Feladatok témakörönként, teljes feladatsorok, azonnali javítás és lépésről lépésre megoldás, hogy
                januártól ő is lássa, mi megy már neki, és mivel érdemes még foglalkoznia.
              </p>
              <a href="#arak" className={styles.pill}>Elkezdjük a gyakorlást <ArrowRight size={18} aria-hidden="true" /></a>
              <p className={styles.under}>
                {lowest !== null && <>Már {forint(lowest)}-tól. </>}
                <Link href={REGISTER}>Előbb ingyen is kipróbálhatjátok</Link>, bankkártya nélkül.
              </p>
            </div>

            <figure className={styles.preview}>
              <div className="card">
                <div className={styles.previewMeta}>
                  <span className="pill">Középszint</span>
                  <span>2/b. feladat · 4 pont</span>
                </div>
                <div className={styles.previewGiven}>
                  Egy háromszög két oldala 6 cm és 10 cm hosszú, a két oldal által közbezárt szög 60°.
                </div>
                <p className={styles.previewTask}>
                  Milyen hosszú a háromszög harmadik oldala? Két tizedesjegyre kerekítve adja meg (cm)!
                </p>
                <div className={styles.previewLabel}>A válaszod</div>
                <div className={styles.previewField}>8,72</div>
                <div className={`feedback feedback-good ${styles.previewFeedback}`}>
                  <strong>Helyes válasz!</strong>
                  <div>Elért pont: <strong>4 / 4</strong></div>
                </div>
              </div>
              <figcaption>Egy feladat az ingyenes mintából</figcaption>
            </figure>
          </div>

          <a href="#otthon" className={styles.down} aria-label="Tovább"><ArrowDown size={18} aria-hidden="true" /></a>
        </div>
      </section>

      <section id="otthon" className={styles.wrap}>
        <p className={styles.kicker}>Őszintén</p>
        <h2 className={styles.h2}>Melyiket hallottad már otthon?</h2>
        <div className={styles.situations}>
          {situations.map(({ icon: Icon, quote, text }) => (
            <article key={quote}>
              <Icon size={26} aria-hidden="true" />
              <h3>{quote}</h3>
              <p>{text}</p>
            </article>
          ))}
        </div>
        <p className={styles.after}>
          Ha valamelyik ismerős volt: a gyakorláshoz feladat, megoldás és gyors visszajelzés kell. Ezt egy helyen
          megtaláljátok.
        </p>
      </section>

      <section className={styles.dark}>
        <div className={`${styles.wrap} ${styles.narrow}`}>
          <p className={styles.kickerLight}>Mi az EduUp?</p>
          <h2 className={styles.h2}>Matekgyakorló oldal, ahol rögtön jön a visszajelzés.</h2>
          <p className={styles.text}>
            Online tanulási platform a 8. osztályos központi felvételire, a középszintű és az emelt szintű
            matekérettségire. Kiválasztjátok a szintet, és a gyereked annyit gyakorol, amennyi ideje van: egy
            feladatot, egy témakört vagy egy egész feladatsort.
          </p>
          <div className={styles.stat}>
            <strong>0 Ft</strong>
            <span>a kipróbálás: mindhárom szinten vár egy 3 feladatos mintasor, időkorlát nélkül</span>
          </div>
          <figure className={styles.solution}>
            <SolutionView
              open
              markdown={"## A háromszöges feladat megoldása\n1. Koszinusztétel: c² = a² + b² − 2ab · cos γ.\n2. c² = 36 + 100 − 2 · 6 · 10 · 0,5 = 76.\n3. c = √76 ≈ 8,72 cm."}
            />
            <figcaption>A válasz beküldése után ezt is megnézheti</figcaption>
          </figure>
        </div>
      </section>

      <section className={`${styles.wrap} ${styles.narrow}`}>
        <p className={styles.kicker}>Amit kaptok</p>
        <h2 className={styles.h2}>Egy helyen minden, ami a gyakorláshoz kell.</h2>
        <a href="#arak" className={`${styles.pill} ${styles.pillNavy}`}>Elkezdjük a gyakorlást <ArrowRight size={18} aria-hidden="true" /></a>
        <ol className={styles.features}>
          {features.map(({ icon: Icon, name, text }, index) => (
            <li key={name}>
              <span className={styles.icon}><Icon size={20} aria-hidden="true" /></span>
              <div>
                <h3><span>{String(index + 1).padStart(2, "0")}</span>{name}</h3>
                <p>{text}</p>
              </div>
            </li>
          ))}
        </ol>
      </section>

      <section className={styles.soft}>
        <div className={`${styles.wrap} ${styles.narrow}`}>
          <p className={styles.kicker}>Otthon</p>
          <h2 className={styles.h2}>Neked nem kell matektanárnak lenned.</h2>
          <p className={styles.text}>
            Elég, ha néha leültök egymás mellé, és megnézitek az eredményeit. A feladatokat és a javítást mi adjuk.
          </p>
          <ul className={styles.gains}>
            {gains.map(item => (
              <li key={item}><CircleCheck size={20} aria-hidden="true" />{item}</li>
            ))}
          </ul>
        </div>
      </section>

      <section className={`${styles.wrap} ${styles.fitGrid}`}>
        <div className={styles.fitCard}>
          <h2><CircleCheck size={24} aria-hidden="true" />Nektek való, ha</h2>
          <ul>
            {fits.map(item => <li key={item}><Check size={17} aria-hidden="true" />{item}</li>)}
          </ul>
        </div>
        <div className={`${styles.fitCard} ${styles.notFit}`}>
          <h2><MessageCircleQuestion size={24} aria-hidden="true" />Nem nektek való, ha</h2>
          <ul>
            {notFits.map(item => <li key={item}><CircleX size={17} aria-hidden="true" />{item}</li>)}
          </ul>
        </div>
      </section>

      <section className={styles.dark}>
        <div className={`${styles.wrap} ${styles.narrow} ${styles.center}`}>
          <p className={styles.kickerLight}>Miért most?</p>
          <h2 className={styles.h2}>Januárban még sok minden belefér.</h2>
          <p className={styles.text}>
            Minél korábban kezdi, annál több ideje marad a nehezebb témakörökre. Érettségizőnek januárban még
            hónapjai vannak. Aki felvételire készül, annak már kevesebb az ideje, neki érdemes rögtön belevágni.
          </p>
          <a href="#arak" className={styles.pill}>Elkezdjük a gyakorlást <ArrowRight size={18} aria-hidden="true" /></a>
        </div>
      </section>

      <section id="arak" className={`${styles.wrap} ${styles.center}`}>
        <p className={styles.kicker}>Árak</p>
        <h2 className={styles.h2}>Válasszátok ki a szintet.</h2>
        <p className={styles.sub}>A választott szint minden feladata benne van, és annyit gyakorolhat, amennyit akar.</p>
        {plans.length > 0 ? (
          <div className={styles.prices}>
            {plans.map(plan => (
              <article className={styles.price} key={plan.id}>
                <h3>{plan.name}</h3>
                {plan.billing_prices.map(price => (
                  <div key={`${price.interval}-${price.amount_huf}`}>
                    <div className={styles.amount}>{forint(price.amount_huf)}</div>
                    <p className={styles.terms}>{terms(price)}</p>
                  </div>
                ))}
                <ul>
                  <li><Check size={17} aria-hidden="true" />A szint minden feladata, témakörönként is</li>
                  <li><Check size={17} aria-hidden="true" />Teljes feladatsorok vizsgaszimulációban</li>
                  <li><Check size={17} aria-hidden="true" />Azonnali javítás és megoldás</li>
                  <li><Check size={17} aria-hidden="true" />Napi feladvány</li>
                  {plan.code === "emelt" && <li><Check size={17} aria-hidden="true" />Kvíz a szóbeli tételekhez</li>}
                </ul>
                <Link href={`/elofizetes#${plan.code}`} className={styles.pill}>Ezt választom <ArrowRight size={18} aria-hidden="true" /></Link>
              </article>
            ))}
          </div>
        ) : (
          <p>Az aktuális árakat a <Link href="/elofizetes">Csomagok oldalon</Link> találod.</p>
        )}
        <p className={styles.reassure}>
          <ShieldCheck size={20} aria-hidden="true" />
          Biztonságos kártyás fizetés a Stripe felületén. Az árak alanyi adómentesek.
        </p>
      </section>

      <section className={styles.soft}>
        <div className={`${styles.wrap} ${styles.narrow}`}>
          <h2 className={styles.h2}>Gyakori kérdések</h2>
          <div className={styles.faq}>
            {faq.map(item => (
              <details key={item.q}>
                <summary>{item.q}</summary>
                <p>{item.a}</p>
              </details>
            ))}
          </div>
        </div>
      </section>

      <section className={styles.closing}>
        <div className={`${styles.wrap} ${styles.narrow} ${styles.center}`}>
          <h2 className={styles.h2}>Nézzétek meg együtt az ingyenes mintát, és utána döntsetek.</h2>
          <Link href={REGISTER} className={`${styles.pill} ${styles.pillNavy}`}>Kipróbáljuk ingyen <ArrowRight size={18} aria-hidden="true" /></Link>
          <p>Kérdésed van? Írj a <a href={`mailto:${LEGAL.email}`}>{LEGAL.email}</a> címre.</p>
        </div>
      </section>

      <footer className={styles.foot}>
        <nav aria-label="Jogi információk">
          <Link href="/aszf">ÁSZF</Link>
          <Link href="/adatkezeles">Adatkezelés</Link>
          <Link href="/sutik">Sütik</Link>
          <CookieSettingsButton />
          <Link href="/impresszum">Impresszum</Link>
        </nav>
      </footer>
    </div>
  );
}
