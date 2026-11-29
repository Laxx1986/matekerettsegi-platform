"use client";

import { Suspense, useState } from "react";
import { useRouter, useSearchParams } from "next/navigation";
import { createClient } from "@/lib/supabase/client";
import { SiteHeader } from "@/components/site-header";
import { SiteFooter } from "@/components/site-footer";

function ConfirmInviteContent() {
  const searchParams = useSearchParams();
  const router = useRouter();
  const [busy, setBusy] = useState(false);
  const [message, setMessage] = useState("");

  const tokenHash = searchParams.get("token_hash");
  const tokenType = searchParams.get("type");
  const requestedNext = searchParams.get("next");
  const next = requestedNext?.startsWith("/") && !requestedNext.startsWith("//")
    ? requestedNext
    : "/jelszo-beallitas";

  async function acceptInvite() {
    if (!tokenHash || tokenType !== "invite") {
      setMessage("A meghívó hivatkozása hiányos vagy hibás. Kérj új meghívót az adminisztrátortól.");
      return;
    }

    setBusy(true);
    setMessage("");
    try {
      const supabase = createClient();
      const { error } = await supabase.auth.verifyOtp({
        token_hash: tokenHash,
        type: "invite"
      });

      if (error) {
        throw new Error("A meghívó már felhasználásra került vagy lejárt. Kérj új meghívót az adminisztrátortól.");
      }

      router.replace(next);
      router.refresh();
    } catch (error) {
      setMessage(error instanceof Error ? error.message : "A meghívó elfogadása nem sikerült.");
    } finally {
      setBusy(false);
    }
  }

  return (
    <div className="shell">
      <SiteHeader />
      <main className="container" style={{ maxWidth: 600, paddingBottom: 45 }}>
        <section className="card auth-card panel-glow">
          <div className="eyebrow">Ingyenes hozzáférés</div>
          <h1 style={{ fontSize: 36, marginTop: 10 }}>Meghívó elfogadása</h1>
          <p className="muted" style={{ lineHeight: 1.75, fontSize: 14 }}>
            A meghívó megerősítéséhez kattints az alábbi gombra. Ezután beállíthatod a jelszavadat.
          </p>
          <button className="btn btn-primary" type="button" onClick={acceptInvite} disabled={busy || !tokenHash || tokenType !== "invite"} style={{ marginTop: 20 }}>
            {busy ? "Ellenőrzés…" : "Meghívó megerősítése"}
          </button>
          {message && <div className="callout" role="alert" style={{ marginTop: 16 }}>{message}</div>}
        </section>
      </main>
      <SiteFooter />
    </div>
  );
}

export default function ConfirmInvitePage() {
  return (
    <Suspense fallback={<div className="shell"><main className="container">Betöltés…</main></div>}>
      <ConfirmInviteContent />
    </Suspense>
  );
}
