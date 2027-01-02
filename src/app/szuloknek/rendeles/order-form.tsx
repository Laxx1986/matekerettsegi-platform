"use client";

import Link from "next/link";
import { useState } from "react";
import { PriceNote } from "@/components/price-note";
import { LevelPicker } from "@/components/level-picker";
import { priceTerms } from "@/lib/price-label";
import { lowestLabel } from "@/lib/price-history";
import { readSource } from "@/components/cookie-consent";

export type OrderOption = { priceId: string; code: string; name: string; amount: number; regular: number | null; lowest: number; promoEndsAt: string | null; interval: string; accessUntil: string | null; title: string; popular: boolean; months: number | null; note: string | null; noteImportant: boolean; unlock: string };

const forint = (value: number) => `${value.toLocaleString("hu-HU")} Ft`;
export function OrderForm({ options, initialCode, initialPrice }: { options: OrderOption[]; initialCode: string; initialPrice: string }) {
  const [start] = useState(() => options.find(o => o.priceId === initialPrice)
    ?? options.find(o => o.code === initialCode && o.popular) ?? options.find(o => o.code === initialCode)
    ?? options.find(o => o.code === "kozep" && o.popular) ?? options[0]);
  const [priceId, setPriceId] = useState(start?.priceId ?? "");
  const [level, setLevel] = useState(start?.code ?? "");
  const levels = options.filter((o, i) => options.findIndex(x => x.code === o.code) === i);
  function chooseLevel(code: string) {
    setLevel(code);
    // Szintváltáskor az ott kiemelt ár lesz kijelölve, hogy a gombon mindig a látható csomag ára álljon.
    setPriceId((options.find(o => o.code === code && o.popular) ?? options.find(o => o.code === code))?.priceId ?? "");
  }
  const [name, setName] = useState("");
  const [email, setEmail] = useState("");
  const [emailAgain, setEmailAgain] = useState("");
  const [acceptTerms, setAcceptTerms] = useState(false);
  const [startNow, setStartNow] = useState(false);
  const [newsletter, setNewsletter] = useState(false);
  const [message, setMessage] = useState("");
  const [busy, setBusy] = useState(false);
  const selected = options.find(o => o.priceId === priceId);

  async function submit(event: React.FormEvent) {
    event.preventDefault();
    setMessage("");
    if (!selected) return setMessage("Válaszd ki a csomagot.");
    if (email.trim().toLowerCase() !== emailAgain.trim().toLowerCase()) return setMessage("A két e-mail cím nem egyezik.");
    setBusy(true);
    try {
      const response = await fetch("/api/checkout/parent", {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({ price_id: priceId, expected_amount: selected.amount, name, email, accept_terms: acceptTerms, start_now: startNow, newsletter, ...readSource() })
      });
      const json = await response.json();
      if (!response.ok) throw new Error(json.error ?? "A fizetés indítása nem sikerült.");
      window.location.assign(json.url);
    } catch (error) {
      setMessage(error instanceof Error ? error.message : "A fizetés indítása nem sikerült.");
      setBusy(false);
    }
  }

  const check = { display: "flex", gap: 8, alignItems: "flex-start", lineHeight: 1.6, marginTop: 10 } as const;
  const accent = { color: "var(--brand)" };

  return (
    <form onSubmit={submit} className="field-wrap" style={{ marginTop: 20 }}>
      <fieldset style={{ border: 0, padding: 0, margin: 0, display: "grid", gap: 10 }}>
        <legend className="label" style={{ marginBottom: 8 }}>Melyik csomagot kéred?</legend>
        <LevelPicker levels={levels} value={level} onChange={chooseLevel} />
        {options.filter(option => option.code === level).map(option => (
          <label key={option.priceId} className="card" style={{ display: "flex", gap: 12, alignItems: "flex-start", padding: 14, cursor: "pointer", borderColor: priceId === option.priceId ? "var(--brand)" : option.popular ? "var(--accent)" : undefined, borderWidth: option.popular ? 2 : undefined, background: option.popular ? "rgba(255,157,66,.12)" : undefined }}>
            <input type="radio" name="price" value={option.priceId} checked={priceId === option.priceId} onChange={() => setPriceId(option.priceId)} style={{ marginTop: 4 }} />
            <span>{option.popular && <><span className="pill" style={{ background: "var(--accent)", color: "#131f3b", fontWeight: 900 }}>Legnépszerűbb</span><br /></>}<strong>{option.name} · {option.title} · {option.regular !== null && <><s style={{ fontWeight: 400 }}>{forint(option.regular)}</s> helyett </>}{forint(option.amount)}</strong><br />{option.promoEndsAt && <><span className="small">Az akció utolsó napja: {new Intl.DateTimeFormat("hu-HU", { timeZone: "Europe/Budapest", dateStyle: "long" }).format(new Date(option.promoEndsAt))}</span><br /></>}<span className="small muted">{lowestLabel()}: {forint(option.lowest)}</span><br /><span className="small muted">{priceTerms({ interval: option.interval, duration_months: option.months, access_until: option.accessUntil })}</span><PriceNote note={option.note} important={option.noteImportant} />{option.unlock && <span className="small muted" style={{ display: "block" }}>{option.unlock}</span>}</span>
          </label>
        ))}
      </fieldset>
      <label className="label" htmlFor="name" style={{ marginTop: 14 }}>A neved (szülő vagy 18 év feletti vásárló)</label>
      <input id="name" className="field" autoComplete="name" required maxLength={100} value={name} onChange={e => setName(e.target.value)} />
      <label className="label" htmlFor="email" style={{ marginTop: 8 }}>E-mail cím (ez lesz a felhasználónév)</label>
      <input id="email" className="field" type="email" autoComplete="email" required value={email} onChange={e => setEmail(e.target.value)} />
      <label className="label" htmlFor="email2" style={{ marginTop: 8 }}>E-mail cím még egyszer</label>
      <input id="email2" className="field" type="email" autoComplete="email" required value={emailAgain} onChange={e => setEmailAgain(e.target.value)} />
      <label className="small muted" style={check}>
        <input type="checkbox" required checked={acceptTerms} onChange={e => setAcceptTerms(e.target.checked)} style={{ marginTop: 3 }} />
        <span>Elfogadom az <Link href="/aszf" target="_blank" style={accent}>ÁSZF</Link>-et, megismertem az <Link href="/adatkezeles" target="_blank" style={accent}>adatkezelési tájékoztatót</Link>, és elmúltam 18 éves.</span>
      </label>
      <label className="small muted" style={check}>
        <input type="checkbox" required checked={startNow} onChange={e => setStartNow(e.target.checked)} style={{ marginTop: 3 }} />
        <span>Kérem, hogy a hozzáférés a fizetés után azonnal induljon. Tudomásul veszem, hogy ha 14 napon belül elállok, az addig eltelt időre arányos díjat kell fizetnem.</span>
      </label>
      <label className="small muted" style={check}>
        <input type="checkbox" checked={newsletter} onChange={e => setNewsletter(e.target.checked)} style={{ marginTop: 3 }} />
        <span>Nem kötelező: Kérek hírlevelet e-mailben a platform újdonságairól és gyakorlási tippekről. Bármikor leiratkozhatok a levelek alján lévő linkkel.</span>
      </label>
      {message && <div className="callout" role="alert" style={{ marginTop: 14 }}>{message}</div>}
      <button type="submit" className="btn btn-primary" disabled={busy} style={{ marginTop: 16 }}>
        {busy ? "Fizetési oldal megnyitása…" : selected ? `Fizetek: ${forint(selected.amount)}` : "Tovább a fizetéshez"}
      </button>
      <p className="small muted" style={{ marginTop: 8 }}>
        A megrendelés fizetési kötelezettséggel jár. A kártyaadatokat a Stripe biztonságos oldalán adod meg. A számlázási címet is ott kérjük. Az árak alanyi adómentesek.
      </p>
    </form>
  );
}
