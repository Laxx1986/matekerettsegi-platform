import { NextResponse } from "next/server";
import { getVerifiedUser } from "@/lib/server/auth";
import { createAdminClient } from "@/lib/supabase/admin";
export async function POST(){const user=await getVerifiedUser();if(!user)return NextResponse.json({error:"Bejelentkezés szükséges."},{status:401});const db=createAdminClient();const {error}=await db.from("profiles").update({must_change_password:false,updated_at:new Date().toISOString()}).eq("id",user.id);if(error)return NextResponse.json({error:error.message},{status:500});return NextResponse.json({ok:true});}
