import { createAdminClient } from "@/lib/supabase/admin";
import { fetchAll } from "@/lib/server/fetch-all";
import { expiredAccounts, expiredSubscribers, type AccountRow, type SubscriberRow } from "@/lib/retention";

// Egy futásban legfeljebb ennyi törlés, hogy egy hiba ne tudjon mindent egyszerre elvinni.
const LIMIT = 100;

type Db = ReturnType<typeof createAdminClient>;

/** Ha bármelyik lekérdezés hibázik, az egész futás leáll törlés nélkül. */
async function loadAccounts(db: Db): Promise<AccountRow[]> {
  const signIns = new Map<string, string | null>();
  for (let page = 1; ; page++) {
    const { data, error } = await db.auth.admin.listUsers({ page, perPage: 200 });
    if (error) throw error;
    for (const user of data.users) signIns.set(user.id, user.last_sign_in_at ?? null);
    if (data.users.length < 200) break;
  }
  const [profiles, subs, grants, visits] = await Promise.all([
    fetchAll<{ id: string; email: string | null; role: string; created_at: string }>((a, b) => db.from("profiles").select("id,email,role,created_at").order("id").range(a, b)),
    fetchAll<{ user_id: string; status: string; current_period_end: string | null }>((a, b) => db.from("subscriptions").select("user_id,status,current_period_end").order("user_id").range(a, b)),
    fetchAll<{ user_id: string; access_until: string | null; revoked_at: string | null }>((a, b) => db.from("manual_access_grants").select("user_id,access_until,revoked_at").order("id").range(a, b)),
    fetchAll<{ user_id: string; last_seen_at: string | null }>((a, b) => db.from("user_visits").select("user_id,last_seen_at").order("user_id").range(a, b))
  ]);
  return profiles.map(p => ({
    id: p.id,
    email: p.email ?? "",
    role: p.role,
    createdAt: p.created_at,
    lastSignInAt: signIns.get(p.id) ?? null,
    lastSeenAt: visits.filter(v => v.user_id === p.id).map(v => v.last_seen_at).filter(Boolean).sort().at(-1) ?? null,
    subscription: subs.find(s => s.user_id === p.id) ?? null,
    grants: grants.filter(g => g.user_id === p.id)
  }));
}

/** A hírlevélküldőnél lévő névjegyet is törli. Hiba esetén a sor marad, és legközelebb újrapróbáljuk. */
async function removeContact(email: string) {
  const key = process.env.BREVO_API_KEY;
  if (!key) return false;
  const response = await fetch(`https://api.brevo.com/v3/contacts/${encodeURIComponent(email)}`, { method: "DELETE", headers: { "api-key": key } });
  return response.ok || response.status === 404;
}

export async function runRetention(now = Date.now()) {
  const db = createAdminClient();
  const accounts = await loadAccounts(db);
  const subscribers = await fetchAll<SubscriberRow>((a, b) => db.from("newsletter_subscribers")
    .select("id,email,status,synced_at,created_at,updated_at,consented_at,unsubscribed_at,lead_started_at").order("id").range(a, b));

  let removedSubscribers = 0;
  for (const row of expiredSubscribers(subscribers, accounts, now).slice(0, LIMIT)) {
    if (row.synced_at && !await removeContact(row.email)) continue;
    const { error } = await db.from("newsletter_subscribers").delete().eq("id", row.id);
    if (error) console.error("Adattörlés, feliratkozó:", error.message);
    else removedSubscribers++;
  }

  let removedAccounts = 0;
  for (const account of expiredAccounts(accounts, now).slice(0, LIMIT)) {
    // A fiókkal a tanulási adatok is törlődnek; a befizetés sora a személy nélkül megmarad a könyveléshez.
    const { error } = await db.auth.admin.deleteUser(account.id);
    if (error) console.error("Adattörlés, fiók:", account.id, error.message);
    else removedAccounts++;
  }

  if (removedSubscribers || removedAccounts) {
    await db.from("admin_audit_log").insert({ admin_id: null, action: "retention_cleanup", entity_type: "retention", details: { subscribers: removedSubscribers, accounts: removedAccounts } });
  }
  return { subscribers: removedSubscribers, accounts: removedAccounts };
}
