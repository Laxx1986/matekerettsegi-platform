import { redirect } from "next/navigation";
import type { ReactNode } from "react";
import { requireRole } from "@/lib/server/auth";

/** Az admin felület vázát is csak aktív adminisztrátor kapja meg. */
export default async function AdminLayout({ children }: { children: ReactNode }) {
  const auth = await requireRole(["admin"]);
  if (auth.status === 401) redirect("/belepes?next=/admin");
  if (auth.status !== 200) redirect("/");
  return children;
}
