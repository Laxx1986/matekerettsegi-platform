// Szóbeli kérdésbank feltöltése a data/oral/*.json fájlokból (idempotens, többször futtatható).
// Szerveren vagy a saját gépen futtasd, ahol a service role kulcs elérhető:
//   set -a; . ./.env.production; set +a; npm run oral:seed
// Szükséges: NEXT_PUBLIC_SUPABASE_URL, SUPABASE_SERVICE_ROLE_KEY. Előtte: npm run oral:check
import { readdirSync, readFileSync } from "node:fs";
import { createHash } from "node:crypto";
import { join, dirname } from "node:path";
import { fileURLToPath } from "node:url";
import { createClient } from "@supabase/supabase-js";

const url = process.env.NEXT_PUBLIC_SUPABASE_URL;
const key = process.env.SUPABASE_SERVICE_ROLE_KEY;
if (!url || !key) {
  console.error("Hiányzik a NEXT_PUBLIC_SUPABASE_URL vagy a SUPABASE_SERVICE_ROLE_KEY.");
  process.exit(1);
}
const db = createClient(url, key, { auth: { persistSession: false } });
const dataDir = join(dirname(fileURLToPath(import.meta.url)), "..", "data", "oral");
const uuidFrom = (t) => {
  const h = createHash("md5").update(t).digest("hex");
  return `${h.slice(0, 8)}-${h.slice(8, 12)}-${h.slice(12, 16)}-${h.slice(16, 20)}-${h.slice(20, 32)}`;
};
const must = (label, { error }) => {
  if (error) { console.error(`${label}: ${error.message}`); process.exit(1); }
};

const topics = readdirSync(dataDir).filter((f) => f.endsWith(".json")).sort()
  .map((f) => JSON.parse(readFileSync(join(dataDir, f), "utf8")))
  .sort((a, b) => a.sort - b.sort);

let nq = 0;
for (const t of topics) {
  must(`témakör ${t.slug}`, await db.from("oral_topics").upsert(
    { slug: t.slug, name: t.name, description: t.description ?? "", sort_order: t.sort },
    { onConflict: "slug" }));
  const { data: row, error } = await db.from("oral_topics").select("id").eq("slug", t.slug).single();
  must(`témakör azonosító ${t.slug}`, { error });
  const qs = t.questions.map((q, i) => ({
    id: uuidFrom(`${t.slug}|${q.q}`), topic_id: row.id, kind: q.kind, prompt: q.q,
    hint: q.hint ?? null, explanation: q.why, sort_order: i + 1,
  }));
  for (let i = 0; i < qs.length; i += 200) {
    must(`kérdések ${t.slug}`, await db.from("oral_questions").upsert(qs.slice(i, i + 200), { onConflict: "id" }));
  }
  const ids = qs.map((q) => q.id);
  for (let i = 0; i < ids.length; i += 100) {
    must(`régi válaszok ${t.slug}`, await db.from("oral_question_options").delete().in("question_id", ids.slice(i, i + 100)));
  }
  const opts = [];
  t.questions.forEach((q, i) => {
    const qid = qs[i].id;
    const base = [{ text: q.correct, ok: true }, ...q.wrong.map((w) => ({ text: w, ok: false }))];
    const start = parseInt(createHash("md5").update(qid).digest("hex").slice(0, 4), 16) % 4;
    base.map((_, idx) => base[(idx + start) % 4]).forEach((o, p) =>
      opts.push({ id: uuidFrom(`${qid}|${p + 1}`), question_id: qid, position: p + 1, text: String(o.text).trim(), is_correct: o.ok }));
  });
  for (let i = 0; i < opts.length; i += 400) {
    must(`válaszok ${t.slug}`, await db.from("oral_question_options").insert(opts.slice(i, i + 400)));
  }
  nq += qs.length;
  console.log(`${t.slug}: ${qs.length}`);
}
console.log(`Kész: ${topics.length} témakör, ${nq} kérdés.`);
