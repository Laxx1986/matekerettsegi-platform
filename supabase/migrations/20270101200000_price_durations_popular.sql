-- Időtartamos egyszeri árak, saját árnév és „legnépszerűbb” jelölés.
alter table public.billing_prices
  add column if not exists name text check (char_length(name) <= 60),
  add column if not exists duration_months integer check (duration_months in (1, 3, 12)),
  add column if not exists is_popular boolean not null default false;

-- Csomagonként legfeljebb egy aktív ár lehet kiemelve.
create unique index if not exists billing_prices_one_popular on public.billing_prices (plan_id) where is_popular and active;

-- Az egyszeri fizetéshez nem kell előre létrehozott Stripe-ár, az összeget a fizetés indításakor adjuk át.
alter table public.price_promotions alter column stripe_price_id drop not null;
