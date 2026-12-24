/** A Supabase Auth angol hibáit magyar, a felhasználónak érthető üzenetre fordítja. */
export function authErrorMessage(error: unknown, fallback: string): string {
  const e = (typeof error === "object" && error !== null ? error : {}) as { code?: string; message?: string; status?: number };
  switch (e.code) {
    case "invalid_credentials": return "Hibás e-mail cím vagy jelszó.";
    case "email_not_confirmed": return "Előbb erősítsd meg az e-mail címedet a kapott levélben.";
    case "weak_password": return "Ez a jelszó túl gyenge, vagy már szerepelt adatszivárgásban. Válassz hosszabb, egyedi jelszót.";
    case "same_password": return "Az új jelszó nem egyezhet a régivel.";
    case "user_already_exists":
    case "email_exists": return "Ha az e-mail cím érvényes, küldtünk egy megerősítő levelet.";
    case "email_address_invalid":
    case "validation_failed": return "Érvényes e-mail címet adj meg.";
    case "over_request_rate_limit":
    case "over_email_send_rate_limit": return "Túl sok próbálkozás történt. Várj pár percet, és próbáld újra.";
  }
  if (e.status === 429) return "Túl sok próbálkozás történt. Várj pár percet, és próbáld újra.";
  return fallback;
}
