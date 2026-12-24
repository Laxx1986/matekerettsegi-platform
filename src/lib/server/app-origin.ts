/**
 * Az oldal nyilvános címe. A NEXT_PUBLIC_APP_URL az irányadó: a kérés Host fejléce proxy mögött
 * belső cím lehet, és a látogató is hamisíthatja, ezért levélbe vagy átirányításba nem kerülhet.
 */
export function appOrigin(request: Request): string {
  const configured = process.env.NEXT_PUBLIC_APP_URL;
  if (configured) {
    try { return new URL(configured).origin; } catch { /* hibás beállítás: a kérés címe marad */ }
  }
  return new URL(request.url).origin;
}
