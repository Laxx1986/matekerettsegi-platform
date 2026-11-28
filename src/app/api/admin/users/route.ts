import { NextResponse } from "next/server";
import { requireRole } from "@/lib/server/auth";
import { createAdminClient } from "@/lib/supabase/admin";

type CreateUserBody = {
  email?: string;
  full_name?: string;
  access_level?: "felveteli" | "kozep" | "emelt";
  access_until?: string | null;
  reason?: string | null;
};

async function findAuthUserByEmail(admin: ReturnType<typeof createAdminClient>, email: string) {
  for (let page = 1; page <= 10; page++) {
    const { data, error } = await admin.auth.admin.listUsers({ page, perPage: 1000 });
    if (error) throw error;
    const found = data.users.find(user => user.email?.toLowerCase() === email);
    if (found) return found;
    if (data.users.length < 1000) break;
  }
  return null;
}

function budapestEndOfDay(date: string) {
  if (!/^\d{4}-\d{2}-\d{2}$/.test(date)) {
    throw new Error("A lejárati dátum formátuma YYYY-MM-DD legyen.");
  }
  const parsed = new Date(`${date}T12:00:00Z`);
  if (Number.isNaN(parsed.getTime()) || parsed.toISOString().slice(0, 10) !== date) {
    throw new Error("Érvénytelen lejárati dátum.");
  }

  const parts = new Intl.DateTimeFormat("en-US", {
    timeZone: "Europe/Budapest",
    timeZoneName: "longOffset"
  }).formatToParts(parsed);
  const zone = parts.find(part => part.type === "timeZoneName")?.value ?? "GMT+01:00";
  const match = zone.match(/GMT([+-])(\d{1,2})(?::(\d{2}))?/);
  if (!match) throw new Error("A magyar időzóna nem határozható meg.");

  const minutes = (Number(match[2]) * 60 + Number(match[3] ?? 0)) * (match[1] === "-" ? -1 : 1);
  return new Date(Date.parse(`${date}T23:59:59.999Z`) - minutes * 60_000).toISOString();
}

export async function GET() {
  const auth = await requireRole(["admin"]);
  if (auth.status !== 200) {
    return NextResponse.json({ error: "Admin jogosultság szükséges." }, { status: auth.status });
  }

  const db = createAdminClient();
  const [profiles, attempts, grants, subscriptions, authUsers] = await Promise.all([
    db.auth.admin.listUsers({ page: 1, perPage: 1000 }),
    db.from("profiles")
      .select("id,email,full_name,role,is_active,created_at")
      .order("created_at", { ascending: false }),
    db.from("task_attempts").select("user_id,awarded_points,attempted_at"),
    db.from("manual_access_grants")
      .select("id,user_id,access_level,access_until,reason,created_at,revoked_at")
      .is("revoked_at", null),
    db.from("subscriptions").select("user_id,status,plan_code,current_period_end")
  ]);

  if (profiles.error) return NextResponse.json({ error: profiles.error.message }, { status: 500 });
  if (grants.error) return NextResponse.json({ error: grants.error.message }, { status: 500 });
  if (authUsers.error) return NextResponse.json({ error: authUsers.error.message }, { status: 500 });
  const authUsersById = new Map(authUsers.data.users.map(user => [user.id, user]));

  const activity = new Map<string, {
    attempts: number;
    points: number;
    last_attempt: string | null;
    subscription_status: string | null;
    plan_code: string | null;
    subscription_end: string | null;
  }>();

  for (const profile of profiles.data ?? []) {
    activity.set(profile.id, {
      attempts: 0,
      points: 0,
      last_attempt: null,
      subscription_status: null,
      plan_code: null,
      subscription_end: null
    });
  }

  for (const attempt of attempts.data ?? []) {
    const item = activity.get(attempt.user_id);
    if (!item) continue;
    item.attempts += 1;
    item.points += Number(attempt.awarded_points || 0);
    if (!item.last_attempt || attempt.attempted_at > item.last_attempt) {
      item.last_attempt = attempt.attempted_at;
    }
  }

  for (const subscription of subscriptions.data ?? []) {
    const item = activity.get(subscription.user_id);
    if (!item) continue;
    item.subscription_status = subscription.status;
    item.plan_code = subscription.plan_code;
    item.subscription_end = subscription.current_period_end;
  }

  const now = Date.now();
  const activeGrants = (grants.data ?? []).filter(grant =>
    !grant.access_until || new Date(grant.access_until).getTime() > now
  );
  const grantsByUser = new Map<string, typeof activeGrants>();
  for (const grant of activeGrants) {
    const list = grantsByUser.get(grant.user_id) ?? [];
    list.push(grant);
    grantsByUser.set(grant.user_id, list);
  }

  return NextResponse.json({
    users: (profiles.data ?? []).map(profile => ({
      ...profile,
      invitation_pending: !authUsersById.get(profile.id)?.email_confirmed_at,
      role: profile.role === "admin" ? "admin" : "user",
      activity: activity.get(profile.id),
      manual_access_grants: grantsByUser.get(profile.id) ?? []
    }))
  });
}

export async function POST(request: Request) {
  const auth = await requireRole(["admin"]);
  if (auth.status !== 200) {
    return NextResponse.json({ error: "Admin jogosultság szükséges." }, { status: auth.status });
  }

  const body = await request.json().catch(() => null) as (CreateUserBody & { action?: string }) | null;
  if (body?.action === "resend_invite") {
    const email = body.email?.trim().toLowerCase();
    if (!email || !/^\\S+@\\S+\\.\\S+$/.test(email)) {
      return NextResponse.json({ error: "Érvényes e-mail cím szükséges." }, { status: 400 });
    }
    const db = createAdminClient();
    const { data: authUsers, error: listError } = await db.auth.admin.listUsers({ page: 1, perPage: 1000 });
    if (listError) return NextResponse.json({ error: listError.message }, { status: 500 });
    const invitedUser = authUsers.users.find(user => user.email?.toLowerCase() === email);
    if (!invitedUser) return NextResponse.json({ error: "Ehhez az e-mail címhez nem található felhasználó." }, { status: 404 });
    if (invitedUser.email_confirmed_at) {
      return NextResponse.json({ error: "A felhasználó e-mail címe már meg van erősítve; új meghívóra nincs szükség." }, { status: 409 });
    }
    const { error } = await db.auth.resend({
      type: "signup",
      email,
      options: { emailRedirectTo: `${new URL(request.url).origin}/auth/callback?next=/jelszo-beallitas` }
    });
    if (error) {
      const rateLimited = /rate.?limit|email rate limit/i.test(error.message);
      return NextResponse.json({
        error: rateLimited ? "A Supabase e-mail-küldési korlátja még aktív. Később próbáld újra, vagy állíts be saját SMTP-t." : error.message
      }, { status: rateLimited ? 429 : 400 });
    }
    await db.from("admin_audit_log").insert({
      admin_id: auth.user!.id,
      action: "user_invitation_resent",
      entity_type: "profile",
      entity_id: invitedUser.id,
      details: { email }
    });
    return NextResponse.json({ ok: true, email });
  }

  const email = body?.email?.trim().toLowerCase();
  const fullName = body?.full_name?.trim() ?? "";
  const accessLevel = body?.access_level;

  if (!email || !/^\S+@\S+\.\S+$/.test(email)) {
    return NextResponse.json({ error: "Érvényes e-mail cím szükséges." }, { status: 400 });
  }
  if (!["felveteli", "kozep", "emelt"].includes(accessLevel ?? "")) {
    return NextResponse.json({ error: "Válaszd ki, melyik kategóriához járjon az ingyenes hozzáférés." }, { status: 400 });
  }

  let accessUntil: string | null = null;
  try {
    accessUntil = body?.access_until ? budapestEndOfDay(body.access_until) : null;
    if (accessUntil && new Date(accessUntil) <= new Date()) {
      return NextResponse.json({ error: "A lejárati dátum csak jövőbeli nap lehet." }, { status: 400 });
    }
  } catch (error) {
    return NextResponse.json({ error: error instanceof Error ? error.message : "Érvénytelen dátum." }, { status: 400 });
  }

  const db = createAdminClient();
  let user = null as Awaited<ReturnType<typeof findAuthUserByEmail>>;
  let invitationSent = false;

  const { data: invitation, error: inviteError } = await db.auth.admin.inviteUserByEmail(email, {
    data: { full_name: fullName },
    redirectTo: `${new URL(request.url).origin}/auth/callback?next=/jelszo-beallitas`
  });

  if (!inviteError && invitation.user) {
    user = invitation.user;
    invitationSent = true;
  } else {
    try {
      user = await findAuthUserByEmail(db, email);
    } catch (error) {
      return NextResponse.json({
        error: error instanceof Error ? error.message : "A meglévő fiók keresése sikertelen."
      }, { status: 500 });
    }
  }

  if (!user) {
    return NextResponse.json({
      error: inviteError?.message ?? "A meghívó létrehozása sikertelen."
    }, { status: 400 });
  }

  const { data: existingProfile } = await db.from("profiles")
    .select("id,role")
    .eq("id", user.id)
    .maybeSingle();

  if (existingProfile?.role === "admin") {
    return NextResponse.json({ error: "Az adminisztrátori fióknak nem adható felhasználói hozzáférés." }, { status: 409 });
  }

  const { error: profileError } = await db.from("profiles").upsert({
    id: user.id,
    email,
    full_name: fullName || user.user_metadata?.full_name || "",
    role: "user",
    is_active: true
  }, { onConflict: "id" });

  if (profileError) {
    if (invitationSent) await db.auth.admin.deleteUser(user.id);
    return NextResponse.json({ error: "A felhasználói profil mentése nem sikerült: " + profileError.message }, { status: 500 });
  }

  const { error: revokeError } = await db.from("manual_access_grants")
    .update({ revoked_at: new Date().toISOString() })
    .eq("user_id", user.id)
    .eq("access_level", accessLevel!)
    .is("revoked_at", null);

  if (revokeError) {
    return NextResponse.json({ error: "A korábbi hozzáférés frissítése nem sikerült: " + revokeError.message }, { status: 500 });
  }

  const { data: grant, error: grantError } = await db.from("manual_access_grants")
    .insert({
      user_id: user.id,
      access_level: accessLevel,
      access_until: accessUntil,
      granted_by: auth.user!.id,
      reason: body?.reason?.trim() || "Adminisztrátor által biztosított ingyenes hozzáférés"
    })
    .select("id,access_level,access_until")
    .single();

  if (grantError) {
    return NextResponse.json({ error: "A profil létrejött, de a hozzáférés kiosztása sikertelen: " + grantError.message }, { status: 500 });
  }

  await db.from("admin_audit_log").insert({
    admin_id: auth.user!.id,
    action: invitationSent ? "user_invited_with_free_access" : "free_access_granted",
    entity_type: "manual_access_grant",
    entity_id: grant.id,
    details: { user_id: user.id, email, access_level: accessLevel, access_until: accessUntil }
  });

  return NextResponse.json({
    ok: true,
    user_id: user.id,
    email,
    invitation_sent: invitationSent,
    grant
  });
}

export async function PATCH(request: Request) {
  const auth = await requireRole(["admin"]);
  if (auth.status !== 200) {
    return NextResponse.json({ error: "Admin jogosultság szükséges." }, { status: auth.status });
  }

  const body = await request.json().catch(() => null) as {
    user_id?: string;
    is_active?: boolean;
    revoke_grant_id?: string;
  } | null;

  const db = createAdminClient();

  if (body?.revoke_grant_id) {
    const { data: grant, error } = await db.from("manual_access_grants")
      .update({ revoked_at: new Date().toISOString() })
      .eq("id", body.revoke_grant_id)
      .is("revoked_at", null)
      .select("id,user_id,access_level")
      .maybeSingle();

    if (error || !grant) {
      return NextResponse.json({ error: error?.message ?? "Aktív ingyenes hozzáférés nem található." }, { status: 404 });
    }

    await db.from("admin_audit_log").insert({
      admin_id: auth.user!.id,
      action: "manual_access_revoked",
      entity_type: "manual_access_grant",
      entity_id: grant.id,
      details: { user_id: grant.user_id, access_level: grant.access_level }
    });

    return NextResponse.json({ ok: true, grant });
  }

  if (!body?.user_id || typeof body.is_active !== "boolean") {
    return NextResponse.json({ error: "Felhasználóazonosító és aktív állapot szükséges." }, { status: 400 });
  }
  if (body.is_active === false && body.user_id === auth.user!.id) {
    return NextResponse.json({ error: "A saját admin fiókodat nem tilthatod le innen." }, { status: 409 });
  }

  const { data: profile, error } = await db.from("profiles")
    .update({ is_active: body.is_active })
    .eq("id", body.user_id)
    .neq("role", "admin")
    .select("id,email,role,is_active")
    .maybeSingle();

  if (error || !profile) {
    return NextResponse.json({ error: error?.message ?? "Felhasználó nem található, vagy adminisztrátor." }, { status: 404 });
  }

  await db.from("admin_audit_log").insert({
    admin_id: auth.user!.id,
    action: "user_account_updated",
    entity_type: "profile",
    entity_id: body.user_id,
    details: { is_active: body.is_active }
  });

  return NextResponse.json({ profile });
}


export async function DELETE(request: Request) {
  const auth = await requireRole(["admin"]);
  if (auth.status !== 200) {
    return NextResponse.json({ error: "Admin jogosultság szükséges." }, { status: auth.status });
  }

  const body = await request.json().catch(() => null) as { user_id?: string } | null;
  if (!body?.user_id) {
    return NextResponse.json({ error: "Felhasználóazonosító szükséges." }, { status: 400 });
  }
  if (body.user_id === auth.user!.id) {
    return NextResponse.json({ error: "A saját adminisztrátori fiókodat nem törölheted." }, { status: 409 });
  }

  const db = createAdminClient();
  const { data: profile, error: profileError } = await db
    .from("profiles")
    .select("id,email,role")
    .eq("id", body.user_id)
    .maybeSingle();

  if (profileError) {
    return NextResponse.json({ error: profileError.message }, { status: 500 });
  }
  if (!profile) {
    return NextResponse.json({ error: "A felhasználó nem található." }, { status: 404 });
  }
  if (profile.role === "admin") {
    return NextResponse.json({ error: "Adminisztrátori fiókot innen nem lehet törölni." }, { status: 409 });
  }

  const { data: subscription, error: subscriptionError } = await db
    .from("subscriptions")
    .select("status,stripe_subscription_id,current_period_end")
    .eq("user_id", body.user_id)
    .maybeSingle();

  if (subscriptionError) {
    return NextResponse.json({ error: subscriptionError.message }, { status: 500 });
  }
  if (subscription?.stripe_subscription_id && ["active", "trialing", "past_due", "incomplete"].includes(subscription.status)) {
    return NextResponse.json({
      error: "A felhasználónak még Stripe-előfizetése van. Előbb mondd le az előfizetést, majd a törlés újra megpróbálható."
    }, { status: 409 });
  }

  const { error: auditError } = await db.from("admin_audit_log").insert({
    admin_id: auth.user!.id,
    action: "user_account_deleted",
    entity_type: "profile",
    entity_id: body.user_id,
    details: { email: profile.email, role: profile.role }
  });
  if (auditError) {
    return NextResponse.json({ error: "A törlés naplózása nem sikerült: " + auditError.message }, { status: 500 });
  }

  const { error: deleteError } = await db.auth.admin.deleteUser(body.user_id);
  if (deleteError) {
    return NextResponse.json({ error: "A felhasználó törlése nem sikerült: " + deleteError.message }, { status: 500 });
  }

  return NextResponse.json({ ok: true, user_id: body.user_id });
}
