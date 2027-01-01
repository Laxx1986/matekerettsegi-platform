import type { createAdminClient } from "@/lib/supabase/admin";
import { openWithdrawals, type Payment } from "@/lib/withdrawal";

type Db = ReturnType<typeof createAdminClient>;

export async function userPayments(db: Db, userId: string): Promise<Payment[]> {
  const { data, error } = await db.from("billing_payments").select("id,plan_code,amount_huf,paid_at").eq("user_id", userId);
  if (error) throw new Error(error.message);
  return (data ?? []) as Payment[];
}

export async function userWithdrawals(db: Db, userId: string) {
  return openWithdrawals(await userPayments(db, userId));
}

/** Az első vásárlás-e ebből a csomagból. A most rögzített befizetés még egynek számít. */
export async function isFirstPurchase(db: Db, userId: string, planCode: string | null | undefined) {
  return (await userPayments(db, userId)).filter(payment => payment.plan_code === (planCode ?? null)).length <= 1;
}
