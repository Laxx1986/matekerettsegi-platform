import { createClient } from "@supabase/supabase-js";

/** Server-only privileged Supabase client. Never import this from a client component. */
export function createAdminClient() {
  const url = process.env.NEXT_PUBLIC_SUPABASE_URL;
  const secret = process.env.SUPABASE_SERVICE_ROLE_KEY;
  if (!url || !secret) throw new Error("Missing Supabase URL or server service-role key.");
  return createClient(url, secret, { auth: { autoRefreshToken: false, persistSession: false } });
}
