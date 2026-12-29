"use client";

import Link from "next/link";
import { usePathname } from "next/navigation";
import { useEffect, useState } from "react";

// A követők csak hozzájárulás után, és csak akkor töltődnek be, ha az azonosítójuk be van állítva.
const GA_ID = process.env.NEXT_PUBLIC_GA_ID ?? "";
const META_ID = process.env.NEXT_PUBLIC_META_PIXEL_ID ?? "";

const KEY = "eduup-suti-hozzajarulas";
const VERSION = 1;
const MAX_AGE_MS = 365 * 24 * 60 * 60 * 1000;
export const OPEN_COOKIE_SETTINGS = "eduup:suti-beallitasok";
const NO_TRACKING = ["/admin", "/jelszo-beallitas"];

type Consent = { statistics: boolean; marketing: boolean };
type Stored = Consent & { version: number; savedAt: number };
type Tracked = Window & { [key: string]: any };

function read(): Consent | null {
  try {
    const value = JSON.parse(window.localStorage.getItem(KEY) ?? "null") as Stored | null;
    if (!value || value.version !== VERSION || Date.now() - value.savedAt > MAX_AGE_MS) return null;
    return { statistics: value.statistics === true, marketing: value.marketing === true };
  } catch {
    return null;
  }
}

function addScript(id: string, src: string) {
  if (document.getElementById(id)) return;
  const script = document.createElement("script");
  script.id = id;
  script.async = true;
  script.src = src;
  document.head.appendChild(script);
}

function loadStatistics() {
  if (!GA_ID) return;
  const w = window as unknown as Tracked;
  if (w.gtag) return;
  w.dataLayer = w.dataLayer || [];
  w.gtag = function () { w.dataLayer.push(arguments); };
  w.gtag("js", new Date());
  w.gtag("config", GA_ID, { allow_google_signals: false });
  addScript("eduup-ga", `https://www.googletagmanager.com/gtag/js?id=${encodeURIComponent(GA_ID)}`);
}

function loadMarketing() {
  const w = window as unknown as Tracked;
  if (META_ID && !w.fbq) {
    const fbq: any = function (...args: unknown[]) { fbq.callMethod ? fbq.callMethod(...args) : fbq.queue.push(args); };
    fbq.queue = [];
    fbq.loaded = true;
    fbq.version = "2.0";
    w.fbq = fbq;
    w._fbq = fbq;
    fbq("init", META_ID);
    fbq("track", "PageView");
    addScript("eduup-meta", "https://connect.facebook.net/en_US/fbevents.js");
  }
}

function deleteTrackingCookies() {
  const host = window.location.hostname.replace(/^www\./, "");
  for (const part of document.cookie.split(";")) {
    const name = part.split("=")[0].trim();
    if (!/^(_ga|_gid|_gat|_fbp|_fbc)/.test(name)) continue;
    for (const domain of ["", `; domain=${host}`, `; domain=.${host}`]) {
      document.cookie = `${name}=; max-age=0; path=/${domain}`;
    }
  }
}

const UTM_KEY = "eduup-forras";

/** A hirdetés forrása (utm) csak statisztikai hozzájárulással tárolódik, 30 napig. */
function rememberSource() {
  const query = new URLSearchParams(window.location.search);
  const source = query.get("utm_source");
  if (!source) return;
  try {
    window.localStorage.setItem(UTM_KEY, JSON.stringify({ source, campaign: query.get("utm_campaign") ?? "", savedAt: Date.now() }));
  } catch {
    // tárolás nélkül a forrás nem kerül a rendeléshez
  }
}

export function readSource(): { utm_source?: string; utm_campaign?: string } {
  try {
    const value = JSON.parse(window.localStorage.getItem(UTM_KEY) ?? "null") as { source: string; campaign: string; savedAt: number } | null;
    if (!value || !read()?.statistics || Date.now() - value.savedAt > 30 * 24 * 60 * 60 * 1000) return {};
    return { utm_source: value.source, utm_campaign: value.campaign };
  } catch {
    return {};
  }
}

export function CookieConsent() {
  const pathname = usePathname();
  const [consent, setConsent] = useState<Consent | null>(null);
  const [view, setView] = useState<"hidden" | "banner" | "settings">("hidden");
  const [draft, setDraft] = useState<Consent>({ statistics: false, marketing: false });

  useEffect(() => {
    const stored = read();
    setConsent(stored);
    if (stored) setDraft(stored);
    else setView("banner");

    function open() {
      setDraft(read() ?? { statistics: false, marketing: false });
      setView("settings");
    }
    window.addEventListener(OPEN_COOKIE_SETTINGS, open);
    return () => window.removeEventListener(OPEN_COOKIE_SETTINGS, open);
  }, []);

  useEffect(() => {
    if (!consent || NO_TRACKING.some(prefix => pathname.startsWith(prefix))) return;
    if (consent.statistics) { rememberSource(); loadStatistics(); }
    if (consent.marketing) loadMarketing();
  }, [consent, pathname]);

  function save(next: Consent) {
    const withdrawn = Boolean(consent && ((consent.statistics && !next.statistics) || (consent.marketing && !next.marketing)));
    try {
      const stored: Stored = { ...next, version: VERSION, savedAt: Date.now() };
      window.localStorage.setItem(KEY, JSON.stringify(stored));
    } catch {
      // ha a böngésző nem enged tárolni, a döntés csak erre a látogatásra érvényes
    }
    setConsent(next);
    setDraft(next);
    setView("hidden");
    if (withdrawn) {
      deleteTrackingCookies();
      if (!next.statistics) window.localStorage.removeItem(UTM_KEY);
      window.location.reload();
    }
  }

  if (view === "hidden") return null;

  return (
    <div className="cookie-notice" role="dialog" aria-label="Süti beállítások">
      {view === "banner" ? (
        <p>
          A működéshez szükséges sütiket mindig használjuk. Statisztikai és marketing sütit csak akkor, ha
          hozzájárulsz. <Link href="/sutik">Részletek</Link>
        </p>
      ) : (
        <div className="cookie-options">
          <label>
            <input type="checkbox" checked disabled />
            <span><strong>Szükséges.</strong> Belépés és fizetés. Nem kapcsolható ki.</span>
          </label>
          <label>
            <input type="checkbox" checked={draft.statistics} onChange={e => setDraft({ ...draft, statistics: e.target.checked })} />
            <span><strong>Statisztikai.</strong> Látogatottság mérése (Google Analytics) és a hirdetés forrásának megjegyzése.</span>
          </label>
          <label>
            <input type="checkbox" checked={draft.marketing} onChange={e => setDraft({ ...draft, marketing: e.target.checked })} />
            <span><strong>Marketing.</strong> Hirdetések mérése és célzása (Meta).</span>
          </label>
          <Link href="/sutik">Részletek</Link>
        </div>
      )}
      <div className="cookie-actions">
        <button type="button" className="btn btn-primary" onClick={() => save({ statistics: true, marketing: true })}>Mindet elfogadom</button>
        <button type="button" className="btn btn-primary" onClick={() => save({ statistics: false, marketing: false })}>Csak a szükségesek</button>
        {view === "banner"
          ? <button type="button" className="btn btn-outline" onClick={() => setView("settings")}>Beállítások</button>
          : <button type="button" className="btn btn-outline" onClick={() => save(draft)}>Kijelöltek mentése</button>}
      </div>
    </div>
  );
}

export function CookieSettingsButton() {
  return (
    <button type="button" className="link-button" onClick={() => window.dispatchEvent(new Event(OPEN_COOKIE_SETTINGS))}>
      Süti beállítások
    </button>
  );
}
