import type Stripe from "stripe";
import type { createAdminClient } from "@/lib/supabase/admin";
import { sendMail } from "@/lib/server/mail";
import { temporaryPassword } from "@/lib/temp-password";
import { LEGAL } from "@/lib/legal-config";

// Fiók nélküli (szülői) megrendelés: a fiók csak a sikeres fizetés után jön létre.
type Db = ReturnType<typeof createAdminClient>;
export type GuestAccount = { userId: string; email: string; needsPassword: boolean };

export async function ensureGuestAccount(db: Db, metadata: Stripe.Metadata): Promise<GuestAccount> {
  const email = (metadata.guestEmail ?? "").trim().toLowerCase();
  if (!email) throw new Error("A vendég megrendelésnél hiányzik az e-mail cím.");
  const { data: profile, error } = await db.from("profiles").select("id").eq("email", email).maybeSingle();
  if (error) throw new Error(error.message);

  if (!profile) {
    const created = await db.auth.admin.createUser({
      email,
      password: temporaryPassword(),
      email_confirm: true,
      user_metadata: {
        full_name: metadata.guestName ?? "",
        terms_accepted_at: metadata.termsAcceptedAt ?? null,
        ...(metadata.newsletterText ? { newsletter_opt_in: true, newsletter_consent_text: metadata.newsletterText } : {})
      },
      app_metadata: { must_change_password: true, welcome_pending: true }
    });
    if (created.error || !created.data.user) throw new Error(created.error?.message ?? "A fiók létrehozása nem sikerült.");
    return { userId: created.data.user.id, email, needsPassword: true };
  }

  const existing = await db.auth.admin.getUserById(profile.id);
  if (existing.error || !existing.data.user) throw new Error(existing.error?.message ?? "A fiók nem olvasható.");
  const user = existing.data.user;
  // Meg nem erősített fióknál nem tudni, ki adta meg a jelszót, ezért új kezdő jelszó jár.
  if (!user.email_confirmed_at) {
    const updated = await db.auth.admin.updateUserById(user.id, {
      password: temporaryPassword(),
      email_confirm: true,
      app_metadata: { must_change_password: true, welcome_pending: true }
    });
    if (updated.error) throw new Error(updated.error.message);
    return { userId: user.id, email, needsPassword: true };
  }
  return { userId: user.id, email, needsPassword: user.app_metadata?.welcome_pending === true };
}

const withdrawalText = (origin: string, firstPurchase: boolean) =>
  `Elállni a vásárlástól számított 14 napon belül lehet, a ${LEGAL.email} címen${firstPurchase ? `, vagy belépés után itt: ${origin}/elallas` : ""}. Kérdés esetén is ide írj.`;

/** Visszaigazolás annak, aki bejelentkezve vásárolt. */
export async function sendPurchaseMail(db: Db, userId: string, origin: string, firstPurchase: boolean, amount: number | null) {
  const { data, error } = await db.from("profiles").select("email").eq("id", userId).maybeSingle();
  if (error) throw new Error(error.message);
  if (!data?.email) return;
  await sendMail(data.email, "EduUp: visszaigazoljuk a megrendelésedet",
    `Szia!\n\nKöszönjük a megrendelést, a hozzáférés aktív.\n\nFizetett összeg: ${Math.round((amount ?? 0) / 100)} Ft\nA csomag és a lejárat itt látható: ${origin}/elofizetes\n\nMegrendelés és feltételek: ${origin}/aszf\n${withdrawalText(origin, firstPurchase)}\n\nEduUp`);
}

/** A levél a hozzáférés kiosztása után megy ki. Hiba esetén a Stripe újraküldi az eseményt. */
export async function sendAccessMail(db: Db, account: GuestAccount, origin: string, firstPurchase: boolean) {
  const login = `${origin}/belepes`;
  const terms = `Megrendelés és feltételek: ${origin}/aszf\n${withdrawalText(origin, firstPurchase)}`;
  if (!account.needsPassword) {
    await sendMail(account.email, "Aktív az EduUp hozzáférésed",
      `Szia!\n\nMegkaptuk a fizetést, a hozzáférés aktív. Ehhez az e-mail címhez már tartozik fiók, ezért a megszokott jelszavaddal tudsz belépni:\n${login}\n\nHa nem emlékszel rá, itt kérhetsz újat: ${origin}/elfelejtett-jelszo\n\n${terms}\n\nEduUp`);
    return;
  }
  const password = temporaryPassword();
  const updated = await db.auth.admin.updateUserById(account.userId, { password });
  if (updated.error) throw new Error(updated.error.message);
  await sendMail(account.email, "Elindult az EduUp hozzáférésed: a belépési adataid",
    `Szia!\n\nKöszönjük a megrendelést, a hozzáférés aktív.\n\nBelépés: ${login}\nFelhasználónév: ${account.email}\nKezdő jelszó: ${password}\n\nAz első belépéskor kérni fogjuk, hogy állíts be saját jelszót.\n\n${terms}\n\nEduUp`);
  const done = await db.auth.admin.updateUserById(account.userId, { app_metadata: { must_change_password: true, welcome_pending: false } });
  if (done.error) console.error("Üdvözlőlevél jelölése:", done.error.message);
}
