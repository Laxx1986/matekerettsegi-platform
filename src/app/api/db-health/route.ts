import { NextResponse } from "next/server";
import { createClient } from "@/lib/supabase/server";

export const dynamic = "force-dynamic";

/** Lightweight diagnostic endpoint. It never returns secrets or database rows. */
export async function GET() {
  const url = process.env.NEXT_PUBLIC_SUPABASE_URL;
  const key = process.env.NEXT_PUBLIC_SUPABASE_PUBLISHABLE_KEY;

  if (!url || !key) {
    return NextResponse.json(
      { status: "not_configured", message: "Supabase környezeti változók hiányoznak." },
      { status: 503 },
    );
  }

  try {
    const supabase = await createClient();
    const { error } = await supabase.from("topics").select("id", { head: true, count: "exact" }).limit(1);

    if (error) {
      return NextResponse.json(
        { status: "error", message: "A Supabase elérhető, de az adatbázis-lekérdezés hibázott.", code: error.code },
        { status: 503 },
      );
    }

    return NextResponse.json({ status: "connected", message: "Supabase adatbázis-kapcsolat rendben." });
  } catch {
    return NextResponse.json(
      { status: "error", message: "Nem sikerült csatlakozni a Supabase-hez." },
      { status: 503 },
    );
  }
}
