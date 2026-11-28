import { NextResponse } from "next/server";
import { createClient } from "@/lib/supabase/server";
export async function GET(){const db=await createClient();const {data,error}=await db.from("billing_plans").select("id,code,name,description,sort_order,access_exam_types,billing_prices!inner(id,amount_huf,currency,interval,interval_count,access_until,active)").eq("status","active").eq("billing_prices.active",true).order("sort_order");if(error)return NextResponse.json({error:error.message},{status:500});return NextResponse.json({plans:data??[]});}
