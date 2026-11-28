import { createClient } from "@/lib/supabase/server";
import { createAdminClient } from "@/lib/supabase/admin";
import type { User } from "@supabase/supabase-js";

export async function getVerifiedUser(): Promise<User | null> {
  const supabase = await createClient();
  const { data: { user }, error } = await supabase.auth.getUser();
  if (error || !user) return null;
  return user;
}

export async function requireRole(roles: string[]) {
  const user = await getVerifiedUser();
  if (!user) return { user: null, profile: null, status: 401 as const };
  const admin = createAdminClient();
  const { data: profile, error } = await admin.from("profiles").select("id,email,full_name,role,is_active,teacher_max_classes,teacher_access_expires_at,must_change_password").eq("id", user.id).maybeSingle();
  if (error || !profile) return { user, profile: null, status: 403 as const };
  if (!profile.is_active || !roles.includes(profile.role) || profile.must_change_password) return { user, profile, status: 403 as const };
  if (profile.role === "teacher" && profile.teacher_access_expires_at && new Date(profile.teacher_access_expires_at) <= new Date()) {
    return { user, profile, status: 403 as const };
  }
  return { user, profile, status: 200 as const };
}
