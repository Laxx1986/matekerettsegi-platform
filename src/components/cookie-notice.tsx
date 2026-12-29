"use client";

import Link from "next/link";
import { useEffect, useState } from "react";

const KEY = "eduup-suti-tajekoztatas";

export function CookieNotice() {
  const [visible, setVisible] = useState(false);

  useEffect(() => {
    try {
      setVisible(window.localStorage.getItem(KEY) !== "ok");
    } catch {
      setVisible(true);
    }
  }, []);

  if (!visible) return null;

  function accept() {
    try {
      window.localStorage.setItem(KEY, "ok");
    } catch {
      // ha a böngésző nem enged tárolni, a sáv a következő látogatáskor újra megjelenik
    }
    setVisible(false);
  }

  return (
    <div className="cookie-notice" role="region" aria-label="Sütitájékoztatás">
      <p>
        Az oldal csak a működéshez szükséges sütiket és böngészőtárolót használja.{" "}
        <Link href="/sutik">Részletek</Link>
      </p>
      <button type="button" className="btn btn-primary" onClick={accept}>Rendben</button>
    </div>
  );
}
