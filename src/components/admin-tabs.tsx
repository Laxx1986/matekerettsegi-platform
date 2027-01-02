"use client";

import Link from "next/link";
import { usePathname } from "next/navigation";

const TABS = [
  ["/admin/crm", "CRM"], ["/admin/dashboard", "Dashboard"], ["/admin/arak", "Árak"], ["/admin/landing", "Landing"],
  ["/admin/felhasznalok", "Felhasználók"], ["/admin/tartalom", "Feladatbank"],
  ["/admin/importok", "Import"], ["/admin/teszt", "Teszt"], ["/admin/hirlevel", "Hírlevél"], ["/admin/feliratkozok", "Feliratkozók"], ["/admin/levelek", "Levélsorozat"], ["/admin/elofizetoi-levelek", "Előfizetői levelek"]
];

export function AdminTabs() {
  const pathname = usePathname();
  return (
    <nav className="admin-tabs" aria-label="Admin menü">
      {TABS.map(([href, label]) => <Link key={href} href={href} aria-current={pathname === href ? "page" : undefined}>{label}</Link>)}
    </nav>
  );
}
