import { readFile } from "node:fs/promises";
import path from "node:path";
import { NextResponse } from "next/server";
import { createAdminClient } from "@/lib/supabase/admin";
import { readLeadToken } from "@/lib/server/lead-token";

const NAMES = { kozep: "EduUp-felmero-kozepszint.pdf", emelt: "EduUp-feladatsor-emelt-szint.pdf" } as const;

// Űrlapból hívva (nem sima linkként), hogy a levelezők linkellenőrzője ne erősítse meg a címet magától.
export async function POST(request: Request) {
  const form = await request.formData().catch(() => null);
  const lead = readLeadToken(String(form?.get("t") ?? ""), process.env.SUPABASE_SERVICE_ROLE_KEY!);
  if (!lead) return NextResponse.json({ error: "A letöltő link lejárt vagy hibás. Kérd újra az anyagot." }, { status: 400 });

  const now = new Date().toISOString();
  const db = createAdminClient();
  const { error } = await db.from("newsletter_subscribers")
    .update({ status: "subscribed", consented_at: now, updated_at: now })
    .eq("email", lead.email).eq("status", "pending");
  if (error) console.error("Feliratkozás megerősítése:", error.message);
  // Minden letöltés aktivitás: innen számít újra a megőrzési idő.
  const { error: seenError } = await db.from("newsletter_subscribers")
    .update({ updated_at: now }).eq("email", lead.email).eq("status", "subscribed");
  if (seenError) console.error("Aktivitás rögzítése:", seenError.message);
  // A levélsorozat az első letöltéstől számol.
  const { error: startError } = await db.from("newsletter_subscribers")
    .update({ lead_started_at: now })
    .eq("email", lead.email).eq("status", "subscribed").is("lead_started_at", null);
  if (startError) console.error("Levélsorozat indítása:", startError.message);

  const file = await readFile(path.join(process.cwd(), "private", "anyag", `${lead.level}.pdf`));
  return new NextResponse(new Uint8Array(file), {
    headers: { "Content-Type": "application/pdf", "Content-Disposition": `attachment; filename="${NAMES[lead.level]}"`, "Cache-Control": "no-store" }
  });
}
