"use client";

import Link from "next/link";
import { useEffect, useState } from "react";
import { SiteHeader } from "@/components/site-header";
import { SiteFooter } from "@/components/site-footer";
import { AdminTabs } from "@/components/admin-tabs";

type Stats = {
  users: number;
  papers: number;
  tasks: number;
  attempts: number;
  imports: number;
  active_subscriptions: number;
  free_access_grants: number;
};

const adminSections = [
  {
    href: "/admin/dashboard",
    icon: "▦",
    title: "Dashboard",
    description: "Előfizetések, napi értékesítés, rendelések forrása és tagi aktivitás."
  },
  {
    href: "/admin/crm",
    icon: "☷",
    title: "CRM: ügyfelek",
    description: "Ki milyen csomagban van, mikor regisztrált és mikor járt itt utoljára. Szűrés és export."
  },
  {
    href: "/admin/felhasznalok",
    icon: "♙",
    title: "Felhasználók és ingyenes hozzáférések",
    description: "Fiókok meghívása, hozzáférés adása a három kategóriához, lejárat és tiltás kezelése."
  },
  {
    href: "/admin/arak",
    icon: "Ft",
    title: "Előfizetések és árak",
    description: "Havi, háromhavi és egyszeri csomagárak beállítása kategóriánként."
  },
  {
    href: "/admin/tartalom",
    icon: "∑",
    title: "Feladatbank és vizsgasorok",
    description: "Témakörök, feladatsorok, feladatok, megoldások és publikálás kezelése."
  },
  {
    href: "/admin/importok",
    icon: "⇧",
    title: "Tartalomimport",
    description: "PDF- és webes források feldolgozása, ellenőrzése és feladatvázlatok készítése."
  },
  {
    href: "/admin/teszt",
    icon: "✓",
    title: "Feladatsor tesztelése",
    description: "Feladatok válaszbeadásának és értékelésének adminisztrátori ellenőrzése."
  },
  {
    href: "/admin/hirlevel",
    icon: "✉",
    title: "Hírlevél",
    description: "Levél megírása, előnézet, tesztküldés és kiküldés a feliratkozóknak (Brevo)."
  }
];

export default function AdminPage() {
  const [stats, setStats] = useState<Stats | null>(null);
  const [error, setError] = useState("");

  useEffect(() => {
    fetch("/api/admin/overview")
      .then(async response => {
        const json = await response.json();
        if (!response.ok) throw new Error(json.error ?? "Az admin statisztika nem érhető el.");
        setStats(json);
      })
      .catch(err => setError(err instanceof Error ? err.message : "Betöltési hiba."));
  }, []);

  const metrics: [string, number | undefined, string][] = [
    ["Felhasználók", stats?.users, "Regisztrált fiókok"],
    ["Aktív előfizetések", stats?.active_subscriptions, "Stripe hozzáférések"],
    ["Ingyenes hozzáférések", stats?.free_access_grants, "Admin által kiosztott kategóriák"],
    ["Feladatsorok", stats?.papers, "Publikált és előkészített tartalom"],
    ["Feladatok", stats?.tasks, "A feladatbankban"],
    ["Megoldási próbálkozások", stats?.attempts, "Felhasználói aktivitás"]
  ];

  return (
    <div className="shell">
      <SiteHeader />
      <main className="container" style={{ paddingTop: 38, paddingBottom: 48 }}>
        <AdminTabs />
        <section className="page-heading">
          <div className="eyebrow">Adminisztráció · tulajdonosi hozzáférés</div>
          <h1>Platformkezelés.</h1>
          <p className="lead">Innen kezelheted a felhasználókat, az ingyenes és fizetős hozzáféréseket, valamint a matematika felkészítő tartalmait.</p>
        </section>

        {error && <div className="callout" style={{ marginBottom: 18 }}>{error}</div>}

        <section className="grid grid-3">
          {metrics.map(([label, value, note]) => (
            <div className="card" key={label}>
              <div className="stat-label">{label}</div>
              <div className="stat-value">{value ?? "—"}</div>
              <div className="stat-note">{note}</div>
            </div>
          ))}
        </section>

        <section className="section-heading">
          <div className="section-kicker">Kezelőeszközök</div>
          <h2>Minden, ami a platform működtetéséhez kell.</h2>
          <p className="section-intro">A rendszerben egyetlen adminisztrátori szerepkör van. Minden további fiók felhasználói fiók, amely előfizetéssel vagy admin által kiosztott ingyenes hozzáféréssel használhatja a választott kategóriát.</p>
        </section>

        <section className="grid grid-2">
          {adminSections.map((section, index) => (
            <Link href={section.href} className="card topic-card" key={section.href}>
              <div className="row" style={{ alignItems: "flex-start" }}>
                <div className="topic-icon">{section.icon}</div>
                <span className="pill">{String(index + 1).padStart(2, "0")}</span>
              </div>
              <h3>{section.title}</h3>
              <p className="topic-desc">{section.description}</p>
              <span className="small" style={{ color: "var(--brand)", fontWeight: 800, marginTop: "auto" }}>Megnyitás →</span>
            </Link>
          ))}
        </section>
      </main>
      <SiteFooter />
    </div>
  );
}
