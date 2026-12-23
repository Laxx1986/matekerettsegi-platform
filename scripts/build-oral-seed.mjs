// Szóbeli kérdésbank: ellenőrzés és seed SQL generálása.
//   node scripts/build-oral-seed.mjs --check   (csak ellenőriz)
//   node scripts/build-oral-seed.mjs           (ellenőriz és megírja a seed migrációt)
import { readdirSync, readFileSync, writeFileSync } from "node:fs";
import { createHash } from "node:crypto";
import { join, dirname } from "node:path";
import { fileURLToPath } from "node:url";

const root = join(dirname(fileURLToPath(import.meta.url)), "..");
const dataDir = join(root, "data", "oral");
const outFile = join(root, "supabase", "migrations", "20261222110000_oral_quiz_seed.sql");
const KINDS = ["fogalom", "keplet", "tetel", "bizonyitas"];
const check = process.argv.includes("--check");

const errors = [];
const err = (where, msg) => errors.push(`${where}: ${msg}`);
const uuidFrom = (text) => {
  const h = createHash("md5").update(text).digest("hex");
  return `${h.slice(0, 8)}-${h.slice(8, 12)}-${h.slice(12, 16)}-${h.slice(16, 20)}-${h.slice(20, 32)}`;
};
const sql = (s) => `'${String(s).replace(/'/g, "''")}'`;

const files = readdirSync(dataDir).filter((f) => f.endsWith(".json")).sort();
const topics = files.map((f) => ({ file: f, ...JSON.parse(readFileSync(join(dataDir, f), "utf8")) }));
topics.sort((a, b) => a.sort - b.sort);

const slugs = new Set();
const allPrompts = new Map();
let total = 0;
const perKind = Object.fromEntries(KINDS.map((k) => [k, 0]));

for (const t of topics) {
  const where = t.file;
  if (!t.slug || !t.name || typeof t.sort !== "number") err(where, "hiányzik a slug, name vagy sort");
  if (slugs.has(t.slug)) err(where, `ismétlődő slug: ${t.slug}`);
  slugs.add(t.slug);
  const seen = new Set();
  (t.questions ?? []).forEach((q, i) => {
    const w = `${where} #${i + 1}`;
    const txt = [q.q, q.correct, ...(q.wrong ?? []), q.why, q.hint ?? ""].join("\n");
    if (!KINDS.includes(q.kind)) err(w, `érvénytelen kind: ${q.kind}`);
    if (!q.q || !q.q.trim()) err(w, "üres kérdés");
    if (!q.correct || !String(q.correct).trim()) err(w, "üres helyes válasz");
    if (!Array.isArray(q.wrong) || q.wrong.length !== 3) err(w, "pontosan 3 rossz válasz kell");
    if (!q.why || !q.why.trim()) err(w, "hiányzik a magyarázat");
    const opts = [q.correct, ...(q.wrong ?? [])].map((o) => String(o).trim());
    if (new Set(opts).size !== 4) err(w, "a 4 válasz nem mind különböző");
    if (opts.some((o) => !o)) err(w, "üres válaszlehetőség");
    if (/\u2014/.test(txt)) err(w, "hosszú kötőjel (—) van a szövegben");
    if (seen.has(q.q)) err(w, "ismétlődő kérdés a témakörben");
    seen.add(q.q);
    const key = q.q.trim().toLowerCase();
    if (allPrompts.has(key)) err(w, `a kérdés más témakörben is szerepel (${allPrompts.get(key)})`);
    allPrompts.set(key, w);
    total++;
    if (perKind[q.kind] !== undefined) perKind[q.kind]++;
  });
}

for (const t of topics) {
  const byKind = Object.fromEntries(KINDS.map((k) => [k, 0]));
  (t.questions ?? []).forEach((q) => { if (byKind[q.kind] !== undefined) byKind[q.kind]++; });
  console.log(`${t.slug.padEnd(24)} ${String((t.questions ?? []).length).padStart(4)}  ` + KINDS.map((k) => `${k}:${byKind[k]}`).join(" "));
}
console.log(`ÖSSZESEN: ${total} kérdés  (` + KINDS.map((k) => `${k}:${perKind[k]}`).join(", ") + ")");

if (errors.length) {
  console.error(`\n${errors.length} hiba:`);
  for (const e of errors.slice(0, 60)) console.error(" - " + e);
  process.exit(1);
}
if (check) process.exit(0);

// Determinisztikus "keverés": a helyes válasz helye a kérdés azonosítójából adódik.
const lines = [];
lines.push("-- Szóbeli kérdésbank (automatikusan generálva: node scripts/build-oral-seed.mjs). Ne szerkeszd kézzel, a data/oral/*.json a forrás.");
lines.push("begin;");
for (const t of topics) {
  lines.push(`insert into public.oral_topics (slug, name, description, sort_order) values (${sql(t.slug)}, ${sql(t.name)}, ${sql(t.description ?? "")}, ${t.sort})`);
  lines.push(`on conflict (slug) do update set name = excluded.name, description = excluded.description, sort_order = excluded.sort_order;`);
  const qIds = [];
  t.questions.forEach((q, i) => {
    const qid = uuidFrom(`${t.slug}|${q.q}`);
    qIds.push(qid);
    lines.push(`insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select ${sql(qid)}, id, ${sql(q.kind)}, ${sql(q.q)}, ${q.hint ? sql(q.hint) : "null"}, ${sql(q.why)}, ${i + 1} from public.oral_topics where slug = ${sql(t.slug)}`);
    lines.push(`on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;`);
  });
  if (qIds.length) {
    lines.push(`delete from public.oral_question_options where question_id in (${qIds.map(sql).join(",")});`);
    const rows = [];
    t.questions.forEach((q, i) => {
      const qid = qIds[i];
      const opts = [{ text: q.correct, ok: true }, ...q.wrong.map((w) => ({ text: w, ok: false }))];
      const start = parseInt(createHash("md5").update(qid).digest("hex").slice(0, 4), 16) % 4;
      const order = opts.map((_, idx) => opts[(idx + start) % 4]);
      // a helyes válasz helyének változatossága: a start szerint forgatott sorrend
      order.forEach((o, p) => rows.push(`(${sql(uuidFrom(`${qid}|${p + 1}`))}, ${sql(qid)}, ${p + 1}, ${sql(String(o.text).trim())}, ${o.ok})`));
    });
    for (let i = 0; i < rows.length; i += 400) {
      lines.push(`insert into public.oral_question_options (id, question_id, position, text, is_correct) values\n${rows.slice(i, i + 400).join(",\n")};`);
    }
  }
}
lines.push("commit;");
writeFileSync(outFile, lines.join("\n") + "\n", "utf8");
console.log(`Megírva: ${outFile}`);
