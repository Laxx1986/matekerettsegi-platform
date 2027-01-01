"use client";

import { useCallback, useEffect, useState } from "react";
import { SiteHeader } from "@/components/site-header";
import { SiteFooter } from "@/components/site-footer";
import { AdminTabs } from "@/components/admin-tabs";
import { fillPlaceholders, PLACEHOLDERS } from "@/lib/lead-mail";
import type { MailOffer } from "@/lib/lead-mail-prices";
import { renderLetterHtml } from "@/lib/newsletter/letter";

type Mail = {
  id: string; level: "kozep" | "emelt"; kind: "delivery" | "followup"; delay_days: number; active: boolean;
  subject: string; preview_text: string; body_md: string;
};
type Overview = { emails: Mail[]; offers: Partial<Record<Mail["level"], MailOffer>>; counts: Record<string, number>; adminEmail: string };

const LEVELS = [["kozep", "Középszint"], ["emelt", "Emelt szint"]] as const;

async function api<T>(url: string, init?: RequestInit): Promise<T> {
  const response = await fetch(url, { ...init, headers: { "content-type": "application/json" } });
  const json = await response.json().catch(() => ({}));
  if (!response.ok) throw new Error((json as { error?: string }).error ?? "Hiba történt.");
  return json as T;
}

const title = (mail: Mail) => mail.kind === "delivery" ? "Kísérő levél (azonnal)" : `${mail.delay_days}. nap`;

export default function LeadMailAdminPage() {
  const [overview, setOverview] = useState<Overview | null>(null);
  const [level, setLevel] = useState<Mail["level"]>("kozep");
  const [draft, setDraft] = useState<Mail | null>(null);
  const [dirty, setDirty] = useState(false);
  const [busy, setBusy] = useState(false);
  const [message, setMessage] = useState<{ kind: "ok" | "error"; text: string } | null>(null);

  const fail = (error: unknown) => setMessage({ kind: "error", text: error instanceof Error ? error.message : "Hiba történt." });
  const load = useCallback(async () => setOverview(await api<Overview>("/api/admin/lead-emails")), []);
  useEffect(() => {
    api<Overview>("/api/admin/lead-emails").then(setOverview).catch(fail);
  }, []);

  const keepChanges = () => dirty && !window.confirm("Van mentetlen módosítás. Biztosan elveted?");
  function select(mail: Mail | null) {
    if (keepChanges()) return false;
    setDraft(mail);
    setDirty(false);
    setMessage(null);
    return true;
  }
  function edit(change: Partial<Mail>) {
    setDraft(current => current && { ...current, ...change });
    setDirty(true);
  }
  async function run(action: () => Promise<string>) {
    setBusy(true);
    setMessage(null);
    try {
      setMessage({ kind: "ok", text: await action() });
    } catch (error) {
      fail(error);
    } finally {
      setBusy(false);
    }
  }

  const save = async () => {
    const { email } = await api<{ email: Mail }>(`/api/admin/lead-emails/${draft!.id}`, { method: "PATCH", body: JSON.stringify(draft) });
    setDraft(email);
    setDirty(false);
    await load();
  };
  const add = () => {
    if (keepChanges()) return;
    run(async () => {
      const { email } = await api<{ email: Mail }>("/api/admin/lead-emails", { method: "POST", body: JSON.stringify({ level }) });
      await load();
      setDraft(email);
      setDirty(false);
      return "Új levél létrehozva, kikapcsolva.";
    });
  };

  const list = (overview?.emails ?? []).filter(mail => mail.level === level)
    .sort((a, b) => Number(a.kind !== "delivery") - Number(b.kind !== "delivery") || a.delay_days - b.delay_days);
  const sample = { firstName: "Anna", lastName: "Minta", downloadUrl: "https://eduup.hu/letoltes-minta", origin: "https://eduup.hu", offer: overview?.offers[level] ?? null };
  const preview = draft && renderLetterHtml({
    subject: fillPlaceholders(draft.subject, sample),
    previewText: fillPlaceholders(draft.preview_text, sample),
    bodyMd: fillPlaceholders(draft.body_md, sample)
  }, { unsubscribeHref: "#", reason: "Azért kapod ezt a levelet, mert az EduUp oldalán ingyenes anyagot kértél." });

  return (
    <div className="shell">
      <SiteHeader />
      <main className="container" style={{ paddingTop: 32, paddingBottom: 48 }}>
        <AdminTabs />
        <h1 style={{ fontSize: 34 }}>Levélsorozat az ingyenes anyag után</h1>
        <p className="lead">A sorozat levelei a letöltéstől számított napon, 9 és 20 óra között mennek ki. Aki leiratkozott vagy már előfizetett, nem kapja meg.</p>
        <div className="admin-filters" style={{ marginBottom: 16 }}>
          {LEVELS.map(([id, label]) => (
            <button key={id} type="button" className={`btn ${level === id ? "btn-primary" : "btn-outline"}`} aria-pressed={level === id}
              onClick={() => { if (select(null)) setLevel(id); }}>{label}</button>
          ))}
          <button type="button" className="btn btn-outline" disabled={busy} onClick={add}>Új levél</button>
        </div>
        {message && <div className="callout" role={message.kind === "error" ? "alert" : "status"} style={{ marginBottom: 12 }}>{message.text}</div>}

        <section className="card">
          {!overview && <p className="small muted">Betöltés…</p>}
          {list.map(mail => (
            <button key={mail.id} type="button" onClick={() => select(mail)} aria-current={draft?.id === mail.id ? "true" : undefined}
              className={`btn ${draft?.id === mail.id ? "btn-primary" : "btn-outline"}`}
              style={{ display: "block", width: "100%", textAlign: "left", marginBottom: 8 }}>
              {title(mail)} · {mail.subject || "(nincs tárgy)"}
              <span className="small" style={{ display: "block", opacity: .8 }}>
                {mail.kind === "delivery" ? "Mindig kimegy a kérés után" : `${mail.active ? "Bekapcsolva" : "Kikapcsolva"} · elküldve: ${overview?.counts[mail.id] ?? 0}`}
              </span>
            </button>
          ))}
        </section>

        {draft && (
          <section className="card" style={{ marginTop: 16 }}>
            <h2 style={{ fontSize: 22, marginBottom: 12 }}>{title(draft)}</h2>
            {draft.kind === "followup" && (
              <>
                <div className="field-wrap">
                  <label className="label" htmlFor="mail-delay">Hány nappal a letöltés után menjen ki?</label>
                  <input id="mail-delay" className="field" type="number" min={0} max={365} value={draft.delay_days} onChange={e => edit({ delay_days: Number(e.target.value) })} />
                </div>
                <label style={{ display: "flex", gap: 10, marginBottom: 16 }}>
                  <input type="checkbox" checked={draft.active} onChange={e => edit({ active: e.target.checked })} />
                  <span>Bekapcsolva (mentés után küldhető)</span>
                </label>
              </>
            )}
            <div className="field-wrap">
              <label className="label" htmlFor="mail-subject">Tárgy</label>
              <input id="mail-subject" className="field" maxLength={200} value={draft.subject} onChange={e => edit({ subject: e.target.value })} />
            </div>
            <div className="field-wrap">
              <label className="label" htmlFor="mail-preview">Preview text</label>
              <input id="mail-preview" className="field" maxLength={200} value={draft.preview_text} onChange={e => edit({ preview_text: e.target.value })} />
            </div>
            <div className="field-wrap">
              <label className="label" htmlFor="mail-body">Levéltörzs</label>
              <textarea id="mail-body" className="field" rows={16} maxLength={20000} value={draft.body_md} onChange={e => edit({ body_md: e.target.value })} />
              <p className="small muted" style={{ marginTop: 6 }}>Helyőrzők: {PLACEHOLDERS.join(", ")}. Link: [szöveg]({"{csomagok_link}"}). Külön sorban álló link gombként jelenik meg, **[így](link)** írva sima vastag link. Alcím: ## Cím. Felsorolás: sor elején kötőjel. Az árak és dátumok küldéskor a rendszerből jönnek. Ami csak akció alatt kell: [akcio]…[/akcio], ami csak akció nélkül: [nincs_akcio]…[/nincs_akcio].</p>
            </div>
            <div className="admin-filters">
              <button type="button" className="btn btn-primary" disabled={busy || !dirty} onClick={() => run(async () => { await save(); return "Mentve."; })}>Mentés</button>
              <button type="button" className="btn btn-outline" disabled={busy} onClick={() => run(async () => {
                if (dirty) await save();
                const { sentTo } = await api<{ sentTo: string }>(`/api/admin/lead-emails/${draft.id}`, { method: "POST" });
                return `Próbalevél elküldve ide: ${sentTo}`;
              })}>Próbalevél nekem</button>
              {draft.kind === "followup" && (
                <button type="button" className="btn btn-outline" disabled={busy} onClick={() => {
                  if (!window.confirm("Törlöd ezt a levelet?")) return;
                  run(async () => {
                    await api(`/api/admin/lead-emails/${draft.id}`, { method: "DELETE" });
                    setDraft(null);
                    setDirty(false);
                    await load();
                    return "Levél törölve.";
                  });
                }}>Törlés</button>
              )}
            </div>
            <h3 style={{ margin: "20px 0 8px", fontSize: 16 }}>Előnézet (Anna névvel)</h3>
            <iframe title="Levél előnézete" sandbox="" srcDoc={preview ?? ""} style={{ width: "100%", height: 520, border: "1px solid var(--line)", borderRadius: 12, background: "#fff" }} />
          </section>
        )}
      </main>
      <SiteFooter />
    </div>
  );
}
