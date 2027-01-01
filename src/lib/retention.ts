// Adatmegőrzési határidők (az Adatkezelési tájékoztató 3. pontja). Tiszta függvények: eldöntik, mi járt le.
export const PENDING_DAYS = 30;
export const UNSUBSCRIBED_DAYS = 365;
export const INACTIVE_DAYS = 730;

const DAY = 86_400_000;
const latest = (...values: (string | null | undefined)[]) =>
  Math.max(0, ...values.filter((v): v is string => !!v).map(v => Date.parse(v)));

export type SubscriberRow = {
  id: string; email: string; status: string; synced_at: string | null;
  created_at: string; updated_at: string | null; consented_at: string | null;
  unsubscribed_at: string | null; lead_started_at: string | null;
};
export type AccountRow = {
  id: string; email: string; role: string; createdAt: string; lastSignInAt: string | null; lastSeenAt: string | null;
  subscription: { status: string; current_period_end: string | null } | null;
  grants: { access_until: string | null; revoked_at: string | null }[];
};

/** Van-e most élő hozzáférés. */
export function hasAccess(account: AccountRow, now: number) {
  const sub = account.subscription;
  if (sub && ["active", "trialing", "past_due"].includes(sub.status)
    && (!sub.current_period_end || Date.parse(sub.current_period_end) > now)) return true;
  return account.grants.some(g => !g.revoked_at && (!g.access_until || Date.parse(g.access_until) > now));
}

/** Az utolsó nyom: regisztráció, belépés, látogatás vagy a hozzáférés vége. */
export function accountActivity(account: AccountRow) {
  return latest(account.createdAt, account.lastSignInAt, account.lastSeenAt, account.subscription?.current_period_end,
    ...account.grants.map(g => g.revoked_at ?? g.access_until));
}

/** Csak sima felhasználói fiók járhat le, admin soha. */
export const expiredAccounts = (accounts: AccountRow[], now: number) =>
  accounts.filter(a => a.role === "user" && !hasAccess(a, now) && now - accountActivity(a) > INACTIVE_DAYS * DAY);

export function expiredSubscribers(rows: SubscriberRow[], accounts: AccountRow[], now: number) {
  const byEmail = new Map(accounts.map(a => [a.email.toLowerCase(), a]));
  return rows.filter(row => {
    if (row.status === "pending") return now - latest(row.created_at, row.updated_at) > PENDING_DAYS * DAY;
    if (row.status !== "subscribed") return now - latest(row.unsubscribed_at ?? row.updated_at, row.created_at) > UNSUBSCRIBED_DAYS * DAY;
    const account = byEmail.get(row.email.toLowerCase());
    if (account && hasAccess(account, now)) return false;
    const seen = Math.max(latest(row.created_at, row.updated_at, row.consented_at, row.lead_started_at), account ? accountActivity(account) : 0);
    return now - seen > INACTIVE_DAYS * DAY;
  });
}
