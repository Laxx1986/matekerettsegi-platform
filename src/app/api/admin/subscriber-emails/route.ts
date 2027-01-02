import { NextResponse } from "next/server";
import { requireRole } from "@/lib/server/auth";
import { createAdminClient } from "@/lib/supabase/admin";
import { sendMail } from "@/lib/server/mail";
import { siteOrigin } from "@/lib/server/lead-sequence";
import { SUBSCRIBER_KINDS, fillSubscriberText, unknownPlaceholders, type SubscriberKind } from "@/lib/subscriber-mail";

const fail = (error: string, status: number) => NextResponse.json({ error }, { status });
const isKind = (value: unknown): value is SubscriberKind => SUBSCRIBER_KINDS.some(([kind]) => kind === value);

export async function GET() {
  const auth = await requireRole(["admin"]);
  if (auth.status !== 200) return fail("Admin jogosultság szükséges.", auth.status);
  const { data, error } = await createAdminClient().from("subscriber_emails").select("*");
  if (error) return fail(error.message, 500);
  return NextResponse.json({ emails: data });
}

async function readLetter(request: Request) {
  const body = await request.json().catch(() => null) as { kind?: unknown; subject?: unknown; body_md?: unknown; active?: unknown; coupon_huf?: unknown } | null;
  const subject = typeof body?.subject === "string" ? body.subject.trim() : "";
  const text = typeof body?.body_md === "string" ? body.body_md.trim() : "";
  const coupon = body?.coupon_huf === null || body?.coupon_huf === "" || body?.coupon_huf === undefined ? null : Number(body.coupon_huf);
  if (!body || !isKind(body.kind) || !subject || subject.length > 150 || !text || text.length > 5000) return { error: "A tárgy és a szöveg kötelező (legfeljebb 150 és 5000 karakter)." };
  if (coupon !== null && (!Number.isInteger(coupon) || coupon < 175 || coupon > 100_000)) return { error: "A kupon összege 175 és 100 000 Ft között lehet." };
  const unknown = unknownPlaceholders(`${subject} ${text}`);
  if (unknown.length) return { error: `Ismeretlen helyőrző: ${unknown.map(key => `{{${key}}}`).join(", ")}` };
  return { letter: { kind: body.kind, subject, body_md: text, active: body.active !== false, coupon_huf: coupon } };
}

export async function PUT(request: Request) {
  const auth = await requireRole(["admin"]);
  if (auth.status !== 200) return fail("Admin jogosultság szükséges.", auth.status);
  const { letter, error: invalid } = await readLetter(request);
  if (!letter) return fail(invalid!, 400);
  const db = createAdminClient();
  const { error } = await db.from("subscriber_emails").upsert({ ...letter, updated_at: new Date().toISOString() }, { onConflict: "kind" });
  if (error) return fail(error.message, 500);
  await db.from("admin_audit_log").insert({ admin_id: auth.user!.id, action: "subscriber_email_updated", entity_type: "subscriber_email", details: { kind: letter.kind, active: letter.active, coupon_huf: letter.coupon_huf } });
  return NextResponse.json({ ok: true });
}

/** Próbalevél a bejelentkezett admin címére, mintaadatokkal. Valódi kupon nem készül. */
export async function POST(request: Request) {
  const auth = await requireRole(["admin"]);
  if (auth.status !== 200) return fail("Admin jogosultság szükséges.", auth.status);
  const { letter, error: invalid } = await readLetter(request);
  if (!letter) return fail(invalid!, 400);
  const link = `${siteOrigin()}/elofizetes`;
  const values = {
    csomag: "Középszintű érettségi", lejarat: "2027. február 1.", korlatozas_napja: "2027. január 4.", fizetes_link: link, elofizetes_link: link,
    ...(letter.coupon_huf ? { kupon: "EDUUP-PROBA", kupon_osszeg: `${letter.coupon_huf.toLocaleString("hu-HU")} Ft`, kupon_hatarido: "2027. március 3." } : {})
  };
  try {
    await sendMail(auth.user!.email!, `[Próba] ${fillSubscriberText(letter.subject, values)}`, fillSubscriberText(letter.body_md, values));
  } catch (error) {
    console.error("Próbalevél:", error);
    return fail("A próbalevél nem ment el.", 502);
  }
  return NextResponse.json({ ok: true, to: auth.user!.email });
}
