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
  const auth = await requireRole(["teacher"]);
  if (auth.status !== 200) return NextResponse.json({ error: "Aktív tanári jogosultság szükséges." }, { status: auth.status });
  const body = await request.json().catch(() => null) as { action?: string; classroom_id?: string; email?: string; full_name?: string; student_id?: string } | null;
  const db = createAdminClient();
  if (body?.action === "remove_student") {
    if (!body.classroom_id || !body.student_id) return NextResponse.json({ error: "Osztály és tanulóazonosító szükséges." }, { status: 400 });
    const { data: classroom } = await db.from("classrooms").select("id,teacher_id").eq("id",body.classroom_id).eq("teacher_id",auth.user!.id).single();
    if (!classroom) return NextResponse.json({ error: "Nem a saját osztályod." }, { status: 403 });
    const { error } = await db.from("class_members").update({ status:"removed" }).eq("classroom_id",body.classroom_id).eq("student_id",body.student_id).eq("status","active");
    if (error) return NextResponse.json({ error:error.message },{status:500});
    await db.from("admin_audit_log").insert({ admin_id:auth.user!.id,action:"student_removed_from_class",entity_type:"class_member",details:{ classroom_id:body.classroom_id,student_id:body.student_id } });
    return NextResponse.json({ok:true});
  }
  if (body?.action === "reset_password") {
    if (!body.classroom_id || !body.student_id) return NextResponse.json({ error: "Osztály és diákazonosító szükséges." }, { status: 400 });
    const { data: classroom } = await db.from("classrooms").select("id,teacher_id").eq("id", body.classroom_id).eq("teacher_id", auth.user!.id).single();
    const { data: membership } = await db.from("class_members").select("id").eq("classroom_id", body.classroom_id).eq("student_id", body.student_id).eq("status", "active").single();
    if (!classroom || !membership) return NextResponse.json({ error: "Ez a tanuló nem tartozik a saját osztályodhoz." }, { status: 403 });
    const { error: passError } = await db.auth.admin.updateUserById(body.student_id, { password: "11111111" });
    if (passError) return NextResponse.json({ error: passError.message }, { status: 500 });
    const { error } = await db.from("profiles").update({ must_change_password: true }).eq("id", body.student_id);
    if (error) return NextResponse.json({ error: error.message }, { status: 500 });
    await db.from("admin_audit_log").insert({ admin_id: auth.user!.id, action: "student_password_reset", entity_type: "profile", entity_id: body.student_id, details: { classroom_id: body.classroom_id } });
    return NextResponse.json({ ok: true, temporary_password: "11111111" });
  }
  const classroomId = body?.classroom_id;
  const email = body?.email?.trim().toLowerCase();
  if (!classroomId || !email || !/^\S+@\S+\.\S+$/.test(email)) return NextResponse.json({ error: "Osztály és érvényes email szükséges." }, { status: 400 });
  const { data: classroom } = await db.from("classrooms").select("id,teacher_id").eq("id", classroomId).eq("teacher_id", auth.user!.id).single();
  if (!classroom) return NextResponse.json({ error: "Nem a saját osztályod." }, { status: 403 });
  const { data: invitation, error: inviteError } = await db.auth.admin.inviteUserByEmail(email, { data: { full_name: body?.full_name?.trim() ?? "", account_kind: "student" }, redirectTo: `${new URL(request.url).origin}/auth/callback?next=/tanar` });
  let studentId = invitation.user?.id ?? null;
  let invitationSent = !!studentId;
  if (inviteError || !studentId) {
    let existing;
    try { existing = await findAuthUserByEmail(db,email); }
    catch (error) { return NextResponse.json({ error: error instanceof Error ? error.message : "Felhasználó keresése sikertelen." }, { status: 500 }); }
    if (!existing) return NextResponse.json({ error: inviteError?.message ?? "Tanulói meghívás sikertelen." }, { status: 400 });
    const { data: profile } = await db.from("profiles").select("role,is_active").eq("id",existing.id).maybeSingle();
    if (profile?.role !== "student" || !profile.is_active) return NextResponse.json({ error: "A megadott emailhez tartozó fiók nem aktív tanulói fiók." }, { status: 409 });
    studentId=existing.id; invitationSent=false;
  } else {
    const { error: profileError } = await db.from("profiles").update({ role: "student", full_name: body?.full_name?.trim() ?? "", must_change_password: false }).eq("id", studentId);
    if (profileError) return NextResponse.json({ error: profileError.message }, { status: 500 });
  }
  const { data: priorMember } = await db.from("class_members").select("id,status").eq("classroom_id",classroomId).eq("student_id",studentId).maybeSingle();
  if (priorMember?.status === "active") return NextResponse.json({ error: "Ez a tanuló már aktív tagja az osztálynak." }, { status: 409 });
  if (priorMember?.status === "removed") {
    const { error: restoreError } = await db.from("class_members").update({ status:"active",joined_at:new Date().toISOString() }).eq("id",priorMember.id);
    if (restoreError) return NextResponse.json({ error:restoreError.message },{status:500});
  } else {
    const { error: memberError } = await db.from("class_members").insert({ classroom_id: classroomId, student_id: studentId });
    if (memberError) return NextResponse.json({ error: memberError.message }, { status: 500 });
  }
  return NextResponse.json({ ok: true, student_id: studentId, invitation_sent: invitationSent, existing_account: !invitationSent });
}
