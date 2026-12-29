"use client";

import Script from "next/script";
import { useEffect, useRef, useState } from "react";

type Api = {
  render: (element: HTMLElement, options: Record<string, unknown>) => string;
  remove: (id: string) => void;
};

export function Turnstile({ siteKey, onToken }: { siteKey: string; onToken: (token: string) => void }) {
  const box = useRef<HTMLDivElement>(null);
  const [ready, setReady] = useState(false);

  useEffect(() => {
    const api = (window as unknown as { turnstile?: Api }).turnstile;
    if (!ready || !api || !box.current) return;
    const id = api.render(box.current, {
      sitekey: siteKey,
      language: "hu",
      size: "flexible",
      callback: onToken,
      "expired-callback": () => onToken(""),
      "error-callback": () => onToken("")
    });
    return () => api.remove(id);
  }, [ready, siteKey, onToken]);

  return (
    <>
      <Script src="https://challenges.cloudflare.com/turnstile/v0/api.js?render=explicit" strategy="afterInteractive" onReady={() => setReady(true)} />
      <div ref={box} style={{ marginBottom: 12 }} />
    </>
  );
}
