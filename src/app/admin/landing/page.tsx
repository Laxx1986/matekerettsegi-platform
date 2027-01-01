"use client";

import Link from "next/link";
import { useEffect, useState } from "react";
import { SiteHeader } from "@/components/site-header";
import { SiteFooter } from "@/components/site-footer";
import { AdminTabs } from "@/components/admin-tabs";
import { LANDING_GROUPS, MAX_FIELD_LENGTH, type LandingContent } from "@/lib/landing-content";

type Data = { content: LandingContent };

async function api<T>(url: string, init?: RequestInit): Promise<T> {
  const response = await fetch(url, { ...init, headers: { "content-type": "application/json" } });
  const json = await response.json().catch(() => ({}));
  if (!response.ok) throw new Error((json as { error?: string }).error ?? "Hiba történt.");
  return json as T;
}

export default function LandingAdminPage() {
  const [data, setData] = useState<Data | null>(null);
  const [content, setContent] = useState<LandingContent>({});
  const [dirty, setDirty] = useState(false);
  const [busy, setBusy] = useState(false);
  const [message, setMessage] = useState("");

  const fail = (error: unknown) => setMessage(error instanceof Error ? error.message : "Hiba történt.");
  useEffect(() => {
    api<Data>("/api/admin/landing").then(loaded => { setData(loaded); setContent(loaded.content); }).catch(fail);
  }, []);

  useEffect(() => {
    if (!dirty) return;
    const warn = (event: BeforeUnloadEvent) => event.preventDefault();
    window.addEventListener("beforeunload", warn);
    return () => window.removeEventListener("beforeunload", warn);
  }, [dirty]);

  async function save() {
    setBusy(true);
    setMessage("");
    try {
      const result = await api<{ content: LandingContent }>("/api/admin/landing", { method: "PUT", body: JSON.stringify({ content }) });
      setContent(result.content);
      setDirty(false);
      setMessage("Mentve, az oldalon már ez látszik.");
    } catch (error) { fail(error); }
    finally { setBusy(false); }
  }

  const edit = (key: string, value: string) => { setContent(current => ({ ...current, [key]: value })); setDirty(true); setMessage(""); };

  return (
    <div className="shell">
      <SiteHeader />
      <main className="container" style={{ paddingTop: 36, paddingBottom: 40 }}>
        <div className="eyebrow">Admin · Szülői oldal</div>
        <h1 style={{ fontSize: 36 }}>Landing szerkesztő</h1>
        <AdminTabs />
        <p className="lead">A /szuloknek oldal szövegei. Az árat és az akciót az <Link href="/admin/arak" style={{ color: "var(--brand)" }}>Árak</Link> menüben állíthatod. <Link href="/szuloknek" target="_blank" style={{ color: "var(--brand)" }}>Oldal megnyitása</Link></p>

        <h2 style={{ marginTop: 28 }}>Szövegek</h2>
        {!data && <div className="card muted">Betöltés…</div>}
        {data && LANDING_GROUPS.map(group => (
          <details key={group.title} className="card" style={{ marginTop: 12 }}>
            <summary style={{ cursor: "pointer", fontWeight: 800 }}>{group.title}</summary>
            {group.hint && <p className="small muted">{group.hint}</p>}
            {group.fields.map(field => (
              <div className="field-wrap" key={field.key} style={{ marginTop: 12 }}>
                <label className="label" htmlFor={field.key}>{field.label}</label>
                {field.multiline
                  ? <textarea id={field.key} className="field" rows={3} maxLength={MAX_FIELD_LENGTH} value={content[field.key] ?? ""} onChange={e => edit(field.key, e.target.value)} />
                  : <input id={field.key} className="field" maxLength={MAX_FIELD_LENGTH} value={content[field.key] ?? ""} onChange={e => edit(field.key, e.target.value)} />}
              </div>
            ))}
          </details>
        ))}
        <div style={{ position: "sticky", bottom: 0, paddingBlock: 12, background: "rgba(13, 19, 40, .96)", paddingInline: 12, borderRadius: 14, zIndex: 5, display: "flex", gap: 12, alignItems: "center", flexWrap: "wrap" }}>
          <button type="button" className="btn btn-primary" disabled={busy || !dirty} onClick={save}>{busy ? "Mentés…" : "Szövegek mentése"}</button>
          {message && <span className="callout" role="status">{message}</span>}
        </div>
      </main>
      <SiteFooter />
    </div>
  );
}
