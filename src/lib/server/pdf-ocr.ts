import { createCanvas } from "@napi-rs/canvas";
import { PDFParse } from "pdf-parse";
import { createWorker } from "tesseract.js";
import { tmpdir } from "node:os";
import { join } from "node:path";

const OCR_MAX_PAGES = 200;
const OCR_SCALE = 1.5;
const OCR_MAX_PIXELS = 12_000_000;
export type OcrResult = { text: string; page_count: number; pages_processed: number; truncated: boolean };

/** Full-document Hungarian+English OCR. Page cap is a safety bound; truncation is explicitly returned for larger PDFs. */
export async function recognizePdf(buffer: Buffer, sparsePageNumbers?: number[]): Promise<OcrResult> {
  const parser = new PDFParse({ data: buffer });
  let worker: Awaited<ReturnType<typeof createWorker>> | null = null;
  try {
    const extracted = await parser.getText();
    const pageCount = Array.isArray(extracted.pages) ? extracted.pages.length : 0;
    if (!Number.isFinite(pageCount) || pageCount < 1) throw new Error("A PDF oldalszáma nem olvasható.");
    const allPageNumbers = sparsePageNumbers?.length ? sparsePageNumbers : Array.from({ length: pageCount }, (_, index) => index + 1);
    const truncated = allPageNumbers.length > OCR_MAX_PAGES;
    const pageNumbers = allPageNumbers.slice(0, OCR_MAX_PAGES);

    worker = await createWorker("hun+eng", 1, {
      logger: () => undefined,
      // Tesseract.js downloads the trained data on first use; use the platform temp directory in serverless runtimes.
      cachePath: join(tmpdir(), "matekerettsegi-tesseract-cache"),
    });
    const document = await import("pdfjs-dist/legacy/build/pdf.mjs");
    const pdf = await document.getDocument({ data: new Uint8Array(buffer), useSystemFonts: true }).promise;
    const chunks: string[] = [];
    try {
      for (const pageNumber of pageNumbers) {
        const page = await pdf.getPage(pageNumber);
        let viewport = page.getViewport({ scale: OCR_SCALE });
        const pixels = viewport.width * viewport.height;
        if (pixels > OCR_MAX_PIXELS) {
          const scale = OCR_SCALE * Math.sqrt(OCR_MAX_PIXELS / pixels);
          viewport = page.getViewport({ scale });
        }
        const canvas = createCanvas(Math.ceil(viewport.width), Math.ceil(viewport.height));
        const context = canvas.getContext("2d");
        // A pdfjs-dist 4.x típusai nem ismerik a "canvas" paramétert (az 5.x igen), futásidőben ártalmatlan.
        const renderParams = { canvas: canvas as unknown as HTMLCanvasElement, canvasContext: context as unknown as CanvasRenderingContext2D, viewport } as Parameters<typeof page.render>[0];
        await page.render(renderParams).promise;
        const result = await worker.recognize(canvas.toBuffer("image/png"));
        const pageText = (result.data.text ?? "").trim();
        chunks.push(`--- OCR oldal ${pageNumber} ---\n${pageText}`);
        page.cleanup();
      }
    } finally { await pdf.destroy(); }
    return { text: chunks.join("\n\n").trim(), page_count: pageCount, pages_processed: pageNumbers.length, truncated };
  } finally {
    if (worker) await worker.terminate();
    await parser.destroy();
  }
}
