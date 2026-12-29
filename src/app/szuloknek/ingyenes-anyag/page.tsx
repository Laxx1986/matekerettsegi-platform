import type { Metadata } from "next";
import Link from "next/link";
import { BookOpen, ListOrdered, MailCheck } from "lucide-react";
import { BrandLogo } from "@/components/brand-logo";
import { CookieSettingsButton } from "@/components/cookie-consent";
import { LEGAL } from "@/lib/legal-config";
import { LEAD_LEVELS } from "@/lib/lead";
import { turnstileSiteKey } from "@/lib/server/turnstile";
import styles from "../page.module.css";
import { LeadForm } from "./lead-form";

export const metadata: Metadata = {
  title: "Ingyenes matekos anyag szülőknek | EduUp",
  description: "Ingyenes feladatsor megoldásokkal e-mailben, matekérettségire készülő gyerekek szüleinek.",
  // Csak hirdetésből érkezőknek készült, a keresőkben nem kell megjelennie.
  robots: { index: false, follow: true }
};

const steps = [
  { icon: BookOpen, name: "Kiválasztod a szintet", text: "Középszint vagy emelt szint." },
  { icon: MailCheck, name: "Megadod az e-mail címed", text: "Ide küldjük az anyagot, és később pár levelet a felkészülésről." },
  { icon: ListOrdered, name: "Leültök vele", text: "Megnézitek együtt, mi megy már, és mivel kell még foglalkozni." }
];

export default async function LeadPage({ searchParams }: { searchParams: Promise<{ szint?: string }> }) {
  const { szint } = await searchParams;
  const initialLevel = LEAD_LEVELS.find(item => item.id === szint)?.id ?? "";

  return (
    <div className={styles.page}>
      <section className={styles.hero}>
        <div className={styles.wrap}>
          <header className={styles.top}>
            <div className="brand"><BrandLogo /></div>
          </header>
          <div className={styles.heroGrid}>
            <div>
              <p className={styles.kickerLight}>Szülőknek · ingyenes</p>
              <h1 className={styles.h1}>Nézzétek meg együtt, hol tart matekból.</h1>
              <p className={styles.lead}>
                Ha érettségire készül a gyereked, küldünk a te e-mail címedre egy ingyenes feladatsort
                megoldásokkal. Középszinten ez 12 rövid feladat, amiből látszik, melyik témakörrel érdemes kezdeni,
                emelt szinten 4 összetett feladat lépésenkénti pontozással.
              </p>
            </div>
            <div id="urlap"><LeadForm initialLevel={initialLevel} siteKey={turnstileSiteKey()} /></div>
          </div>
        </div>
      </section>

      <section className={`${styles.wrap} ${styles.narrow}`}>
        <p className={styles.kicker}>Így megy</p>
        <h2 className={styles.h2}>Három lépés, és nálad is van.</h2>
        <ol className={styles.features}>
          {steps.map(({ icon: Icon, name, text }) => (
            <li key={name}>
              <span className={styles.icon}><Icon size={20} aria-hidden="true" /></span>
              <div>
                <h3>{name}</h3>
                <p>{text}</p>
              </div>
            </li>
          ))}
        </ol>
      </section>

      <section className={styles.soft}>
        <div className={`${styles.wrap} ${styles.narrow}`}>
          <p className={styles.kicker}>És utána?</p>
          <h2 className={styles.h2}>Gyakorolhat tovább, és rögtön látja, mi megy már.</h2>
          <p className={styles.text}>
            Ismerős, amikor rákérdezel a matekra, és annyi a válasz, hogy „megy”? Az EduUp online
            gyakorlóoldalán ez hamar kiderül. Kiválasztja a témakört, beküldi a választ, és rögtön látja, jó
            lett-e. A feladatok nagy részénél lépésről lépésre végig is nézheti a megoldást, így nem kell
            napokig várnia, hogy valaki megmutassa, hol csúszott el.
          </p>
          <p className={styles.text}>
            Ha jöhet a nagyobb kör, teljes feladatsort is megírhat időre, középszinten és emelt szinten is.
            Az eredményeit témakörönként meg tudjátok nézni együtt, és ehhez neked nem kell matektanárnak lenned.
          </p>
          <p className={styles.sub} style={{ fontSize: 14 }}>
            A feladatok saját mintafeladatok, mesterséges intelligencia segítségével készülnek, folyamatos
            ellenőrzés mellett.
          </p>
          <a href="#urlap" className={styles.pill}>Kérem az ingyenes anyagot</a>
        </div>
      </section>

      <footer className={styles.foot}>
        <p style={{ marginBottom: 10 }}>Kérdésed van? Írj a <a href={`mailto:${LEGAL.email}`}>{LEGAL.email}</a> címre.</p>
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
