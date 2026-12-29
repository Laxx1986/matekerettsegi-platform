"use client";

import Link from "next/link";
import { useCallback, useEffect, useMemo, useState } from "react";
import { SiteHeader } from "@/components/site-header";
import { SiteFooter } from "@/components/site-footer";
import { renderNewsletterHtml } from "@/lib/newsletter/render";

type Status = "draft" | "sending" | "scheduled" | "sent" | "failed";

type Campaign = {
  id: string;
  subject: string;
  preview_text: string;
  body_md: string;
  status: Status;
  provider_campaign_id: string | null;
  scheduled_at: string | null;
  sent_at: string | null;
  recipient_count: number | null;
  last_test_at: string | null;
  last_error: string | null;
  created_at: string;
  updated_at: string;
};

type Overview = {
  provider: { configured: boolean; provider: string | null; missing: string[]; sender: string | null };
  counts: { subscribed: number; unsubscribed: number; bounced: number; complained: number };
  campaigns: Campaign[];
  admin_email: string | null;
};

type Subscriber = {
  id: string;
  email: string;
  status: string;
  source: string;
  consented_at: string | null;
  unsubscribed_at: string | null;
  synced_at: string | null;
  created_at: string;
};

const STATUS_LABEL: Record<Status, string> = {
  draft: "Piszkozat",
  sending: "Küldés alatt",
  scheduled: "Ütemezve",
  sent: "Elküldve",
  failed: "Sikertelen"
};

const SUB_STATUS_LABEL: Record<string, string> = {
  pending: "Megerősítésre vár",
  subscribed: "Feliratkozva",
  unsubscribed: "Leiratkozott",
  bounced: "Visszapattant",
  complained: "Spamnek jelölte"
};

const CHECKLIST = [
  "Nincs benne ígért eredmény vagy pontszám.",
  "Nincs kitalált vélemény, felhasználószám vagy siker.",
  "Csak meglévő funkciót említ (magyarázat csak a kész feladatsoroknál van).",
  "Nem ijesztget, kiskorúnak is rendben van.",
  "Nincs hosszú kötőjel, Tegező, közvetlen hangon szól."
];

const EMPTY_BODY = "Szia!\n\nIde jön a levél szövege.\n\n## Alcím\n\n- első pont\n- második pont\n\n[Gyakorlás indítása](https://example.hu)\n\nLaci";

function formatDate(value: string | null) {
  if (!value) return "—";
  return new Date(value).toLocaleString("hu-HU", { dateStyle: "medium", timeStyle: "short" });
}

async function api<T>(url: string, init?: RequestInit): Promise<T> {
  const response = await fetch(url, {
    ...init,
    headers: { "content-type": "application/json", ...(init?.headers ?? {}) }
  });
  const json = await response.json().catch(() => ({}));
  if (!response.ok) throw new Error((json as { error?: string }).error ?? "Hiba történt.");
  return json as T;
}

export default function NewsletterAdminPage() {
  const [overview, setOverview] = useState<Overview | null>(null);
  const [selectedId, setSelectedId] = useState<string | null>(null);
  const [draft, setDraft] = useState({ subject: "", preview_text: "", body_md: "" });
  const [dirty, setDirty] = useState(false);
  const [tab, setTab] = useState<"levelek" | "feliratkozok">("levelek");
  const [subscribers, setSubscribers] = useState<Subscriber[] | null>(null);
  const [testEmails, setTestEmails] = useState("");
  const [mode, setMode] = useState<"now" | "later">("now");
  const [scheduledLocal, setScheduledLocal] = useState("");
  const [confirmCount, setConfirmCount] = useState("");
  const [checked, setChecked] = useState<boolean[]>(CHECKLIST.map(() => false));
  const [busy, setBusy] = useState(false);
  const [message, setMessage] = useState<{ kind: "ok" | "error"; text: string } | null>(null);

  const selected = useMemo(
    () => overview?.campaigns.find(c => c.id === selectedId) ?? null,
    [overview, selectedId]
  );
  const editable = selected ? selected.status === "draft" || selected.status === "failed" : false;

  const load = useCallback(async () => {
    try {
      const data = await api<Overview>("/api/admin/newsletter");
      setOverview(data);
      setTestEmails(prev => prev || data.admin_email || "");
    } catch (err) {
      setMessage({ kind: "error", text: err instanceof Error ? err.message : "Betöltési hiba." });
    }
  }, []);

  useEffect(() => {
    api<Overview>("/api/admin/newsletter")
      .then(data => {
        setOverview(data);
        setTestEmails(prev => prev || data.admin_email || "");
      })
      .catch(err => setMessage({ kind: "error", text: err instanceof Error ? err.message : "Betöltési hiba." }));
  }, []);

  useEffect(() => {
    if (tab !== "feliratkozok" || subscribers) return;
    api<{ subscribers: Subscriber[] }>("/api/admin/newsletter/subscribers")
      .then(data => setSubscribers(data.subscribers))
      .catch(err => setMessage({ kind: "error", text: err.message }));
  }, [tab, subscribers]);

  function select(campaign: Campaign) {
    if (dirty && !window.confirm("Van mentetlen módosítás. Biztosan váltasz?")) return;
    setSelectedId(campaign.id);
    setDraft({ subject: campaign.subject, preview_text: campaign.preview_text, body_md: campaign.body_md });
    setDirty(false);
    setChecked(CHECKLIST.map(() => false));
    setConfirmCount("");
    setMessage(null);
  }

  function edit(field: keyof typeof draft, value: string) {
    setDraft(prev => ({ ...prev, [field]: value }));
    setDirty(true);
  }

  async function run(action: () => Promise<string | void>) {
    setBusy(true);
    setMessage(null);
    try {
      const text = await action();
      if (text) setMessage({ kind: "ok", text });
    } catch (err) {
      setMessage({ kind: "error", text: err instanceof Error ? err.message : "Hiba történt." });
    } finally {
      setBusy(false);
    }
  }

  const createCampaign = () => run(async () => {
    if (dirty && !window.confirm("Van mentetlen módosítás. Biztosan új levelet kezdesz?")) return;
    const { campaign } = await api<{ campaign: Campaign }>("/api/admin/newsletter", {
      method: "POST",
      body: JSON.stringify({ subject: "", preview_text: "", body_md: EMPTY_BODY })
    });
    await load();
    setSelectedId(campaign.id);
    setDraft({ subject: campaign.subject, preview_text: campaign.preview_text, body_md: campaign.body_md });
    setDirty(false);
    setChecked(CHECKLIST.map(() => false));
    return "Új piszkozat létrehozva.";
  });

  const save = async () => {
    if (!selected) return;
    await api(`/api/admin/newsletter/${selected.id}`, { method: "PATCH", body: JSON.stringify(draft) });
    setDirty(false);
    await load();
  };

  const saveOnly = () => run(async () => { await save(); return "Mentve."; });

  const remove = () => run(async () => {
    if (!selected || !window.confirm("Törlöd ezt a piszkozatot?")) return;
    await api(`/api/admin/newsletter/${selected.id}`, { method: "DELETE" });
    setSelectedId(null);
    await load();
    return "Piszkozat törölve.";
  });

  const sendTest = () => run(async () => {
    if (!selected) return;
    if (dirty) await save();
    const emails = testEmails.split(/[,;\s]+/).map(e => e.trim()).filter(Boolean);
    const result = await api<{ sent_to: string[] }>(`/api/admin/newsletter/${selected.id}/test`, {
      method: "POST",
      body: JSON.stringify({ emails })
    });
    await load();
    return `Teszt elküldve: ${result.sent_to.join(", ")}`;
  });

  const send = () => run(async () => {
    if (!selected || !overview) return;
    if (dirty) await save();
    const scheduled_at = mode === "later" && scheduledLocal ? new Date(scheduledLocal).toISOString() : null;
    if (mode === "later" && !scheduled_at) throw new Error("Add meg az ütemezés időpontját.");
    const question = scheduled_at
      ? `Ütemezed a levelet ${overview.counts.subscribed} címzettnek, ${formatDate(scheduled_at)} időpontra?`
      : `Most elküldöd a levelet ${overview.counts.subscribed} címzettnek? Ez nem vonható vissza.`;
    if (!window.confirm(question)) return;
    await api(`/api/admin/newsletter/${selected.id}/send`, {
      method: "POST",
      body: JSON.stringify({ confirm_count: Number(confirmCount), scheduled_at })
    });
    await load();
    setConfirmCount("");
    return scheduled_at ? "A levél ütemezve." : "A levél elindult.";
  });

  const unsubscribe = (subscriber: Subscriber) => run(async () => {
    if (!window.confirm(`Leiratkoztatod: ${subscriber.email}?`)) return;
    await api("/api/admin/newsletter/subscribers", { method: "PATCH", body: JSON.stringify({ id: subscriber.id }) });
    setSubscribers(null);
    await load();
    return "Leiratkoztatva. A Brevo listáról a következő szinkronnál kerül le.";
  });

  const sync = () => run(async () => {
    const result = await api<{ added: number; removed: number }>("/api/admin/newsletter/subscribers", { method: "POST" });
    setSubscribers(null);
    return `Szinkron kész: ${result.added} cím a listán, ${result.removed} levéve.`;
  });

  const previewHtml = useMemo(
    () => renderNewsletterHtml({ subject: draft.subject, previewText: draft.preview_text, bodyMd: draft.body_md }, { unsubscribeHref: "#" }),
    [draft]
  );

  const provider = overview?.provider;
  const counts = overview?.counts;
  const allChecked = checked.every(Boolean);
  const canSend = Boolean(
    selected && editable && provider?.configured && allChecked && counts && counts.subscribed > 0 &&
    Number(confirmCount) === counts.subscribed && draft.subject.trim().length >= 3
  );

  return (
    <div className="shell">
      <SiteHeader />
      <main className="container" style={{ paddingTop: 38, paddingBottom: 48 }}>
        <section className="page-heading">
          <div className="eyebrow"><Link href="/admin">Adminisztráció</Link> · hírlevél</div>
          <h1>Hírlevél.</h1>
          <p className="lead">Levél megírása, előnézet, tesztküldés és kiküldés azoknak, akik feliratkoztak.</p>
        </section>

        {provider && !provider.configured && (
          <div className="callout" style={{ marginBottom: 18 }}>
            <strong>A Brevo még nincs bekötve.</strong> Levelet írni, menteni és előnézni már lehet, küldeni a bekötés után.
            Hiányzó szerverbeállítás: {provider.missing.join(", ")}.
          </div>
        )}
        {provider?.configured && (
          <div className="callout" style={{ marginBottom: 18 }}>
            Brevo bekötve. Feladó: {provider.sender}
          </div>
        )}
        {message && (
          <div className="callout" role="status" style={{ marginBottom: 18, borderColor: message.kind === "error" ? "rgba(248,113,113,.45)" : undefined }}>
            {message.text}
          </div>
        )}

        <section className="grid grid-4" style={{ marginBottom: 22 }}>
          {([
            ["Feliratkozva", counts?.subscribed],
            ["Leiratkozott", counts?.unsubscribed],
            ["Visszapattant", counts?.bounced],
            ["Spamnek jelölte", counts?.complained]
          ] as const).map(([label, value]) => (
            <div className="card" key={label}>
              <div className="stat-label">{label}</div>
              <div className="stat-value">{value ?? "—"}</div>
            </div>
          ))}
        </section>

        <div className="row" style={{ justifyContent: "flex-start", marginBottom: 18 }}>
          <button className={`btn ${tab === "levelek" ? "btn-primary" : "btn-outline"}`} type="button" onClick={() => setTab("levelek")}>Levelek</button>
          <button className={`btn ${tab === "feliratkozok" ? "btn-primary" : "btn-outline"}`} type="button" onClick={() => setTab("feliratkozok")}>Feliratkozók</button>
        </div>

        {tab === "levelek" && (
          <section className="newsletter-layout">
            <aside className="card" style={{ padding: 16 }}>
              <button className="btn btn-primary" type="button" disabled={busy} onClick={createCampaign} style={{ width: "100%" }}>+ Új levél</button>
              <div style={{ display: "flex", flexDirection: "column", gap: 8, marginTop: 14 }}>
                {overview?.campaigns.length === 0 && <p className="small muted">Még nincs levél.</p>}
                {overview?.campaigns.map(c => (
                  <button
                    key={c.id}
                    type="button"
                    onClick={() => select(c)}
                    className="card"
                    style={{ padding: "10px 12px", textAlign: "left", cursor: "pointer", borderColor: c.id === selectedId ? "var(--brand)" : undefined }}
                  >
                    <div style={{ fontWeight: 750, fontSize: 14 }}>{c.subject || "(nincs tárgy)"}</div>
                    <div className="small muted" style={{ marginTop: 4 }}>
                      <span className={`pill ${c.status === "sent" ? "pill-green" : c.status === "failed" ? "pill-amber" : ""}`}>{STATUS_LABEL[c.status]}</span>{" "}
                      {formatDate(c.sent_at ?? c.scheduled_at ?? c.updated_at)}
                    </div>
                  </button>
                ))}
              </div>
            </aside>

            {!selected && (
              <div className="card muted">Válassz egy levelet a listából, vagy kezdj újat.</div>
            )}

            {selected && (
              <div style={{ display: "flex", flexDirection: "column", gap: 18, minWidth: 0 }}>
                <div className="card field-wrap">
                  <div className="row">
                    <span className="pill">{STATUS_LABEL[selected.status]}</span>
                    {selected.recipient_count !== null && <span className="small muted">{selected.recipient_count} címzett</span>}
                  </div>
                  {selected.last_error && <div className="callout">Utolsó hiba: {selected.last_error}</div>}

                  <label className="label" htmlFor="nl-subject">Tárgy</label>
                  <input id="nl-subject" className="field" value={draft.subject} disabled={!editable} maxLength={200}
                    onChange={e => edit("subject", e.target.value)} placeholder="Pl. Új feladatsor érkezett" />

                  <label className="label" htmlFor="nl-preview">Előnézeti szöveg (a tárgy mellett látszik a postafiókban)</label>
                  <input id="nl-preview" className="field" value={draft.preview_text} disabled={!editable} maxLength={200}
                    onChange={e => edit("preview_text", e.target.value)} placeholder="Egy rövid mondat" />

                  <label className="label" htmlFor="nl-body">Levél szövege</label>
                  <textarea id="nl-body" className="field" value={draft.body_md} disabled={!editable} rows={14}
                    onChange={e => edit("body_md", e.target.value)} style={{ fontFamily: "ui-monospace, monospace", fontSize: 13, lineHeight: 1.6 }} />
                  <p className="small muted" style={{ margin: 0 }}>
                    Jelölés: üres sor = új bekezdés · <code>## Alcím</code> · <code>- felsorolás</code> · <code>**félkövér**</code> · <code>[szöveg](https://link)</code>.
                    A leiratkozó link automatikusan a levél aljára kerül.
                  </p>

                  {editable && (
                    <div className="row" style={{ justifyContent: "flex-start", flexWrap: "wrap" }}>
                      <button className="btn btn-outline" type="button" disabled={busy || !dirty} onClick={saveOnly}>{dirty ? "Mentés" : "Mentve"}</button>
                      {selected.status === "draft" && (
                        <button className="btn btn-outline" type="button" disabled={busy} onClick={remove}>Törlés</button>
                      )}
                    </div>
                  )}
                </div>

                <div className="card">
                  <div className="stat-label" style={{ marginBottom: 10 }}>Előnézet</div>
                  <iframe title="Hírlevél előnézet" srcDoc={previewHtml} sandbox=""
                    style={{ width: "100%", height: 520, border: "1px solid var(--line)", borderRadius: 12, background: "#f4f6fb" }} />
                </div>

                {editable && (
                  <div className="card field-wrap">
                    <div className="stat-label">Tesztküldés</div>
                    <input className="field" value={testEmails} onChange={e => setTestEmails(e.target.value)} placeholder="teszt@email.hu (max. 5, vesszővel)" />
                    <button className="btn btn-outline" type="button" disabled={busy || !provider?.configured} onClick={sendTest}>
                      Teszt küldése
                    </button>
                    {selected.last_test_at && <span className="small muted">Utolsó teszt: {formatDate(selected.last_test_at)}</span>}
                  </div>
                )}

                {editable && (
                  <div className="card field-wrap">
                    <div className="stat-label">Kiküldés előtti ellenőrzés</div>
                    {CHECKLIST.map((item, i) => (
                      <label key={item} className="small" style={{ display: "flex", gap: 8, alignItems: "flex-start", lineHeight: 1.5 }}>
                        <input type="checkbox" checked={checked[i]} onChange={e => setChecked(prev => prev.map((v, j) => j === i ? e.target.checked : v))} style={{ marginTop: 3 }} />
                        <span>{item}</span>
                      </label>
                    ))}

                    <div className="row" style={{ justifyContent: "flex-start", marginTop: 8, flexWrap: "wrap" }}>
                      <label className="small" style={{ display: "flex", gap: 6, alignItems: "center" }}>
                        <input type="radio" checked={mode === "now"} onChange={() => setMode("now")} /> Küldés most
                      </label>
                      <label className="small" style={{ display: "flex", gap: 6, alignItems: "center" }}>
                        <input type="radio" checked={mode === "later"} onChange={() => setMode("later")} /> Ütemezés
                      </label>
                    </div>
                    {mode === "later" && (
                      <input className="field" type="datetime-local" value={scheduledLocal} onChange={e => setScheduledLocal(e.target.value)} />
                    )}

                    <label className="label" htmlFor="nl-confirm">
                      Megerősítés: írd be a címzettek számát ({counts?.subscribed ?? 0})
                    </label>
                    <input id="nl-confirm" className="field" inputMode="numeric" value={confirmCount} onChange={e => setConfirmCount(e.target.value.replace(/\D/g, ""))} />

                    <button className="btn btn-primary" type="button" disabled={busy || !canSend} onClick={send}>
                      {mode === "later" ? "Ütemezés" : "Kiküldés"} {counts?.subscribed ?? 0} címzettnek
                    </button>
                    {!provider?.configured && <span className="small muted">Küldés a Brevo bekötése után lesz elérhető.</span>}
                  </div>
                )}
              </div>
            )}
          </section>
        )}

        {tab === "feliratkozok" && (
          <section className="card">
            <div className="row" style={{ marginBottom: 14, flexWrap: "wrap" }}>
              <p className="small muted" style={{ margin: 0, maxWidth: 620, lineHeight: 1.6 }}>
                Ide az kerül, aki regisztrációkor bepipálta a hírlevelet, vagy az ingyenes anyagot kérte. Levelet csak a megerősített, „Feliratkozva” állapotú cím kap.
                Kézi felvétel szándékosan nincs, mert ahhoz igazolható hozzájárulás kell.
              </p>
              <button className="btn btn-outline" type="button" disabled={busy || !provider?.configured} onClick={sync}>Szinkron a Brevóval</button>
            </div>
            {!subscribers && <p className="small muted">Betöltés…</p>}
            {subscribers?.length === 0 && <p className="small muted">Még nincs feliratkozó.</p>}
            {subscribers && subscribers.length > 0 && (
              <div style={{ overflowX: "auto" }}>
                <table style={{ width: "100%", borderCollapse: "collapse", fontSize: 13 }}>
                  <thead>
                    <tr className="small muted" style={{ textAlign: "left" }}>
                      <th style={{ padding: 8 }}>E-mail</th>
                      <th style={{ padding: 8 }}>Állapot</th>
                      <th style={{ padding: 8 }}>Hozzájárulás</th>
                      <th style={{ padding: 8 }}>Forrás</th>
                      <th style={{ padding: 8 }} />
                    </tr>
                  </thead>
                  <tbody>
                    {subscribers.map(s => (
                      <tr key={s.id} style={{ borderTop: "1px solid var(--line)" }}>
                        <td style={{ padding: 8, wordBreak: "break-all" }}>{s.email}</td>
                        <td style={{ padding: 8 }}>{SUB_STATUS_LABEL[s.status] ?? s.status}</td>
                        <td style={{ padding: 8 }}>{formatDate(s.consented_at)}</td>
                        <td style={{ padding: 8 }}>{s.source === "signup" ? "Regisztráció" : s.source}</td>
                        <td style={{ padding: 8, textAlign: "right" }}>
                          {s.status === "subscribed" && (
                            <button className="btn btn-outline" type="button" disabled={busy} onClick={() => unsubscribe(s)} style={{ padding: "6px 10px", fontSize: 12 }}>
                              Leiratkoztatás
                            </button>
                          )}
                        </td>
                      </tr>
                    ))}
                  </tbody>
                </table>
              </div>
            )}
          </section>
        )}
      </main>
      <SiteFooter />
    </div>
  );
}
