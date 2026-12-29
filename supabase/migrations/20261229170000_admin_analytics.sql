-- Admin dashboard: befizetések és tagi aktivitás. Csak a szerver (service role) írja és olvassa.
create table if not exists public.billing_payments (
  id uuid primary key default gen_random_uuid(),
  user_id uuid references public.profiles(id) on delete set null,
  plan_code text,
  amount_huf bigint not null check (amount_huf >= 0),
  stripe_ref text not null unique,
  is_first boolean not null default true,
  utm_source text,
  utm_campaign text,
  paid_at timestamptz not null default now()
);
create index if not exists billing_payments_paid_at_idx on public.billing_payments(paid_at);

-- Egy sor = egy felhasználó egy aktív perce.
create table if not exists public.activity_minutes (
  user_id uuid not null references public.profiles(id) on delete cascade,
  minute timestamptz not null,
  device text not null check (device in ('mobile','desktop')),
  primary key (user_id, minute)
);
create index if not exists activity_minutes_minute_idx on public.activity_minutes(minute);

create table if not exists public.activity_views (
  id bigint generated always as identity primary key,
  user_id uuid not null references public.profiles(id) on delete cascade,
  path text not null,
  viewed_at timestamptz not null default now()
);
create index if not exists activity_views_viewed_at_idx on public.activity_views(viewed_at);

alter table public.billing_payments enable row level security;
alter table public.activity_minutes enable row level security;
alter table public.activity_views enable row level security;
revoke all on public.billing_payments, public.activity_minutes, public.activity_views from anon, authenticated;
grant all on public.billing_payments, public.activity_minutes, public.activity_views to service_role;
