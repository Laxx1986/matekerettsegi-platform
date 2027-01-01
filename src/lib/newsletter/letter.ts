// Személyes hangú levél: fehér háttér, balra zárt szöveg, egy gomb, apró lábléc.
import { LEGAL } from "@/lib/legal-config";
import { escapeHtml, renderBodyHtml, type NewsletterContent } from "@/lib/newsletter/render";

const BUTTON = "#131f3b";

export function renderLetterHtml(content: NewsletterContent, options: { unsubscribeHref: string; reason: string }) {
  return `<!DOCTYPE html>
<html lang="hu">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>${escapeHtml(content.subject)}</title>
</head>
<body style="margin:0;padding:0;background:#ffffff;">
<div style="display:none;max-height:0;overflow:hidden;opacity:0;">${escapeHtml(content.previewText)}</div>
<table role="presentation" width="100%" cellpadding="0" cellspacing="0">
<tr><td style="padding:24px 16px;">
<table role="presentation" width="100%" cellpadding="0" cellspacing="0" style="max-width:560px;margin:0 auto;">
<tr><td style="font-family:Arial,Helvetica,sans-serif;font-size:16px;line-height:1.65;color:#222222;">
${renderBodyHtml(content.bodyMd, { buttonColor: BUTTON, linkColor: BUTTON })}
</td></tr>
<tr><td style="padding-top:18px;font-family:Arial,Helvetica,sans-serif;font-size:12px;line-height:1.6;color:#8a8a8a;">
${escapeHtml(LEGAL.companyName)} · ${escapeHtml(LEGAL.seat)} · ${escapeHtml(LEGAL.email)}<br>
${escapeHtml(options.reason)}<br>
Ha nem szeretnél több levelet kapni: <a href="${options.unsubscribeHref}" style="color:#8a8a8a;">Leiratkozás</a>
</td></tr>
</table>
</td></tr>
</table>
</body>
</html>`;
}
