alter type public.billing_interval add value if not exists 'three_month';
alter table public.billing_prices
  add column if not exists access_until timestamptz,
  add column if not exists interval_count integer not null default 1 check (interval_count in (1,3));
comment on column public.billing_prices.access_until is 'Fixed calendar expiry for one-time access prices; required for one_time.';
comment on column public.billing_prices.interval_count is 'Stripe recurring interval count; 1 for monthly, 3 for quarterly.';
