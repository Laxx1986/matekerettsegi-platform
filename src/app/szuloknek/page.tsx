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
import { unlockSummary } from "@/lib/unlock";
import { priceTerms, priceTitle } from "@/lib/price-label";
import { PriceNote } from "@/components/price-note";
import { LevelTabs } from "@/components/level-picker";
import { PriceTag } from "@/components/price-tag";
import { faqItems, landingContent, lines } from "@/lib/landing-content";
import { loadPublicPlans, type PublicPlan } from "@/lib/server/pricing";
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

const ORDER = "/szuloknek/rendeles";

async function loadPlans(): Promise<PublicPlan[]> {
  try {
    return await loadPublicPlans();
  } catch (error) {
    console.error("Szülői oldal árai:", error);
    return [];
  }
}

async function loadContent() {
  try {
    const { data } = await createAdminClient().from("landing_content").select("content").eq("page", "szuloknek").maybeSingle();
    return landingContent(data?.content);
  } catch {
    return landingContent(null);
  }
}

const forint = (amount: number) => `${new Intl.NumberFormat("hu-HU").format(amount)} Ft`;

const situationIcons = [ThumbsUp, CalendarClock, SearchX, HandHelping];
const featureIcons = [BookOpen, ClipboardList, CircleCheck, ListOrdered, CalendarDays, ChartColumn];

export default async function ParentLandingPage() {
  const [plans, t] = await Promise.all([loadPlans(), loadContent()]);
  const situations = situationIcons.map((icon, i) => ({ icon, quote: t[`situations.${i}.quote`], text: t[`situations.${i}.text`] }));
  const features = featureIcons.map((icon, i) => ({ icon, name: t[`features.${i}.name`], text: t[`features.${i}.text`] }));
  const gains = lines(t["home.gains"]);
  const fits = lines(t["fit.items"]);
  const notFits = lines(t["notfit.items"]);
  const faq = faqItems(t);
  const lowest = plans.length
    ? Math.min(...plans.flatMap(plan => plan.billing_prices.map(price => price.amount_huf)))
    : null;

  return (
    <div className={styles.page}>
      <section className={styles.hero}>
        <div className={styles.wrap}>
          <header className={styles.top}>
            <div className="brand"><BrandLogo /></div>
            <a href={ORDER} className={styles.join}>Elkezdjük</a>
          </header>

          <div className={styles.heroGrid}>
            <div>
              <p className={styles.kickerLight}>{t["hero.kicker"]}</p>
              <h1 className={styles.h1}>{t["hero.title"]}</h1>
              <p className={styles.lead}>{t["hero.lead"]}</p>
              <a href={ORDER} className={styles.pill}>{t.cta} <ArrowRight size={18} aria-hidden="true" /></a>
              {lowest !== null && <p className={styles.under}>Már {forint(lowest)}-tól.</p>}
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
              <figcaption>Így néz ki egy feladat</figcaption>
            </figure>
          </div>

          <a href="#otthon" className={styles.down} aria-label="Tovább"><ArrowDown size={18} aria-hidden="true" /></a>
        </div>
      </section>

      <section id="otthon" className={styles.wrap}>
        <p className={styles.kicker}>{t["situations.kicker"]}</p>
        <h2 className={styles.h2}>{t["situations.title"]}</h2>
        <div className={styles.situations}>
          {situations.map(({ icon: Icon, quote, text }) => (
            <article key={quote}>
              <Icon size={26} aria-hidden="true" />
              <h3>{quote}</h3>
              <p>{text}</p>
            </article>
          ))}
        </div>
        <p className={styles.after}>{t["situations.after"]}</p>
      </section>

      <section className={styles.dark}>
        <div className={`${styles.wrap} ${styles.narrow}`}>
          <p className={styles.kickerLight}>{t["about.kicker"]}</p>
          <h2 className={styles.h2}>{t["about.title"]}</h2>
          <p className={styles.text}>{t["about.text"]}</p>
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
        <p className={styles.kicker}>{t["features.kicker"]}</p>
        <h2 className={styles.h2}>{t["features.title"]}</h2>
        <a href={ORDER} className={`${styles.pill} ${styles.pillNavy}`}>{t.cta} <ArrowRight size={18} aria-hidden="true" /></a>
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
          <p className={styles.kicker}>{t["home.kicker"]}</p>
          <h2 className={styles.h2}>{t["home.title"]}</h2>
          <p className={styles.text}>{t["home.text"]}</p>
          <ul className={styles.gains}>
            {gains.map(item => (
              <li key={item}><CircleCheck size={20} aria-hidden="true" />{item}</li>
            ))}
          </ul>
        </div>
      </section>

      <section className={`${styles.wrap} ${styles.fitGrid}`}>
        <div className={styles.fitCard}>
          <h2><CircleCheck size={24} aria-hidden="true" />{t["fit.title"]}</h2>
          <ul>
            {fits.map(item => <li key={item}><Check size={17} aria-hidden="true" />{item}</li>)}
          </ul>
        </div>
        <div className={`${styles.fitCard} ${styles.notFit}`}>
          <h2><MessageCircleQuestion size={24} aria-hidden="true" />{t["notfit.title"]}</h2>
          <ul>
            {notFits.map(item => <li key={item}><CircleX size={17} aria-hidden="true" />{item}</li>)}
          </ul>
        </div>
      </section>

      <section className={styles.dark}>
        <div className={`${styles.wrap} ${styles.narrow} ${styles.center}`}>
          <p className={styles.kickerLight}>{t["now.kicker"]}</p>
          <h2 className={styles.h2}>{t["now.title"]}</h2>
          <p className={styles.text}>{t["now.text"]}</p>
          <a href={ORDER} className={styles.pill}>{t.cta} <ArrowRight size={18} aria-hidden="true" /></a>
        </div>
      </section>

      <section id="arak" className={`${styles.wrap} ${styles.center}`}>
        <p className={styles.kicker}>{t["prices.kicker"]}</p>
        <h2 className={styles.h2}>{t["prices.title"]}</h2>
        <p className={styles.sub}>{t["prices.sub"]}</p>
        {plans.length > 0 ? (
          <div className={styles.prices}>
            <LevelTabs initial="kozep" items={plans.map(plan => ({
              code: plan.code,
              name: plan.name,
              content: (
                <article className={styles.price} key={plan.id}>
                  <h3>{plan.name}</h3>
                  <div className={styles.options}>
                    {plan.billing_prices.map(price => (
                      <div key={price.id} className={`${styles.option} ${price.is_popular ? styles.popular : ""}`}>
                        {price.is_popular && <span className={styles.badge}>Legnépszerűbb</span>}
                        <h4 className={styles.optionName}>{priceTitle(price)}</h4>
                        <PriceTag amount={price.amount_huf} regular={price.regular_huf} lowest={price.lowest_huf} promoEndsAt={price.promo_ends_at} className={styles.amount} />
                        <p className={styles.terms}>{priceTerms(price)}</p>
                        <PriceNote note={price.note} important={price.note_important} />
                        {price.unlock_plan && <p className={styles.terms}>{unlockSummary(price.unlock_plan)}</p>}
                        <Link href={`${ORDER}?csomag=${plan.code}&ar=${price.id}`} className={`${styles.pill} ${styles.choose} ${price.is_popular ? "" : styles.chooseOther}`} aria-label={`Ezt választom: ${plan.name}, ${priceTitle(price)}`}>
                          Ezt választom <ArrowRight size={18} aria-hidden="true" />
                        </Link>
                      </div>
                    ))}
                  </div>
                  <ul>
                    <li><Check size={17} aria-hidden="true" />A szint feladatai, témakörönként is</li>
                    <li><Check size={17} aria-hidden="true" />Teljes feladatsorok vizsgaszimulációban</li>
                    <li><Check size={17} aria-hidden="true" />Azonnali javítás és megoldás</li>
                    <li><Check size={17} aria-hidden="true" />Napi feladvány</li>
                    {plan.code === "emelt" && <li><Check size={17} aria-hidden="true" />Kvíz a szóbeli tételekhez</li>}
                  </ul>
                </article>
              )
            }))} />
          </div>
        ) : (
          <p>Az árak most nem tölthetők be. Írj a {LEGAL.email} címre.</p>
        )}
        <p className={styles.reassure}>
          <ShieldCheck size={20} aria-hidden="true" />
          Biztonságos kártyás fizetés a Stripe felületén. Az árak alanyi adómentesek.
        </p>
      </section>

      <section className={styles.soft}>
        <div className={`${styles.wrap} ${styles.narrow}`}>
          <h2 className={styles.h2}>{t["faq.heading"]}</h2>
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
          <h2 className={styles.h2}>{t["closing.title"]}</h2>
          <Link href={ORDER} className={`${styles.pill} ${styles.pillNavy}`}>{t.cta} <ArrowRight size={18} aria-hidden="true" /></Link>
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
