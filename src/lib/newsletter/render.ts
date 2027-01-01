// Hírlevél szövegének HTML-be alakítása. Kliensen (előnézet) és szerveren (küldés) is ugyanez fut.
// Egyszerű jelölés: "## Cím", "- felsorolás", "**félkövér**", "[szöveg](https://link)", üres sor = új bekezdés.
// Minden bemenetet escape-elünk, nyers HTML nem kerülhet a levélbe.

import { LEGAL } from "@/lib/legal-config";

/** A Brevo a kampány küldésekor ezt a címkét cseréli a leiratkozó linkre. */
export const UNSUBSCRIBE_PLACEHOLDER = "{{ unsubscribe }}";

const COLORS = {
  bg: "#f4f6fb",
  card: "#ffffff",
  text: "#1c2540",
  muted: "#5b6683",
  brand: "#4f5fe8",
  line: "#e3e7f2"
};

export function escapeHtml(value: string) {
  return value
    .replace(/&/g, "&amp;")
    .replace(/</g, "&lt;")
    .replace(/>/g, "&gt;")
    .replace(/"/g, "&quot;")
    .replace(/'/g, "&#39;");
}

function inline(text: string, linkColor: string = COLORS.brand) {
  let html = escapeHtml(text);
  html = html.replace(/\*\*(.+?)\*\*/g, "<strong>$1</strong>");
  html = html.replace(/\[([^\]]+)\]\((https?:\/\/[^\s)]+)\)/g, (_m, label: string, url: string) =>
    `<a href="${url}" style="color:${linkColor};font-weight:700;">${label}</a>`
  );
  return html;
}

/** buttonColor megadásakor a külön sorban álló link gombként jelenik meg. */
export function renderBodyHtml(markdown: string, style: { buttonColor?: string; linkColor?: string } = {}) {
  const rich = (line: string) => inline(line, style.linkColor);
  const blocks = markdown.replace(/\r\n/g, "\n").split(/\n{2,}/).map(b => b.trim()).filter(Boolean);
  return blocks.map(block => {
    const lines = block.split("\n");
    const button = style.buttonColor && block.match(/^\[([^\]]+)\]\((https?:\/\/[^\s)]+)\)$/);
    if (button) {
      return `<p style="margin:20px 0;"><a href="${escapeHtml(button[2])}" style="display:inline-block;background:${style.buttonColor};color:#ffffff;font-weight:700;text-decoration:none;padding:13px 22px;border-radius:6px;">${escapeHtml(button[1])}</a></p>`;
    }
    if (lines.length === 1 && /^#{1,3}\s+/.test(lines[0])) {
      const text = lines[0].replace(/^#{1,3}\s+/, "");
      return `<h2 style="margin:24px 0 8px;font-size:20px;line-height:1.3;color:${COLORS.text};">${rich(text)}</h2>`;
    }
    if (lines.every(line => /^[-*]\s+/.test(line))) {
      const items = lines.map(line => `<li style="margin:0 0 6px;">${rich(line.replace(/^[-*]\s+/, ""))}</li>`).join("");
      return `<ul style="margin:0 0 16px;padding-left:22px;">${items}</ul>`;
    }
    return `<p style="margin:0 0 16px;">${lines.map(rich).join("<br>")}</p>`;
  }).join("\n");
}

export type NewsletterContent = {
  subject: string;
  previewText: string;
  bodyMd: string;
};

/** Teljes, levelezőkliens-barát HTML (táblás elrendezés, inline stílusok). */
export function renderNewsletterHtml(content: NewsletterContent, options: { unsubscribeHref?: string; reason?: string } = {}) {
  const unsubscribe = options.unsubscribeHref ?? UNSUBSCRIBE_PLACEHOLDER;
  const preheader = escapeHtml(content.previewText);
  return `<!DOCTYPE html>
<html lang="hu">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>${escapeHtml(content.subject)}</title>
</head>
<body style="margin:0;padding:0;background:${COLORS.bg};">
<div style="display:none;max-height:0;overflow:hidden;opacity:0;">${preheader}</div>
<table role="presentation" width="100%" cellpadding="0" cellspacing="0" style="background:${COLORS.bg};">
<tr><td align="center" style="padding:28px 12px;">
<table role="presentation" width="100%" cellpadding="0" cellspacing="0" style="max-width:600px;background:${COLORS.card};border-radius:14px;border:1px solid ${COLORS.line};">
<tr><td style="padding:26px 30px 8px;font-family:Arial,Helvetica,sans-serif;font-size:22px;font-weight:800;color:${COLORS.brand};letter-spacing:.5px;">${escapeHtml(LEGAL.brand)}</td></tr>
<tr><td style="padding:8px 30px 18px;font-family:Arial,Helvetica,sans-serif;font-size:16px;line-height:1.65;color:${COLORS.text};">
${renderBodyHtml(content.bodyMd)}
</td></tr>
<tr><td style="padding:16px 30px 24px;border-top:1px solid ${COLORS.line};font-family:Arial,Helvetica,sans-serif;font-size:12px;line-height:1.6;color:${COLORS.muted};">
${escapeHtml(options.reason ?? `Azért kapod ezt a levelet, mert feliratkoztál a ${LEGAL.brand} hírlevelére.`)}<br>
<a href="${unsubscribe}" style="color:${COLORS.muted};">Leiratkozás</a><br>
${escapeHtml(LEGAL.companyName)} · ${escapeHtml(LEGAL.seat)}
</td></tr>
</table>
</td></tr>
</table>
</body>
</html>`;
}
