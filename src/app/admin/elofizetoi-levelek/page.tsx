"use client";

import { useEffect, useState } from "react";
import { SiteHeader } from "@/components/site-header";
import { SiteFooter } from "@/components/site-footer";
import { AdminTabs } from "@/components/admin-tabs";
import { PLACEHOLDERS, SUBSCRIBER_KINDS, type SubscriberTemplate } from "@/lib/subscriber-mail";

function Editor({ email, label, when }: { email: SubscriberTemplate; label: string; when: string }) {
  const [letter, setLetter] = useState(email);
  const [busy, setBusy] = useState(false);
  const [message, setMessage] = useState("");
  const coupon = letter.kind === "expiry_7" || letter.kind === "expiry_3";

  async function send(method: "PUT" | "POST") {
    setBusy(true);
    setMessage("");
    try {
      const response = await fetch("/api/admin/subscriber-emails", { method, headers: { "content-type": "application/json" }, body: JSON.stringify(letter) });
      const json = await response.json();
      if (!response.ok) throw new Error(json.error ?? "Hiba történt.");
      setMessage(method === "PUT" ? "Mentve." : `Próbalevél elküldve ide: ${json.to}`);
    } catch (error) {
      setMessage(error instanceof Error ? error.message : "Hiba történt.");
    } finally {
      setBusy(false);
    }
  }

  return (
    <div className="card" style={{ marginTop: 18 }}>
      <h2 style={{ margin: 0 }}>{label}</h2>
      <p className="small muted">{when}</p>
      <div className="field-wrap">
        <label className="label" htmlFor={`s-${letter.kind}`}>Tárgy</label>
        <input id={`s-${letter.kind}`} className="field" maxLength={150} value={letter.subject} onChange={e => setLetter({ ...letter, subject: e.target.value })} />
        <label className="label" htmlFor={`b-${letter.kind}`} style={{ marginTop: 10 }}>Szöveg</label>
        <textarea id={`b-${letter.kind}`} className="field" rows={12} maxLength={5000} value={letter.body_md} onChange={e => setLetter({ ...letter, body_md: e.target.value })} />
        {coupon && (
          <>
            <label className="label" htmlFor={`c-${letter.kind}`} style={{ marginTop: 10 }}>Kupon összege (Ft, üresen nincs kupon)</label>
            <input id={`c-${letter.kind}`} className="field" style={{ maxWidth: 160 }} type="number" min={175} value={letter.coupon_huf ?? ""} onChange={e => setLetter({ ...letter, coupon_huf: e.target.value ? Number(e.target.value) : null })} />
          </>
        )}
      </div>
      <label className="small" style={{ display: "flex", gap: 8, alignItems: "center", marginTop: 10 }}>
        <input type="checkbox" checked={letter.active} onChange={e => setLetter({ ...letter, active: e.target.checked })} /> Ez a levél kimegy
      </label>
      <div style={{ display: "flex", gap: 8, flexWrap: "wrap", marginTop: 12 }}>
        <button type="button" className="btn btn-primary" disabled={busy} onClick={() => send("PUT")}>Mentés</button>
        <button type="button" className="btn btn-outline" disabled={busy} onClick={() => send("POST")}>Próbalevél magamnak</button>
      </div>
      {message && <div className="callout" role="status" style={{ marginTop: 12 }}>{message}</div>}
    </div>
  );
}

export default function SubscriberEmailsPage() {
  const [emails, setEmails] = useState<SubscriberTemplate[]>([]);
  const [message, setMessage] = useState("Levelek betöltése…");

  useEffect(() => {
    fetch("/api/admin/subscriber-emails").then(async response => {
      const json = await response.json();
      if (!response.ok) throw new Error(json.error);
      setEmails(json.emails);
      setMessage("");
    }).catch(error => setMessage(error instanceof Error ? error.message : "A levelek nem tölthetők be."));
  }, []);

  return (
    <div className="shell">
      <SiteHeader />
      <main className="container" style={{ paddingTop: 36, paddingBottom: 40 }}>
        <div className="eyebrow">Admin</div>
        <h1 style={{ fontSize: 36 }}>Előfizetői levelek</h1>
        <AdminTabs />
        <p className="small muted" style={{ lineHeight: 1.8 }}>
          Helyőrzők: {PLACEHOLDERS.map(key => `{{${key}}}`).join(" ")}. Ha nincs kupon, a kuponos sorok kimaradnak a levélből.
          Megújulásról és sikeres levonásról nem megy levél.
        </p>
        {message && <div className="callout">{message}</div>}
        {SUBSCRIBER_KINDS.map(([kind, label, when]) => {
          const email = emails.find(item => item.kind === kind);
          return email ? <Editor key={kind} email={email} label={label} when={when} /> : null;
        })}
      </main>
      <SiteFooter />
    </div>
  );
}
