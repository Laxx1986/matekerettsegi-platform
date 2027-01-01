-- Szerkeszthető szülői oldal, határidős akciók és árelőzmény.
alter table public.billing_prices add column if not exists deactivated_at timestamptz;

update public.billing_prices p
set deactivated_at = coalesce(
  (select min(l.created_at) from public.admin_audit_log l where l.entity_id::text = p.id::text and l.action = 'billing_price_deactivated'),
  (select min(n.created_at) from public.billing_prices n where n.plan_id = p.plan_id and n.created_at > p.created_at),
  now())
where not p.active and p.deactivated_at is null;

create table public.price_promotions (
  id uuid primary key default gen_random_uuid(),
  price_id uuid not null references public.billing_prices(id) on delete cascade,
  amount_huf integer not null check (amount_huf >= 175),
  stripe_price_id text not null,
  starts_at timestamptz not null default now(),
  ends_at timestamptz not null,
  ended_at timestamptz,
  created_by uuid,
  created_at timestamptz not null default now()
);
create unique index price_promotions_open on public.price_promotions (price_id) where ended_at is null;
alter table public.price_promotions enable row level security;
revoke all on public.price_promotions from anon, authenticated;

create table public.landing_content (
  page text primary key,
  content jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now(),
  updated_by uuid
);
alter table public.landing_content enable row level security;
revoke all on public.landing_content from anon, authenticated;

-- Ha egy ár lekerül, rögzül az időpontja, és a hozzá tartozó akció is lezárul.
create or replace function public.billing_price_deactivated() returns trigger
language plpgsql set search_path = '' as $$
begin
  if old.active and not new.active then
    new.deactivated_at := now();
    update public.price_promotions set ended_at = now() where price_id = old.id and ended_at is null;
  end if;
  return new;
end $$;
create trigger billing_price_deactivated before update on public.billing_prices
for each row execute function public.billing_price_deactivated();
