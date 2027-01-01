"use client";

import { readSource } from "@/components/cookie-consent";
import Link from "next/link";
import { useEffect, useState } from "react";
import { createClient } from "@/lib/supabase/client";
import { SiteHeader } from "@/components/site-header";
import { SiteFooter } from "@/components/site-footer";
import { LevelPicker } from "@/components/level-picker";
import { priceTerms, priceTitle } from "@/lib/price-label";
import { PriceTag } from "@/components/price-tag";

type Price = {
  id: string;
  amount_huf: number;
  regular_huf: number | null;
  lowest_huf: number;
  promo_ends_at: string | null;
  currency: string;
  interval: string;
  interval_count: number;
  access_until: string | null;
  active: boolean;
  name: string | null;
  duration_months: number | null;
  is_popular: boolean;
};

type Plan = {
  id: string;
  code: string;
  name: string;
  description: string | null;
  sort_order: number;
  access_exam_types: string[];
  billing_prices: Price[];
};

type Subscription = {
  status: string;
  plan_code: string | null;
  current_period_end: string | null;
  cancel_at_period_end: boolean;
  stripe_subscription_id: string | null;
};

type AccessGrant = {
  id: string;
  access_level: string;
  access_until: string | null;
  reason: string | null;
  created_at: string;
};

const PLAN_LABEL: Record<string, string> = {
  felveteli: "Központi felvételi",
  kozep: "Középszintű érettségi",
  emelt: "Emelt szintű érettségi"
};

const STATUS_LABEL: Record<string, string> = {
  active: "Aktív",
  trialing: "Próbaidőszak",
  past_due: "Fizetés függőben",
  canceled: "Lemondva",
  incomplete: "Nem fejeződött be"
};

function formatPrice(amount: number) {
  return `${Number(amount).toLocaleString("hu-HU")} Ft`;
}

function formatDate(value: string) {
  return new Date(value).toLocaleDateString("hu-HU", {
    year: "numeric",
    month: "long",
    day: "numeric"
  });
}

function categoryLabel(plan: Plan) {
  if (plan.code === "felveteli") return "8. osztályos központi felvételi";
  if (plan.code === "kozep") return "Középszintű matematikaérettségi";
  if (plan.code === "emelt") return "Emelt szintű matematikaérettségi";
  return plan.access_exam_types.includes("kozepiskolai_felveteli") ? "Középiskolai felvételi" : "Matematikaérettségi";
}

function categoryClass(code: string) {
  if (code === "felveteli") return "plan-card plan-felveteli";
  if (code === "emelt") return "plan-card plan-emelt";
  return "plan-card plan-kozep";
}

export default function SubscriptionPage() {
  const [level, setLevel] = useState("kozep");
  const [plans, setPlans] = useState<Plan[]>([]);
  const [accepted, setAccepted] = useState(false);
  const [role, setRole] = useState<string | null>(null);
  const [subscription, setSubscription] = useState<Subscription | null>(null);
  const [manualGrants, setManualGrants] = useState<AccessGrant[]>([]);
  const [message, setMessage] = useState("");
  const [busyPrice, setBusyPrice] = useState("");
  const [loading, setLoading] = useState(true);
  const [status, setStatus] = useState<string | null>(null);
  const hasActiveSubscription = Boolean(subscription
    && ["active", "trialing", "past_due"].includes(subscription.status)
    && (!subscription.current_period_end || new Date(subscription.current_period_end) > new Date()));
  const hasCurrentAccess = manualGrants.length > 0 || hasActiveSubscription;

  useEffect(() => {
    setStatus(new URLSearchParams(window.location.search).get("status"));
    async function load() {
      const supabase = createClient();
      const { data: { user } } = await supabase.auth.getUser();

      if (user) {
        const { data: profile } = await supabase.from("profiles").select("role").eq("id", user.id).maybeSingle();
        setRole(profile?.role ?? null);

        if (profile?.role === "user") {
          const response = await fetch("/api/billing/status");
          if (response.ok) {
            const json = await response.json();
            setSubscription(json.subscription);
            setManualGrants(json.manual_access_grants ?? []);
          }
        }
      }

      const response = await fetch("/api/billing/plans");
      const json = await response.json();
      if (!response.ok) throw new Error(json.error ?? "A csomagok nem tölthetők be.");
      setPlans((json.plans ?? []).filter((plan: Plan) => ["felveteli", "kozep", "emelt"].includes(plan.code)));
      setLoading(false);
    }

    load().catch((error) => {
      setMessage(error instanceof Error ? error.message : "A csomagok betöltése sikertelen.");
      setLoading(false);
    });
  }, []);

  async function checkout(priceId: string, amount: number) {
    if (!accepted) {
      setMessage("A vásárláshoz fogadd el az ÁSZF-et, és jelöld be a digitális tartalomra vonatkozó nyilatkozatot.");
      return;
    }
    if (role !== "user") {
      setMessage(role
        ? "Ezzel a fiókkal jelenleg nem vásárolható előfizetés."
        : "A vásárláshoz előbb jelentkezz be vagy hozz létre egy fiókot.");
      return;
    }

    setBusyPrice(priceId);
    setMessage("");

    try {
      const response = await fetch("/api/stripe/checkout", {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({ price_id: priceId, expected_amount: amount, ...readSource() })
      });
      const json = await response.json();
      if (!response.ok) throw new Error(json.error ?? "A fizetés nem indítható el.");
      if (!json.url) throw new Error("A Stripe Checkout URL nem érkezett meg.");
      window.location.href = json.url;
    } catch (error) {
      setMessage(error instanceof Error ? error.message : "A fizetés indítása sikertelen.");
    } finally {
      setBusyPrice("");
    }
  }

  return (
    <div className="shell">
      <SiteHeader />
      <main className="container" style={{ paddingBottom: 48 }}>
        <section className="hero-premium" style={{ gridTemplateColumns: "minmax(0,1fr)", marginTop: 28, padding: "42px clamp(24px,5vw,58px)" }}>
          <div className="hero-copy">
            <div className="eyebrow">EduUp · hozzáférés</div>
            <h1 style={{ maxWidth: 850, fontSize: "clamp(36px,5vw,54px)" }}>
              Válaszd ki a <span className="hero-gradient-text">felkészülési csomagodat.</span>
            </h1>
            <p className="lead" style={{ maxWidth: 780 }}>
              Csak azért a szintért fizetsz, amelyikre készülsz. A csomag aktív időszakában az adott szint teljes feladatbankját, témaköreit és vizsgaszimulációit használhatod.
            </p>
            <div className="task-meta" style={{ marginTop: 18 }}>
              <span>✓ Egyszeri fizetés</span><span>·</span>
              <span>✓ Nem újul meg</span><span>·</span>
              <span>✓ Több időtartam</span>
            </div>
          </div>
        </section>

        {status === "success" && (
          <div className="callout" style={{ marginTop: 18 }}>
            Köszönjük! A fizetésed feldolgozása folyamatban van. Amint a Stripe visszaigazolja, a hozzáférésed itt jelenik meg. Ha pár perc múlva sem látod, frissítsd az oldalt.
          </div>
        )}
        {status === "cancelled" && (
          <div className="callout" style={{ marginTop: 18 }}>A fizetést megszakítottad. A csomagot később is kiválaszthatod.</div>
        )}
        {message && <div className="callout" style={{ marginTop: 18 }}>{message}</div>}

        {subscription && subscription.status !== "inactive" && (
          <section className="card panel-glow" style={{ marginTop: 24 }}>
            <div className="row" style={{ flexWrap: "wrap" }}>
              <div>
                <div className="eyebrow">Saját hozzáférés</div>
                <h2 style={{ marginTop: 7 }}>{hasActiveSubscription ? "Aktív csomagod" : "Korábbi csomagod"}</h2>
                <p className="muted" style={{ margin: "7px 0 0", fontSize: 13 }}>Kategória: {PLAN_LABEL[subscription.plan_code ?? ""] ?? "nincs megadva"}</p>
              </div>
              <span className={`pill ${subscription.status === "active" || subscription.status === "trialing" ? "pill-green" : "pill-amber"}`}>{STATUS_LABEL[subscription.status] ?? subscription.status}</span>
            </div>
            {subscription.current_period_end && (
              <p className="topic-desc" style={{ marginTop: 15 }}>
                Hozzáférés vége: {formatDate(subscription.current_period_end)}
                {subscription.cancel_at_period_end ? " · a megújítás lemondásra ütemezve" : ""}
              </p>
            )}
            {subscription.stripe_subscription_id && (
              <button
                className="btn btn-outline"
                style={{ marginTop: 8 }}
                onClick={async () => {
                  setMessage("");
                  try {
                    const response = await fetch("/api/stripe/portal", { method: "POST" });
                    const json = await response.json();
                    if (!response.ok) throw new Error(json.error ?? "A kezelőfelület nem nyitható meg.");
                    window.location.href = json.url;
                  } catch (error) {
                    setMessage(error instanceof Error ? error.message : "Az előfizetés kezelése nem sikerült.");
                  }
                }}
              >
                Előfizetés kezelése
              </button>
            )}
          </section>
        )}


        {manualGrants.length > 0 && (
          <section className="card panel-glow" style={{ marginTop: 24 }}>
            <div className="eyebrow">Adminisztrátori hozzáférés</div>
            <h2 style={{ marginTop: 8 }}>Ingyenes hozzáférésed aktív</h2>
            <p className="topic-desc" style={{ marginTop: 8 }}>
              Ezt a hozzáférést a platform adminisztrátora biztosította számodra.
            </p>
            <div className="task-list" style={{ marginTop: 14 }}>
              {manualGrants.map((grant) => (
                <div className="task-row" key={grant.id}>
                  <div>
                    <div className="task-title">
                      {grant.access_level === "felveteli" ? "Központi felvételi" : grant.access_level === "emelt" ? "Emelt szintű érettségi" : "Középszintű érettségi"}
                    </div>
                    <div className="task-meta">
                      {grant.access_until ? `Érvényes eddig: ${formatDate(grant.access_until)}` : "Lejárat nélküli hozzáférés"}
                    </div>
                  </div>
                  <span className="pill pill-green">Ingyenes hozzáférés</span>
                </div>
              ))}
            </div>
          </section>
        )}

        {hasCurrentAccess ? (
          <div className="callout" style={{ marginTop: 24 }}>
            Van aktív hozzáférésed, ezért új csomagot most nem kell vásárolnod. A lejárat után itt tudsz újat választani.
          </div>
        ) : (
          <>
        <section className="section-heading">
          <div className="section-kicker">Három cél · három hozzáférés</div>
          <h2>Találd meg a neked megfelelő csomagot</h2>
          <p className="section-intro">A kategóriák külön csomagok. Aktív hozzáférés mellett másik kategóriára nem lehet váltani; új csomagot a jelenlegi hozzáférés lejárta után vásárolhatsz.</p>
        </section>

        {loading ? (
          <div className="card muted">Csomagok betöltése…</div>
        ) : plans.length === 0 ? (
          <div className="card">
            <h3>Még nincsenek elérhető csomagok</h3>
            <p className="topic-desc" style={{ marginTop: 9 }}>Az aktív előfizetési lehetőségek hamarosan megjelennek ezen az oldalon.</p>
          </div>
        ) : (
          <section>
            <LevelPicker levels={plans} value={plans.some(p => p.code === level) ? level : plans[0].code} onChange={setLevel} />
            {plans.filter(p => p.code === (plans.some(x => x.code === level) ? level : plans[0].code)).map((plan) => {
              const prices = (plan.billing_prices ?? []).filter((price) => price.active);
              return (
                <article className={categoryClass(plan.code)} id={plan.code} key={plan.id}>
                  <div className="row" style={{ alignItems: "flex-start", gap: 10 }}>
                    <div>
                      <div className="eyebrow">{categoryLabel(plan)}</div>
                      <h2 style={{ marginTop: 9 }}>{plan.name}</h2>
                    </div>
                    <span className="pill">Hozzáférés</span>
                  </div>
                  <p className="plan-description">{plan.description ?? "Gyakorlás és felkészülés a választott vizsgatípusra."}</p>
                  <div className="plan-meta">A csomag az alábbi lehetőségekkel érhető el:</div>
                  <div className="plan-prices">
                    {prices.map((price) => (
                      <div className={`plan-price-option${price.is_popular ? " plan-price-popular" : ""}`} key={price.id}>
                        {price.is_popular && <span className="plan-popular-badge">Legnépszerűbb</span>}
                        <div className="plan-option-name">{priceTitle(price)}</div>
                        <div className="row" style={{ alignItems: "baseline", gap: 8 }}>
                          <PriceTag amount={price.amount_huf} regular={price.regular_huf} lowest={price.lowest_huf} promoEndsAt={price.promo_ends_at} className="plan-price" />
                        </div>
                        <div className="plan-meta">{priceTerms(price)}</div>
                        {role ? (
                        <button
                          className="btn btn-primary plan-buy"
                          disabled={!!busyPrice || role !== "user" || hasCurrentAccess}
                          onClick={() => checkout(price.id, price.amount_huf)}
                        >
                          {hasCurrentAccess ? "Már van aktív hozzáférésed" : busyPrice === price.id ? "Stripe megnyitása…" : "Csomag kiválasztása"}
                        </button>
                        ) : (
                          <Link href="/belepes?next=/elofizetes" className="btn btn-primary plan-buy">Belépés a vásárláshoz</Link>
                        )}
                      </div>
                    ))}
                    {!prices.length && <p className="muted small">Ehhez a kategóriához jelenleg nincs aktív ár.</p>}
                  </div>
                </article>
              );
            })}
          </section>
        )}

        {!role && (
          <div className="demo-banner" style={{ marginTop: 24 }}>
            <div>
              <strong style={{ color: "#e7ebff" }}>Még nincs fiókod?</strong>
              <p>Regisztrálj, majd válaszd ki a számodra megfelelő hozzáférést.</p>
            </div>
            <Link href="/belepes" className="btn btn-outline">Belépés vagy regisztráció →</Link>
          </div>
        )}
        {role === "user" && (
          <label className="callout small" style={{ marginTop: 24, display: "flex", gap: 10, alignItems: "flex-start", lineHeight: 1.7 }}>
            <input type="checkbox" checked={accepted} onChange={event => setAccepted(event.target.checked)} style={{ marginTop: 4 }} />
            <span>
              Elfogadom az <Link href="/aszf" target="_blank" style={{ color: "var(--brand)" }}>ÁSZF</Link>-et. Kérem, hogy a hozzáférés a fizetés után azonnal induljon. Tudomásul veszem, hogy ha 14 napon belül elállok, az addig eltelt időre arányos díjat fizetek, ahogy az ÁSZF 6. pontja részletezi. Elmúltam 18 éves, vagy szülő, gondviselő vagyok.
            </span>
          </label>
        )}

        <div className="callout" style={{ marginTop: 24 }}>
          A bankkártyás fizetést a Stripe kezeli. A hozzáférés státuszát a sikeres fizetésről érkező szerveroldali visszaigazolás frissíti.
        </div>
          </>
        )}
      </main>
      <SiteFooter />
    </div>
  );
}
