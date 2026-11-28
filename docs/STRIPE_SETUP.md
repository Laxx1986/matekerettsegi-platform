# Stripe setup (MatekÉrettségi)

## App endpoints
- `POST /api/stripe/checkout` — creates a hosted Checkout session for an active price.
- `POST /api/stripe/portal` — creates a customer portal session.
- `POST /api/stripe/webhook` — verifies the webhook signature and syncs the Supabase subscription row.
- `GET /api/admin/billing/plans` — admin list of plans and price versions.
- `POST /api/admin/billing/prices` — admin creates a Stripe Product (if missing) and a new HUF Stripe Price version. Previous price version is deactivated for future sales; existing subscriptions remain historically attached to the old Stripe Price.

## Server-only environment variables
Set in the deployment secrets manager, never in a browser-exposed variable:
- `STRIPE_SECRET_KEY` — start with Stripe test mode `sk_test_...`
- `STRIPE_WEBHOOK_SECRET` — endpoint signing secret `whsec_...`
- `SUPABASE_SERVICE_ROLE_KEY` — Supabase server-only privileged key, used only by admin API handlers
- `NEXT_PUBLIC_APP_URL` — public app base URL for checkout success/cancel and portal return

## Webhook event list
Subscribe the Stripe endpoint to:
- `checkout.session.completed`
- `customer.subscription.updated`
- `customer.subscription.deleted`
- `invoice.payment_failed`
- `invoice.payment_succeeded`

Use test mode first. The checkout redirect is not proof of payment; the webhook is the payment-state source. Stripe Price changes are represented by new Price objects and versions in `billing_prices`, not edits to historical Stripe Price records.

## Before live activation
- Finish tax/VAT settings with a qualified accountant / Stripe Dashboard configuration.
- Test subscription creation, renewal, cancellation, failed invoice, recovered invoice, duplicate webhook delivery, and customer portal actions.
- Add paid-content gating to learner-facing routes and ensure it checks subscription status plus plan's `access_exam_types` server-side.
