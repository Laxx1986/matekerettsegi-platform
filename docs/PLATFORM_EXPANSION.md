# MatekÉrettségi + középiskolai felvételi, tanári fiókok, Stripe

## Scope
The app supports two content domains:
- `erettsegi`: közép- and emelt-level math graduation exams
- `kozepiskolai_felveteli`: grade-8 central secondary-school entrance math papers

Papers carry an exam type, subject, year, session, optional level, source PDF and/or webpage URL. The source catalog accepts PDF upload or an HTTP(S) webpage URL into the private import queue. The OCR/extraction/review pipeline is intentionally a later processing service; import jobs currently persist their source and status so that a processor can pick them up.

## Admin and teachers
- `admin`: global user/task/paper/class/subscription visibility, free teacher invitations, teacher access controls, content authoring, and plan pricing.
- `teacher`: no paid plan required. Teacher invitations are sent from admin. Default active classroom limit is one, adjustable by admin; optional access expiry and active/disabled state are supported.
- Teachers can manage their own classroom roster (including remove/re-add), invite new or existing student accounts, reset the password of a student belonging to their own classroom to `11111111`, and assign selected published tasks or task sets from the task bank. They can close or delete their own assignments and see roster-level attempt counts/last activity. No contest, competition stage, or leaderboard model exists in this extension.
- A reset student is flagged to change the temporary password on first login. `/jelszo-csere` performs that change.

## Server routes
- `POST /api/admin/teachers`: admin-only teacher invitation and role provisioning
- `GET /api/admin/overview`: admin-only global counters
- `GET/PATCH /api/admin/users`: global user activity; edit teacher limits/expiry and activate/deactivate
- `GET /api/admin/classrooms`: admin global classroom and roster view
- `GET/POST /api/admin/imports`: admin import queue listing, PDF upload or webpage URL import-job registration
- `POST /api/admin/imports/:id/process`: extract selectable text from uploaded PDF or HTTP(S) page/PDF, persist raw text into the review queue; local/private-network URLs are blocked
- `POST /api/admin/imports/:id/parse`: OpenAI Structured Outputs parses source/solution text into draft tasks and private answer keys, linked to a rights-aware paper record
- `GET /api/admin/billing/plans`: plan catalog with prices
- `POST /api/admin/billing/prices`: admin creates a new Stripe Product/Price version and activates it in the app
- `GET /api/billing/plans`: public catalog of active rights-scoped plans and prices
- `GET /api/billing/status`: signed-in student access status
- `/elofizetes`: student-facing Stripe Checkout purchase page with subscription status/portal link
- `POST /api/stripe/checkout`: signed-in student Checkout Session
- `POST /api/stripe/webhook`: signature-verified, idempotent webhook synchronization
- `POST /api/stripe/portal`: signed-in customer portal link
- `POST /api/teacher/students`: teacher invite or own-class password reset

## Stripe activation checklist
1. Create a Stripe account and use test mode first.
2. Set `STRIPE_SECRET_KEY` in server environment (never `NEXT_PUBLIC_`).
3. Set `STRIPE_WEBHOOK_SECRET` for endpoint `/api/stripe/webhook`.
4. Set `SUPABASE_SERVICE_ROLE_KEY` as a server-only secret. It is used by protected admin API routes and must not be shipped to the browser.
5. Set `OPENAI_API_KEY` and optionally `OPENAI_MODEL` (default `gpt-6.1-sol`) to enable AI source-to-task draft parsing. This is a server-only secret.
6. Configure Stripe Customer Portal in the Stripe Dashboard if customer self-service cancellation/payment-method changes are desired.
7. In the admin panel, create an amount for a plan. Each price change creates a new Stripe Price version; the previous one is disabled in the app's price catalog.
8. Verify Checkout and webhook events in Stripe test mode before accepting live payments.

Webhook events used: `checkout.session.completed`, `customer.subscription.updated`, `customer.subscription.deleted`, `invoice.payment_failed`, and `invoice.payment_succeeded`.

## Current implementation boundary
- Database changes are applied to the remote Supabase project and are present in `supabase/migrations`.
- The admin dashboard and teacher classroom screens are starter implementations with authenticated API/database operations. The student assignment list and DB-backed task player are included; numeric, normalized exact-text, and multiple-choice grading runs server-side. Wrong/manual submissions return a sample solution only after submission. RLS and answer RPCs enforce exam-type entitlements from active subscriptions, while a currently assigned task may also be accessed by a member of that teacher class. Teacher assignment detailed result/grade screens still need implementation.
- Uploaded, text-based PDFs are parsed with the pinned `pdf-parse` package; public webpage HTML and PDF URLs are fetched and text extracted. Extracted raw text (clipped at 400,000 chars) is persisted to `import_jobs.extracted_payload` with `needs_review` status. Local/private-network source URLs are blocked.
- An OpenAI Responses API Structured Outputs route can create separate draft task records, multiple-choice options, private answer keys, and Hungarian sample solutions from source text and an attached solution-guide import. It uses `store:false`, processes up to 80,000 characters from each source/solution text in one pass, returns up to 50 task drafts, only creates drafts, records parse completion to prevent accidental duplicate imports, and is guarded by `OPENAI_API_KEY`. OpenAI API usage is billed separately from a ChatGPT subscription.
- If PDF selectable text is very sparse, a Hungarian+English Tesseract.js OCR fallback is used on PDF pages with sparse selectable text (under 60 non-whitespace characters), up to 25 pages per run. OCR worker/language data may need outbound access to its language-data CDN in the deployment environment. Page-level sparse-text detection is heuristic; OCR output must be reviewed. The admin must review generated tasks; source paper/task publishing is DB-guarded until rights status is licensed, permission-granted, or public-domain. Very short OCR output is flagged for manual review.
- Stripe backend routes and admin price editing are prepared, but payments remain disabled until the server secrets and webhook endpoint are configured. Do not present any Checkout success URL as proof of payment; webhook is the entitlement source.
- Subscription access is enforced at the database level for published task/paper queries and server-side answer submissions. Some other learner screens still use demo content and need to be connected to this entitlement model; teacher detailed result/grading screens remain subsequent UI integration tasks.


## Import review UI / draft task segmentation
- `/admin/importok` lists import jobs and presents extracted text for admin review.
- `POST /api/admin/imports/:id/draft-tasks` creates a draft paper and review-status tasks using a conservative consecutive-number heuristic.
- It does not guess answer keys, scoring, solution steps, or image content; tasks use manual grading and 0 max points until an admin corrects them.
- Imported source is preserved as a reference; tasks can be edited in `/admin/tartalom`.

### PDF OCR (szkennelt oldalak)
- A PDF szövegrétegének kinyerése után a 60-nál kevesebb nem-whitespace karaktert tartalmazó oldalakra OCR fallback indul (vagy a teljes PDF-re, ha a szövegréteg szinte üres).
- OCR: `pdfjs-dist` oldalak renderelése `@napi-rs/canvas` segítségével, Tesseract.js `hun+eng` nyelvi modellel.
- Biztonsági limit: maximum 25 oldal / OCR futás, renderelt oldalon legfeljebb 12 MP, képkimeneti skála alapértéke 1.5.
- A payload `extraction_kind=pdf_ocr_hun_eng` és `ocr_used=true` értékkel jelzi a felismerést; az import admin review státuszban marad, automatikus publikálás nincs.
- A Tesseract nyelvi adatokat a futó környezet első alkalommal tölti le és cache-eli; a deploy környezetnek ehhez kimenő internetkapcsolatot kell biztosítania.
