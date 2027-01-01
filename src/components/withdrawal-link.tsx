"use client";

import Link from "next/link";
import { useEffect, useState } from "react";
import { createClient } from "@/lib/supabase/client";

/** Szerény lábléc-hivatkozás, csak annak, akinek még nyitva van az elállási határideje. */
export function WithdrawalLink() {
  const [open, setOpen] = useState(false);
  useEffect(() => {
    let mounted = true;
    void createClient().auth.getSession()
      .then(async ({ data: { session } }) => {
        if (!session) return;
        const response = await fetch("/api/billing/withdrawal");
        if (!response.ok) return;
        const json = await response.json();
        if (mounted) setOpen((json.items?.length ?? 0) > 0);
      })
      .catch(() => {});
    return () => { mounted = false; };
  }, []);
  return open ? <Link href="/elallas">Elállás a szerződéstől</Link> : null;
}
