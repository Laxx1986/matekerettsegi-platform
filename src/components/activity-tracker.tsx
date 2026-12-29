"use client";

import { usePathname } from "next/navigation";
import { useEffect } from "react";
import { createClient } from "@/lib/supabase/client";

/** Belépett felhasználónál percenként jelez, amíg a lap látható. */
export function ActivityTracker() {
  const pathname = usePathname();

  useEffect(() => {
    if (pathname.startsWith("/admin") || !process.env.NEXT_PUBLIC_SUPABASE_URL) return;
    let stopped = false;
    async function ping(view: boolean) {
      if (stopped || document.visibilityState !== "visible") return;
      try {
        const { data } = await createClient().auth.getSession();
        if (!data.session) return;
        await fetch("/api/activity", {
          method: "POST",
          headers: { "Content-Type": "application/json" },
          body: JSON.stringify({ path: pathname, view, device: window.matchMedia("(max-width: 820px)").matches ? "mobile" : "desktop" })
        });
      } catch {
        // a mérés soha nem zavarhatja a gyakorlást
      }
    }
    void ping(true);
    const timer = window.setInterval(() => void ping(false), 60_000);
    return () => { stopped = true; window.clearInterval(timer); };
  }, [pathname]);

  return null;
}
