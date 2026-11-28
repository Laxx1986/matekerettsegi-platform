import { NextResponse } from "next/server";
import { lookup } from "node:dns/promises";
import { isIP } from "node:net";
import { PDFParse } from "pdf-parse";
import { recognizePdf } from "@/lib/server/pdf-ocr";
import { requireRole } from "@/lib/server/auth";
import { createAdminClient } from "@/lib/supabase/admin";

export const runtime = "nodejs";
const TEXT_LIMIT = 400_000;
function isPrivateIp(address: string) {
  const version = isIP(address);
  if (version === 4) {
    const p = address.split(".").map(Number);
    return p[0] === 0 || p[0] === 10 || p[0] === 127 || (p[0] === 169 && p[1] === 254) ||
      (p[0] === 172 && p[1] >= 16 && p[1] <= 31) || (p[0] === 192 && p[1] === 168) ||
      (p[0] === 100 && p[1] >= 64 && p[1] <= 127) || (p[0] === 198 && (p[1] === 18 || p[1] === 19)) || p[0] >= 224;
  }
  if (version === 6) {
    const ip = address.toLowerCase();
    if (ip === "::" || ip === "::1" || ip.startsWith("fc") || ip.startsWith("fd") || ip.startsWith("ff")) return true;
    const firstHextet = parseInt(ip.split(":")[0] || "0", 16);
    if (firstHextet >= 0xfe80 && firstHextet <= 0xfebf) return true; // link-local /10
    if (ip.startsWith("::ffff:")) {
      const mapped = ip.slice(7);
      if (mapped.includes(".")) return isPrivateIp(mapped);
      const parts = ip.split(":").filter(Boolean).map(x => parseInt(x,16));
      if (parts.length >= 2) { const high=parts[parts.length-2], low=parts[parts.length-1]; const v4=`${high>>8}.${high&255}.${low>>8}.${low&255}`; return isPrivateIp(v4); }
    }
    return false;
  }
  return true;
}
async function assertPublicUrl(url: URL) {
  const host = url.hostname.toLowerCase().replace(/^\[|\]$/g, "");
  if (host === "localhost" || host.endsWith(".localhost") || host.endsWith(".local") || host.endsWith(".lan") || host.endsWith(".internal")) throw new Error("Privát vagy helyi hálózati webcím nem használható forrásként.");
  if (isIP(host)) { if (isPrivateIp(host)) throw new Error("Privát IP-cím nem használható forrásként."); return; }
  const addresses = await lookup(host, { all: true, verbatim: true });
  if (!addresses.length || addresses.some(item => isPrivateIp(item.address))) throw new Error("A forrás weboldal DNS címe privát hálózatra mutat, ezért blokkoltuk.");
}
function decodeHtml(text: string) {
  const named: Record<string,string> = { amp:"&",lt:"<",gt:">",quot:'"',apos:"'",nbsp:" ",aacute:"á",Aacute:"Á",eacute:"é",Eacute:"É",iacute:"í",Iacute:"Í",oacute:"ó",Oacute:"Ó",ouml:"ö",Ouml:"Ö",uacute:"ú",Uacute:"Ú",uuml:"ü",Uuml:"Ü",odblac:"ő",Odblac:"Ő",udblac:"ű",Udblac:"Ű" };
  return text.replace(/&(#x[0-9a-f]+|#\d+|[a-zA-Z]+);/g, (match, entity: string) => {
    if (entity[0] === "#") { const code = entity[1]?.toLowerCase() === "x" ? parseInt(entity.slice(2),16) : parseInt(entity.slice(1),10); return Number.isFinite(code) ? String.fromCodePoint(code) : match; }
    return named[entity] ?? match;
  });
}
function htmlToText(html: string) {
  return decodeHtml(html.replace(/<(script|style|noscript|svg|nav|header|footer|form)\b[^>]*>[\s\S]*?<\/\1>/gi," ")
    .replace(/<(br|hr)\s*\/?>/gi,"\n").replace(/<\/(p|div|li|section|article|h[1-6]|tr)>/gi,"\n")
    .replace(/<[^>]+>/g," ")).replace(/[\t\r ]+/g," ").replace(/\n\s*\n+/g,"\n\n").trim();
}
async function readBodyWithLimit(response: Response, maxBytes: number) {
  const reader = response.body?.getReader();
  if (!reader) throw new Error("A webes forrás üres választestet adott.");
  const chunks: Uint8Array[] = []; let total = 0;
  try {
    while (true) {
      const { done, value } = await reader.read();
      if (done) break;
      total += value.byteLength;
      if (total > maxBytes) { await reader.cancel(); throw new Error("A weboldal/PDF túl nagy (15 MB limit)."); }
      chunks.push(value);
    }
  } finally { reader.releaseLock(); }
  return Buffer.concat(chunks.map(chunk => Buffer.from(chunk)), total);
}
async function extractPdf(data: Buffer) {
  const parser = new PDFParse({ data });
  try {
    const result = await parser.getText();
    return { text: result.text ?? "", page_count: Array.isArray(result.pages) ? result.pages.length : null, sparse_page_numbers: Array.isArray(result.pages) ? result.pages.filter(page=>page.text.replace(/\s/g, "").length<60).map(page=>page.num) : [] };
  } finally { await parser.destroy(); }
}
export async function GET(request: Request, context: { params: Promise<{ id: string }> }) {
  const auth = await requireRole(["admin"]);
  if (auth.status !== 200) return NextResponse.json({ error: "Admin jogosultság szükséges." }, { status: auth.status });
  const { id } = await context.params;
  const db = createAdminClient();
  const { data, error } = await db.from("import_jobs").select("id,status,processing_notes,extracted_payload").eq("id",id).single();
  if (error || !data) return NextResponse.json({ error: "Importfeladat nem található." }, { status: 404 });
  const payload = (data.extracted_payload ?? {}) as { raw_text?: string; extraction_kind?: string; page_count?: number|null; truncated?: boolean };
  return NextResponse.json({ id:data.id,status:data.status,notes:data.processing_notes,raw_text:payload.raw_text??"",extraction_kind:payload.extraction_kind??null,page_count:payload.page_count??null,truncated:payload.truncated??false });
}

export async function POST(request: Request, context: { params: Promise<{ id: string }> }) {
  const auth = await requireRole(["admin"]);
  if (auth.status !== 200) return NextResponse.json({ error: "Admin jogosultság szükséges." }, { status: auth.status });
  const { id } = await context.params;
  const db = createAdminClient();
  const { data: job, error: jobError } = await db.from("import_jobs").select("id,original_filename,source_type,source_url,source_storage_path,status,created_by").eq("id",id).single();
  if (jobError || !job) return NextResponse.json({ error: "Importfeladat nem található." }, { status: 404 });
  await db.from("import_jobs").update({ status: "processing", processing_notes: null }).eq("id",id);
  try {
    let text = ""; let extractionKind = ""; let pageCount: number|null = null; let sparsePageNumbers:number[]=[]; let pdfBuffer:Buffer|null=null; let ocrUsed = false; let ocrWarning: string | null = null; let ocrPageCount = 0; let ocrTruncated = false;
    if (job.source_type === "pdf") {
      const { data: file, error } = await db.storage.from("exam-source-files").download(job.source_storage_path);
      if (error || !file) throw new Error(error?.message ?? "A PDF nem tölthető le a privát tárból.");
      pdfBuffer = Buffer.from(await file.arrayBuffer());
      const result = await extractPdf(pdfBuffer);
      text = result.text; pageCount = result.page_count; sparsePageNumbers=result.sparse_page_numbers; extractionKind="pdf_text";
    } else if (job.source_type === "webpage") {
      if (!job.source_url) throw new Error("Weboldal forrás URL hiányzik.");
      const url = new URL(job.source_url); await assertPublicUrl(url);
      const response = await fetch(url, { redirect: "manual", signal: AbortSignal.timeout(20_000), headers: { "User-Agent": "MatekErrettsegiSourceReader/1.0", Accept: "text/html,application/xhtml+xml,application/pdf" } });
      if (response.status >= 300 && response.status < 400) throw new Error("A forrás weboldal átirányít. Add meg az átirányítás utáni végső URL-t.");
      if (!response.ok) throw new Error(`Weboldal lekérése sikertelen (HTTP ${response.status}).`);
      const type = response.headers.get("content-type")?.toLowerCase() ?? "";
      const bytes = await readBodyWithLimit(response,15*1024*1024);
      if (type.includes("application/pdf") || url.pathname.toLowerCase().endsWith(".pdf")) { pdfBuffer=bytes; const result=await extractPdf(bytes);text=result.text;pageCount=result.page_count;sparsePageNumbers=result.sparse_page_numbers;extractionKind="pdf_from_url"; }
      else if (type.includes("html") || type.includes("xhtml") || type.startsWith("text/")) { text=htmlToText(bytes.toString("utf8"));extractionKind="webpage_text"; }
      else throw new Error(`Nem támogatott forrástípus: ${type||"ismeretlen"}. HTML vagy PDF szükséges.`);
    } else throw new Error("Ez a forrástípus még nem feldolgozható.");
    if (pdfBuffer) {
      try {
        const ocr = await recognizePdf(pdfBuffer);
        if (ocr.text.replace(/\s/g, "").length > 20) {
          text = [text.trim(),"=== TELJES PDF OCR-ÁTIRAT (oldalanként) ===",ocr.text.trim()].filter(Boolean).join("\n\n"); pageCount = ocr.page_count; extractionKind = "pdf_text_plus_full_ocr_hun_eng"; ocrUsed = true; ocrPageCount = ocr.pages_processed; ocrTruncated = ocr.truncated;
        } else ocrWarning = "Az OCR lefutott, de nem adott használható felismerhető szöveget.";
      } catch (error) { ocrWarning = error instanceof Error ? error.message : "Az OCR nem sikerült."; }
    }
    const truncated = text.length > TEXT_LIMIT; const rawText = text.slice(0,TEXT_LIMIT);
    const isScan = rawText.replace(/\s/g, "").length < 100;
    const notes = ocrUsed
      ? `Teljes PDF OCR-átirat magyar és angol nyelvvel (${ocrPageCount}/${pageCount ?? ocrPageCount} oldalon, ${rawText.length} karakter). A gépi felismerés admin ellenőrzése szükséges${ocrTruncated ? ", az OCR oldalszáma csonkolt" : ""}${truncated ? ", a szöveg 400 000 karakterre csonkolva" : ""}.`
      : isScan
        ? `A kinyert szöveg nagyon rövid. OCR szükséges vagy az OCR nem adott használható eredményt.${ocrWarning ? ` OCR megjegyzés: ${ocrWarning}` : ""}`
        : `Szöveg kinyerve (${rawText.length} karakter${truncated?", levágva 400 000 karakterre":""}). Az automatikus feladatokra bontás és admin ellenőrzés következő lépés.${ocrWarning?` OCR megjegyzés: ${ocrWarning}`:""}`;
    const { error: updateError } = await db.from("import_jobs").update({ status: "needs_review", extracted_payload: { extraction_kind: extractionKind, raw_text: rawText, page_count: pageCount, truncated, ocr_used: ocrUsed, ocr_page_count: ocrPageCount, ocr_truncated: ocrTruncated, ocr_warning: ocrWarning, source_url: job.source_url }, processing_notes: notes }).eq("id",id);
    if (updateError) throw new Error(updateError.message);
    return NextResponse.json({ ok: true, status: "needs_review", extraction_kind: extractionKind, character_count: rawText.length, page_count: pageCount, truncated, needs_ocr: isScan, ocr_used: ocrUsed, ocr_page_count: ocrPageCount, ocr_truncated: ocrTruncated, ocr_warning: ocrWarning, notes });
  } catch (error) {
    const message = error instanceof Error ? error.message : "Forrás feldolgozási hiba.";
    await db.from("import_jobs").update({ status: "failed", processing_notes: message }).eq("id",id);
    return NextResponse.json({ error: message }, { status: 422 });
  }
}
