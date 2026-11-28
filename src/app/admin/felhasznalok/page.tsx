"use client";

import Link from "next/link";
import { useEffect, useState } from "react";
import { SiteHeader } from "@/components/site-header";
import { SiteFooter } from "@/components/site-footer";

type ManualGrant = {
  id: string;
  access_level: "felveteli" | "kozep" | "emelt";
  access_until: string | null;
  reason: string | null;
  created_at: string;
};

type User = {
  id: string;
  email: string | null;
  full_name: string | null;
  role: string;
  is_active: boolean;
  created_at: string;
  activity: {
    attempts: number;
    points: number;
    last_attempt: string | null;
    subscription_status: string | null;
    plan_code: string | null;
    subscription_end: string | null;
  };
  manual_access_grants: ManualGrant[];
  invitation_pending?: boolean;
};

const accessNames: Record<ManualGrant["access_level"], string> = {
  felveteli: "Központi felvételi",
  kozep: "Középszintű érettségi",
  emelt: "Emelt szintű érettségi"
};

function dateLabel(value: string) {
  return new Date(value).toLocaleDateString("hu-HU");
}

export default function AdminUsersPage() {
  const [users, setUsers] = useState<User[]>([]);
  const [message, setMessage] = useState("");
  const [loading, setLoading] = useState(true);
  const [saving, setSaving] = useState(false);
  const [email, setEmail] = useState("");
  const [fullName, setFullName] = useState("");
  const [accessLevel, setAccessLevel] = useState<ManualGrant["access_level"]>("kozep");
  const [accessUntil, setAccessUntil] = useState("");
  const [reason, setReason] = useState("");

  async function load() {
    const response = await fetch("/api/admin/users");
    const json = await response.json();
    if (!response.ok) throw new Error(json.error ?? "A felhasználók nem tölthetők be.");
    setUsers(json.users ?? []);
    setLoading(false);
  }

  useEffect(() => {
    load().catch(error => {
      setMessage(error instanceof Error ? error.message : "Betöltési hiba.");
      setLoading(false);
    });
  }, []);

  async function createFreeUser(e: React.FormEvent) {
    e.preventDefault();
    setSaving(true);
    setMessage("");

    try {
      const response = await fetch("/api/admin/users", {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({
          email,
          full_name: fullName,
          access_level: accessLevel,
          access_until: accessUntil || null,
          reason: reason || null
        })
      });
      const json = await response.json();
      if (!response.ok) throw new Error(json.error ?? "A hozzáférés létrehozása sikertelen.");

      setMessage(json.invitation_sent
        ? `A felhasználói meghívót elküldtük a(z) ${json.email} címre, és kiosztottuk az ingyenes hozzáférést.`
        : `Az ingyenes hozzáférést hozzárendeltük a meglévő fiókhoz: ${json.email}.`);

      setEmail("");
      setFullName("");
      setAccessLevel("kozep");
      setAccessUntil("");
      setReason("");
      await load();
    } catch (error) {
      setMessage(error instanceof Error ? error.message : "A művelet sikertelen.");
    } finally {
      setSaving(false);
    }
  }

  async function updateUser(user: User, patch: { is_active: boolean }) {
    setMessage("");
    try {
      const response = await fetch("/api/admin/users", {
        method: "PATCH",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({ user_id: user.id, ...patch })
      });
      const json = await response.json();
      if (!response.ok) throw new Error(json.error ?? "A felhasználó mentése sikertelen.");
      setMessage(`Mentve: ${user.email ?? user.id}`);
      await load();
    } catch (error) {
      setMessage(error instanceof Error ? error.message : "Mentési hiba.");
    }
  }

  async function resendInvitation(user: User) {
    if (!user.email) return;
    setMessage("");
    try {
      const response = await fetch("/api/admin/users", {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({ action: "resend_invite", email: user.email })
      });
      const json = await response.json();
      if (!response.ok) throw new Error(json.error ?? "A meghívó újraküldése sikertelen.");
      setMessage(`A meghívót újraküldtük erre a címre: ${json.email}`);
    } catch (error) {
      setMessage(error instanceof Error ? error.message : "A meghívó újraküldése sikertelen.");
    }
  }

  async function deleteUser(user: User) {
    if (user.role === "admin") return;
    const identity = user.email || user.full_name || user.id;
    if (!window.confirm(`Biztosan véglegesen törlöd ezt a felhasználót: ${identity}? A hozzá tartozó próbálkozások és ingyenes hozzáférések is törlődnek.`)) return;
    setMessage("");
    try {
      const response = await fetch("/api/admin/users", {
        method: "DELETE",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({ user_id: user.id })
      });
      const json = await response.json();
      if (!response.ok) throw new Error(json.error ?? "A felhasználó törlése sikertelen.");
      setMessage(`A felhasználót töröltük: ${identity}`);
      await load();
    } catch (error) {
      setMessage(error instanceof Error ? error.message : "Törlési hiba.");
    }
  }

  async function revokeGrant(grant: ManualGrant) {
    if (!window.confirm(`Visszavonod ezt az ingyenes hozzáférést: ${accessNames[grant.access_level]}?`)) return;
    setMessage("");
    try {
      const response = await fetch("/api/admin/users", {
        method: "PATCH",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({ revoke_grant_id: grant.id })
      });
      const json = await response.json();
      if (!response.ok) throw new Error(json.error ?? "A hozzáférés visszavonása sikertelen.");
      setMessage("Az ingyenes hozzáférést visszavontuk.");
      await load();
    } catch (error) {
      setMessage(error instanceof Error ? error.message : "Visszavonási hiba.");
    }
  }

  return (
    <div className="shell">
      <SiteHeader />
      <main className="container" style={{ paddingTop: 36, paddingBottom: 44 }}>
        <div className="eyebrow">Admin · hozzáféréskezelés</div>
        <h1 style={{ fontSize: 40 }}>Felhasználók</h1>
        <p className="lead">Itt hozhatsz létre meghívással felhasználói fiókot, adhatsz ingyenes kategória-hozzáférést, és kezelheted az aktív hozzáféréseket.</p>
        <Link href="/admin" className="btn btn-outline" style={{ marginTop: 8 }}>← Admin főoldal</Link>

        {message && <div className="callout" style={{ marginTop: 18 }}>{message}</div>}

        <section className="card panel-glow" style={{ marginTop: 24 }}>
          <div className="eyebrow">Admin által biztosított hozzáférés</div>
          <h2 style={{ marginTop: 8 }}>Új felhasználó vagy ingyenes hozzáférés</h2>
          <p className="topic-desc" style={{ marginTop: 9, maxWidth: 760 }}>
            Add meg az e-mail címet és a kategóriát. Ha a címhez még nem tartozik fiók, meghívót küldünk; ha már regisztrált, a meglévő felhasználó ingyenes hozzáférést kap.
          </p>

          <form onSubmit={createFreeUser} className="grid grid-2" style={{ marginTop: 20 }}>
            <div className="field-wrap">
              <label className="label" htmlFor="free-name">Név</label>
              <input id="free-name" className="field" value={fullName} onChange={e => setFullName(e.target.value)} placeholder="Felhasználó neve" />
            </div>
            <div className="field-wrap">
              <label className="label" htmlFor="free-email">E-mail cím</label>
              <input id="free-email" className="field" type="email" required value={email} onChange={e => setEmail(e.target.value)} placeholder="nev@email.hu" />
            </div>
            <div className="field-wrap">
              <label className="label" htmlFor="free-level">Hozzáférés kategóriája</label>
              <select id="free-level" className="select" value={accessLevel} onChange={e => setAccessLevel(e.target.value as ManualGrant["access_level"])}>
                <option value="felveteli">8. osztályos központi felvételi</option>
                <option value="kozep">Középszintű matematikaérettségi</option>
                <option value="emelt">Emelt szintű matematikaérettségi</option>
              </select>
            </div>
            <div className="field-wrap">
              <label className="label" htmlFor="free-expiry">Hozzáférés lejárata (opcionális)</label>
              <input id="free-expiry" className="field" type="date" value={accessUntil} onChange={e => setAccessUntil(e.target.value)} />
              <span className="small muted">Üresen hagyva lejárat nélküli hozzáférést kap.</span>
            </div>
            <div className="field-wrap" style={{ gridColumn: "1 / -1" }}>
              <label className="label" htmlFor="free-reason">Megjegyzés (opcionális)</label>
              <input id="free-reason" className="field" value={reason} onChange={e => setReason(e.target.value)} placeholder="Pl. próbaidőszak, ösztöndíj, egyedi engedély" />
            </div>
            <button className="btn btn-primary" disabled={saving} type="submit">
              {saving ? "Mentés és meghívás…" : "Felhasználó létrehozása / ingyenes hozzáférés"}
            </button>
          </form>
        </section>

        <div className="section-head">
          <div>
            <div className="eyebrow">Fiókok áttekintése</div>
            <h2 style={{ marginTop: 6 }}>Regisztrált felhasználók</h2>
          </div>
          <button className="btn btn-outline" onClick={() => load().catch(error => setMessage(error.message))}>Frissítés</button>
        </div>

        {loading ? <p className="muted">Felhasználók betöltése…</p> : (
          <section className="task-list">
            {users.map(user => {
              const isAdmin = user.role === "admin";
              const hasPaidAccess = ["active", "trialing", "past_due"].includes(user.activity?.subscription_status ?? "")
                && (!user.activity?.subscription_end || new Date(user.activity.subscription_end) > new Date());

              return (
                <article className="card" key={user.id}>
                  <div className="row" style={{ alignItems: "flex-start", flexWrap: "wrap" }}>
                    <div>
                      <h3>{user.full_name || "Név nélkül"}</h3>
                      <div className="task-meta">
                        {user.email || user.id} · {isAdmin ? "Adminisztrátor" : "Felhasználó"} · regisztráció: {dateLabel(user.created_at)}
                      </div>
                    </div>
                    <div className="row" style={{ gap: 8 }}>
                      <span className={`pill ${user.is_active ? "pill-green" : "pill-amber"}`}>{user.is_active ? "Aktív fiók" : "Letiltva"}</span>
                      {isAdmin && <span className="pill">Admin</span>}
                    </div>
                  </div>

                  <div className="grid grid-4" style={{ marginTop: 17 }}>
                    <div><div className="stat-label">Megoldások</div><strong>{user.activity?.attempts ?? 0}</strong></div>
                    <div><div className="stat-label">Pontok</div><strong>{user.activity?.points ?? 0}</strong></div>
                    <div><div className="stat-label">Fizetős csomag</div><strong className="small">{hasPaidAccess ? user.activity?.plan_code ?? "Aktív" : "Nincs"}</strong></div>
                    <div><div className="stat-label">Utolsó aktivitás</div><strong className="small">{user.activity?.last_attempt ? new Date(user.activity.last_attempt).toLocaleString("hu-HU") : "—"}</strong></div>
                  </div>

                  {user.manual_access_grants.length > 0 && (
                    <div style={{ marginTop: 18 }}>
                      <div className="label" style={{ marginBottom: 9 }}>Ingyenes hozzáférések</div>
                      <div className="task-list">
                        {user.manual_access_grants.map(grant => (
                          <div className="task-row" key={grant.id}>
                            <div>
                              <div className="task-title">{accessNames[grant.access_level]}</div>
                              <div className="task-meta">
                                {grant.access_until ? `Lejár: ${dateLabel(grant.access_until)}` : "Lejárat nélküli hozzáférés"}
                                {grant.reason ? ` · ${grant.reason}` : ""}
                              </div>
                            </div>
                            <button className="btn btn-outline" onClick={() => revokeGrant(grant)}>Visszavonás</button>
                          </div>
                        ))}
                      </div>
                    </div>
                  )}

                  {!isAdmin && (
                    <div style={{ marginTop: 16, display: "flex", gap: 8, flexWrap: "wrap" }}>
                      {user.invitation_pending && user.email && (
                        <button className="btn btn-outline" onClick={() => resendInvitation(user)}>
                          Meghívó újraküldése
                        </button>
                      )}
                      <button className="btn btn-outline" onClick={() => updateUser(user, { is_active: !user.is_active })}>
                        {user.is_active ? "Felhasználó letiltása" : "Felhasználó aktiválása"}
                      </button>
                      <button className="btn btn-outline" style={{ borderColor: "#d45b67", color: "#ff8d98" }} onClick={() => deleteUser(user)}>
                        Felhasználó törlése
                      </button>
                    </div>
                  )}
                </article>
              );
            })}
            {!users.length && <div className="card muted">Még nincs regisztrált felhasználó.</div>}
          </section>
        )}
      </main>
      <SiteFooter />
    </div>
  );
}
