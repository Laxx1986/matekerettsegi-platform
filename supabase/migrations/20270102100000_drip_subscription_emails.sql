-- Adagolt megnyitás, megújuló előfizetés türelmi ideje, szerkeszthető előfizetői levelek.

-- 1. Árankénti ütem. NULL: minden azonnal nyitva.
alter table public.billing_prices add column if not exists unlock_plan jsonb
  check (unlock_plan is null or jsonb_typeof(unlock_plan) = 'object');
comment on column public.billing_prices.unlock_plan is
  'day1_sets, day1_percent, day8_sets, day8_percent, weekly_sets, lock_tasks. NULL = minden nyitva.';
update public.billing_prices
   set unlock_plan = '{"day1_sets":2,"day1_percent":10,"day8_sets":2,"day8_percent":20,"weekly_sets":3,"lock_tasks":true}'::jsonb
 where active and unlock_plan is null;

-- 2. Sikertelen levonás kezdete és a kért csomagváltás.
alter table public.subscriptions
  add column if not exists past_due_since timestamptz,
  add column if not exists pending_price_id uuid references public.billing_prices(id) on delete set null;

create or replace function private.mark_past_due() returns trigger
language plpgsql set search_path to '' as $$
begin
  if new.status = 'past_due' then
    new.past_due_since := coalesce(case when tg_op = 'UPDATE' and old.status = 'past_due' then old.past_due_since end, now());
  else
    new.past_due_since := null;
  end if;
  return new;
end $$;
drop trigger if exists subscriptions_past_due on public.subscriptions;
create trigger subscriptions_past_due before insert or update on public.subscriptions
  for each row execute function private.mark_past_due();
update public.subscriptions set past_due_since = now() where status = 'past_due' and past_due_since is null;

-- 3. Kifizetett időszakok. Ebből számoljuk, hányadik napnál tart a felhasználó; lejárat után is megmarad.
create table if not exists public.access_periods (
  user_id uuid not null references public.profiles(id) on delete cascade,
  plan_code text not null,
  starts_at timestamptz not null,
  ends_at timestamptz not null,
  billing_price_id uuid references public.billing_prices(id) on delete set null,
  unlock_plan jsonb,
  primary key (user_id, plan_code, starts_at)
);
alter table public.access_periods enable row level security;
revoke all on public.access_periods from anon, authenticated;

create or replace function private.record_access_period() returns trigger
language plpgsql security definer set search_path to '' as $$
declare
  v_plan jsonb;
begin
  if new.status in ('active','trialing') and new.plan_code is not null
     and new.current_period_start is not null and new.current_period_end is not null then
    -- Aki ugyanazt az árat vitte tovább, a vásárláskori ütemet tartja meg.
    select a.unlock_plan into v_plan from public.access_periods a
      where a.user_id = new.user_id and a.plan_code = new.plan_code and a.billing_price_id is not distinct from new.billing_price_id
      order by a.starts_at desc limit 1;
    if not found then
      select p.unlock_plan into v_plan from public.billing_prices p where p.id = new.billing_price_id;
    end if;
    insert into public.access_periods(user_id, plan_code, starts_at, ends_at, billing_price_id, unlock_plan)
    values (new.user_id, new.plan_code, new.current_period_start, new.current_period_end, new.billing_price_id, v_plan)
    on conflict (user_id, plan_code, starts_at) do update
      set ends_at = excluded.ends_at, billing_price_id = excluded.billing_price_id,
          unlock_plan = case when public.access_periods.billing_price_id is not distinct from excluded.billing_price_id
                             then public.access_periods.unlock_plan else excluded.unlock_plan end;
  elsif new.status = 'canceled' and new.plan_code is not null then
    update public.access_periods set ends_at = greatest(starts_at, least(ends_at, now()))
      where user_id = new.user_id and plan_code = new.plan_code and ends_at > now();
  end if;
  return new;
end $$;
drop trigger if exists subscriptions_access_period on public.subscriptions;
create trigger subscriptions_access_period after insert or update on public.subscriptions
  for each row execute function private.record_access_period();

insert into public.access_periods(user_id, plan_code, starts_at, ends_at, billing_price_id, unlock_plan)
select s.user_id, s.plan_code, s.current_period_start, s.current_period_end, s.billing_price_id, p.unlock_plan
  from public.subscriptions s left join public.billing_prices p on p.id = s.billing_price_id
 where s.status in ('active','trialing') and s.plan_code is not null
   and s.current_period_start is not null and s.current_period_end is not null
on conflict do nothing;

-- 4. Sikertelen levonás után 3 napig marad a hozzáférés.
create or replace function private.has_exam_access(p_exam_type public.exam_type, p_level text)
returns boolean language sql stable security definer set search_path to '' as $$
  select exists (
    select 1 from public.profiles u
    where u.id = (select auth.uid()) and u.role = 'user'::public.app_role and u.is_active
      and (
        exists (
          select 1 from public.manual_access_grants g
          where g.user_id = u.id and g.revoked_at is null and (g.access_until is null or g.access_until > now())
            and ((p_exam_type = 'erettsegi' and p_level = any(array['kozep','emelt']) and g.access_level = p_level)
              or (p_exam_type = 'kozepiskolai_felveteli' and g.access_level = 'felveteli'))
        )
        or exists (
          select 1 from public.subscriptions s join public.billing_plans bp on bp.code = s.plan_code
          where s.user_id = u.id and bp.status = 'active'
            and bp.access_exam_types @> array[p_exam_type]::public.exam_type[]
            and ((p_exam_type = 'erettsegi' and p_level = any(bp.access_levels))
              or (p_exam_type = 'kozepiskolai_felveteli' and 'felveteli' = any(bp.access_levels)))
            and ((s.status in ('active','trialing') and s.current_period_end > now())
              or (s.status = 'past_due' and s.past_due_since > now() - interval '3 days'))
        )
      )
  );
$$;

-- 5. Az elállási határidő utolsó napja (azonos a src/lib/withdrawal.ts szabályával).
create or replace function private.easter_sunday(y int) returns date
language plpgsql immutable set search_path to '' as $$
declare
  a int := y % 19; b int := y / 100; c int := y % 100;
  h int; l int; m int;
begin
  h := (19*a + b - b/4 - (b - (b+8)/25 + 1)/3 + 15) % 30;
  l := (32 + 2*(b%4) + 2*(c/4) - h - (c%4)) % 7;
  m := (a + 11*h + 22*l) / 451;
  return make_date(y, (h + l - 7*m + 114) / 31, ((h + l - 7*m + 114) % 31) + 1);
end $$;

create or replace function private.withdrawal_deadline(p_start date) returns date
language plpgsql immutable set search_path to '' as $$
declare d date := p_start + 14;
begin
  while extract(isodow from d) > 5
     or to_char(d, 'MM-DD') = any(array['01-01','03-15','05-01','08-20','10-23','11-01','12-25','12-26'])
     or (d - private.easter_sunday(extract(year from d)::int)) in (-2, 1, 50)
  loop
    d := d + 1;
  end loop;
  return d;
end $$;

-- 6. Hol tart a felhasználó egy szinten.
create or replace function private.unlock_state(p_level text)
returns table(full_open boolean, sets int, percent int, lock_tasks boolean, days int, full_day int, plan jsonb, renews boolean, access_end date)
language plpgsql stable security definer set search_path to '' as $$
declare
  v_user uuid := auth.uid();
  v_type public.exam_type := case when p_level = 'felveteli' then 'kozepiskolai_felveteli' else 'erettsegi' end;
  v_today date := (now() at time zone 'Europe/Budapest')::date;
  v_sub record;
  v_first date;
  d1 int; d8 int; w int;
begin
  full_open := true; sets := null; percent := 100; lock_tasks := true; days := null; full_day := null; plan := null; renews := false; access_end := null;
  if v_user is null or not private.has_exam_access(v_type, p_level) then
    full_open := false; sets := 0; percent := 0;
    return next; return;
  end if;
  if exists (select 1 from public.manual_access_grants g where g.user_id = v_user and g.revoked_at is null
             and (g.access_until is null or g.access_until > now()) and g.access_level = p_level) then
    return next; return;
  end if;
  select s.plan_code, s.stripe_subscription_id, s.cancel_at_period_end, s.current_period_end into v_sub
    from public.subscriptions s where s.user_id = v_user;
  select a.unlock_plan into plan from public.access_periods a
    where a.user_id = v_user and a.plan_code = v_sub.plan_code order by a.starts_at desc limit 1;
  renews := v_sub.stripe_subscription_id is not null and not v_sub.cancel_at_period_end;
  access_end := (v_sub.current_period_end at time zone 'Europe/Budapest')::date;
  if plan is null then return next; return; end if;

  select min((a.starts_at at time zone 'Europe/Budapest')::date) into v_first
    from public.access_periods a where a.user_id = v_user and a.plan_code = v_sub.plan_code;
  -- Csak a kifizetett napok számítanak: kihagyás után onnan folytatódik, ahol abbamaradt.
  select greatest(1, count(distinct g.day))::int into days
    from public.access_periods a
    cross join lateral generate_series(
      (a.starts_at at time zone 'Europe/Budapest')::date,
      least((a.ends_at at time zone 'Europe/Budapest')::date, v_today), interval '1 day') g(day)
    where a.user_id = v_user and a.plan_code = v_sub.plan_code;

  d1 := coalesce((plan->>'day1_sets')::int, 2);
  d8 := coalesce((plan->>'day8_sets')::int, 2);
  w  := coalesce((plan->>'weekly_sets')::int, 3);
  -- A heti nyitás a 15. naptól, de legkorábban az elállási határidő utáni napon indul.
  full_day := greatest(15, private.withdrawal_deadline(v_first) - v_first + 2);
  lock_tasks := coalesce((plan->>'lock_tasks')::boolean, true);
  full_open := false;
  if days < 8 then
    sets := d1; percent := coalesce((plan->>'day1_percent')::int, 10);
  elsif days < full_day then
    sets := d1 + d8; percent := coalesce((plan->>'day8_percent')::int, 20);
  else
    sets := d1 + d8 + w * ((days - full_day) / 7 + 1); percent := 100;
  end if;
  return next;
end $$;

-- A szint fizetős sorai a megnyitás sorrendjében.
create or replace function private.ranked_papers()
returns table(id uuid, level text, rank int)
language sql stable security definer set search_path to '' as $$
  select ep.id,
         case when ep.exam_type = 'kozepiskolai_felveteli' then 'felveteli' else ep.level::text end,
         row_number() over (
           partition by ep.exam_type, ep.level
           order by ep.created_at, coalesce(substring(ep.title from '([0-9]{1,6})\s*$')::int, 0), ep.id)::int
    from public.exam_papers ep
   where ep.status = 'published' and not ep.is_free_sample;
$$;

create or replace function private.open_paper_ids() returns setof uuid
language sql stable security definer set search_path to '' as $$
  with state as (
    select l.level, s.full_open, s.sets
      from (values ('felveteli'),('kozep'),('emelt')) l(level)
      cross join lateral private.unlock_state(l.level) s
  )
  select r.id from private.ranked_papers() r join state s on s.level = r.level
   where s.full_open or r.rank <= s.sets
  union
  select ep.id from public.exam_papers ep
   where ep.status = 'published' and ep.is_free_sample
     and (private.has_free_sample_access()
       or private.has_exam_access(ep.exam_type, coalesce(ep.level::text, '')));
$$;

-- Nyitott feladatok: a nyitott sorok feladatai, és ha az ár nem zárja a többit, azok egy hányada.
create or replace function private.open_task_ids() returns setof uuid
language sql stable security definer set search_path to '' as $$
  with state as (
    select l.level, s.full_open, s.percent, s.lock_tasks
      from (values ('felveteli'),('kozep'),('emelt')) l(level)
      cross join lateral private.unlock_state(l.level) s
  ), open as (
    select o.id from private.open_paper_ids() o(id)
  )
  select t.id from public.tasks t
   where t.status = 'published' and t.paper_id in (select id from open)
  union
  select t.id from public.tasks t
    join private.ranked_papers() r on r.id = t.paper_id
    join state s on s.level = r.level
   where t.status = 'published' and not s.full_open and not s.lock_tasks
     and mod(abs(hashtext(t.paper_id::text || split_part(t.task_number, '/', 1))::bigint), 100) < s.percent;
$$;

create or replace function private.can_access_exam_paper(p_paper_id uuid)
returns boolean language sql stable security definer set search_path to '' as $$
  select (private.is_admin() and exists (select 1 from public.exam_papers where id = p_paper_id))
    or p_paper_id in (select private.open_paper_ids());
$$;

create or replace function private.can_access_task(p_task_id uuid)
returns boolean language sql stable security definer set search_path to '' as $$
  select (private.is_admin() and exists (select 1 from public.tasks where id = p_task_id))
    or p_task_id in (select private.open_task_ids());
$$;

-- Olvasható sorok: a nyitottak, és amelyekből van nyitott feladat (cím, év a listához).
create or replace function private.readable_paper_ids() returns setof uuid
language sql stable security definer set search_path to '' as $$
  select private.open_paper_ids()
  union
  select t.paper_id from public.tasks t where t.id in (select private.open_task_ids());
$$;

-- A szabályok halmazként szűrnek, így lekérdezésenként egyszer számolunk.
drop policy if exists papers_read_authenticated on public.exam_papers;
create policy papers_read_authenticated on public.exam_papers for select to authenticated
  using ((select private.is_admin()) or id in (select private.readable_paper_ids()));
drop policy if exists tasks_read_authenticated on public.tasks;
create policy tasks_read_authenticated on public.tasks for select to authenticated
  using ((select private.is_admin()) or id in (select private.open_task_ids()));

revoke all on function private.open_paper_ids(), private.open_task_ids(), private.readable_paper_ids(),
  private.unlock_state(text), private.ranked_papers(), private.easter_sunday(int), private.withdrawal_deadline(date),
  private.mark_past_due(), private.record_access_period() from public, anon;
grant execute on function private.open_paper_ids(), private.open_task_ids(), private.readable_paper_ids() to authenticated;

-- A zárt sorok listája a nyitás napjával. Feladatszöveg nem kerül ki.
create or replace function public.get_locked_content() returns jsonb
language sql stable security definer set search_path to '' as $$
  with state as (
    select l.level, s.*
      from (values ('felveteli'),('kozep'),('emelt')) l(level)
      cross join lateral private.unlock_state(l.level) s
     where (select auth.uid()) is not null and not s.full_open and s.sets > 0
  ), locked as (
    select r.id, r.level, r.rank, s.days, s.renews, s.access_end,
           coalesce((s.plan->>'day1_sets')::int, 2) d1, coalesce((s.plan->>'day8_sets')::int, 2) d8,
           coalesce((s.plan->>'weekly_sets')::int, 3) w, s.full_day
      from private.ranked_papers() r join state s on s.level = r.level
     where r.rank > s.sets
  ), dated as (
    select l.*, case
        when l.rank <= l.d1 then 1
        when l.rank <= l.d1 + l.d8 then 8
        when l.w > 0 then l.full_day + 7 * ((l.rank - l.d1 - l.d8 - 1) / l.w)
      end as open_day
      from locked l
  )
  select coalesce(jsonb_agg(jsonb_build_object(
      'id', d.id, 'level', d.level, 'title', ep.title, 'year', ep.year,
      'opens_on', (now() at time zone 'Europe/Budapest')::date + greatest(1, d.open_day - d.days),
      'after_access', coalesce(not d.renews
        and (now() at time zone 'Europe/Budapest')::date + greatest(1, d.open_day - d.days) > d.access_end, false),
      'tasks', (select count(distinct split_part(t.task_number, '/', 1)) from public.tasks t
                 where t.paper_id = d.id and t.status = 'published' and t.id not in (select private.open_task_ids())),
      'topics', coalesce((select jsonb_object_agg(x.slug, x.n) from (
                   select tp.slug, count(distinct split_part(t.task_number, '/', 1)) n
                     from public.tasks t join public.topics tp on tp.id = t.topic_id
                    where t.paper_id = d.id and t.status = 'published' and t.id not in (select private.open_task_ids())
                    group by tp.slug) x), '{}'::jsonb)
    ) order by d.level, d.rank), '[]'::jsonb)
    from dated d join public.exam_papers ep on ep.id = d.id;
$$;
revoke all on function public.get_locked_content() from public, anon;
grant execute on function public.get_locked_content() to authenticated;

-- 7. Szerkeszthető előfizetői levelek és a kiküldések nyilvántartása.
create table if not exists public.subscriber_emails (
  kind text primary key check (kind in ('payment_failed','access_restricted','cancel_confirmed','expiry_7','expiry_3')),
  subject text not null,
  body_md text not null,
  active boolean not null default true,
  coupon_huf integer check (coupon_huf is null or coupon_huf between 175 and 100000),
  updated_at timestamptz not null default now()
);
create table if not exists public.subscriber_email_sends (
  user_id uuid not null references public.profiles(id) on delete cascade,
  kind text not null,
  ref text not null,
  coupon_code text,
  coupon_expires_at timestamptz,
  sent_at timestamptz not null default now(),
  primary key (user_id, kind, ref)
);
alter table public.subscriber_emails enable row level security;
alter table public.subscriber_email_sends enable row level security;
revoke all on public.subscriber_emails, public.subscriber_email_sends from anon, authenticated;

insert into public.subscriber_emails(kind, subject, body_md, coupon_huf) values
('payment_failed', 'Nem sikerült levonni az EduUp előfizetés díját',
E'Szia!\n\nMa nem sikerült levonni az előfizetés díját ({{csomag}}).\n\nEz történik most: 24 és 48 óra múlva újra megpróbáljuk. A hozzáférésed addig megmarad. Ha addig sem sikerül, a fiókodat korlátozzuk. Ennek napja: {{korlatozas_napja}}\n\nHa nem akarsz várni, itt most is rendezheted:\n{{fizetes_link}}\n\nA leggyakoribb ok a lejárt kártya vagy a napi limit.\n\nLaci\nEduUp', null),
('access_restricted', 'Korlátoztuk az EduUp fiókodat',
E'Szia!\n\nA díjat három nap alatt sem sikerült levonni, ezért a fiókodat korlátoztuk. Az eddigi eredményeid megmaradnak.\n\nA fizetést itt tudod elindítani, utána a hozzáférés azonnal visszaáll:\n{{fizetes_link}}\n\nVagy belépés után a csomagoldalon: {{elofizetes_link}}\n\nLaci\nEduUp', null),
('cancel_confirmed', 'Lemondtad az EduUp előfizetést',
E'Szia!\n\nMegkaptuk a lemondást. Több levonás nem lesz.\n\nA hozzáférésed eddig megmarad: {{lejarat}} ({{csomag}})\n\nHa meggondolod magad, addig itt visszavonhatod a lemondást, és marad a mostani árad:\n{{elofizetes_link}}\n\nLaci\nEduUp', null),
('expiry_7', 'Egy hét múlva lejár az EduUp hozzáférésed',
E'Szia!\n\nLejár a hozzáférésed ({{csomag}}). Az utolsó nap: {{lejarat}}\n\nItt még visszavonhatod a lemondást a mostani árad megtartásával: {{elofizetes_link}}\n\nHa a lejárat után jönnél vissza, ezzel a kóddal {{kupon_osszeg}} kedvezményt kapsz az első időszakra: {{kupon}}\nEgyszer használható, eddig érvényes: {{kupon_hatarido}}\n\nLaci\nEduUp', 1000),
('expiry_3', '3 nap múlva lejár az EduUp hozzáférésed',
E'Szia!\n\nLejár a hozzáférésed ({{csomag}}). Az utolsó nap: {{lejarat}}\n\nItt még visszavonhatod a lemondást: {{elofizetes_link}}\n\nA lejárat utáni visszatéréshez {{kupon_osszeg}} kedvezményt kapsz ezzel a kóddal: {{kupon}}\nEgyszer használható, eddig érvényes: {{kupon_hatarido}}\n\nLaci\nEduUp', 1000)
on conflict (kind) do nothing;
