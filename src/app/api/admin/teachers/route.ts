import { NextResponse } from "next/server";
import { requireRole } from "@/lib/server/auth";
import { createAdminClient } from "@/lib/supabase/admin";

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

export async function POST(request: Request) {
  const auth = await requireRole(["admin"]);
  if (auth.status !== 200) return NextResponse.json({ error: "Admin jogosultság szükséges." }, { status: auth.status });
  const body = await request.json().catch(() => null) as { email?: string; full_name?: string; max_classes?: number; expires_at?: string | null } | null;
  const email = body?.email?.trim().toLowerCase();
  const fullName = body?.full_name?.trim() ?? "";
  const maxClasses = Number(body?.max_classes ?? 1);
  const rawExpiry=body?.expires_at||null;
  const expiresAt=rawExpiry&&/^\d{4}-\d{2}-\d{2}$/.test(rawExpiry)?`${rawExpiry}T23:59:59.999Z`:rawExpiry;
  if (!email || !/^\S+@\S+\.\S+$/.test(email) || !Number.isInteger(maxClasses) || maxClasses < 1 || maxClasses > 50) {
    return NextResponse.json({ error: "Érvényes email és 1–50 közötti osztálylimit szükséges." }, { status: 400 });
  }
  const admin = createAdminClient();
  let user = null as Awaited<ReturnType<typeof findAuthUserByEmail>>;
  let invitationSent = false;
  const { data: invitation, error: inviteError } = await admin.auth.admin.inviteUserByEmail(email, {
    data: { full_name: fullName, account_kind: "teacher" },
    redirectTo: `${new URL(request.url).origin}/auth/callback?next=/tanar`
  });
  if (!inviteError && invitation.user) { user = invitation.user; invitationSent = true; }
  else {
    try { user = await findAuthUserByEmail(admin, email); }
    catch (error) { return NextResponse.json({ error: error instanceof Error ? error.message : "Felhasználó keresése sikertelen." }, { status: 500 }); }
    if (!user) return NextResponse.json({ error: inviteError?.message ?? "A tanári meghívás nem sikerült." }, { status: 400 });
    const { data: existingProfile } = await admin.from("profiles").select("role").eq("id", user.id).maybeSingle();
    if (existingProfile?.role === "admin") return NextResponse.json({ error: "Admin fiók nem alakítható át tanári fiókká." }, { status: 409 });
  }
  const { error: profileError } = await admin.from("profiles").update({ role: "teacher", full_name: fullName, teacher_max_classes: maxClasses, teacher_access_expires_at: expiresAt, is_active: true, must_change_password: false }).eq("id", user.id);
  if (profileError) {
    if (invitationSent) await admin.auth.admin.deleteUser(user.id);
    return NextResponse.json({ error: "A tanári profil létrejöttét nem sikerült befejezni: " + profileError.message }, { status: 500 });
  }
  await admin.from("admin_audit_log").insert({ admin_id: auth.user!.id, action: invitationSent ? "teacher_invited" : "teacher_role_granted", entity_type: "profile", entity_id: user.id, details: { email, max_classes: maxClasses, expires_at: expiresAt } });
  return NextResponse.json({ ok: true, teacher_id: user.id, email, invitation_sent: invitationSent, existing_account: !invitationSent });
}
