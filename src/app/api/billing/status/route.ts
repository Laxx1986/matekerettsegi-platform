import { NextResponse } from "next/server";
import { requireRole } from "@/lib/server/auth";
import { createAdminClient } from "@/lib/supabase/admin";
export async function GET(){const auth=await requireRole(["student"]);if(auth.status!==200)return NextResponse.json({error:"Aktív tanulói bejelentkezés szükséges."},{status:auth.status});const db=createAdminClient();const {data,error}=await db.from("subscriptions").select("status,plan_code,current_period_start,current_period_end,cancel_at_period_end,billing_price_id,stripe_subscription_id").eq("user_id",auth.user!.id).maybeSingle();if(error)return NextResponse.json({error:error.message},{status:500});return NextResponse.json({subscription:data??null});}
