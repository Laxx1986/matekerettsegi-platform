-- 1) Témakörök: mit fejleszt, mit ellenőriz (a feladatkártyák ebből dolgoznak)
alter table public.topics add column if not exists develops text;
alter table public.topics add column if not exists checks text;

update public.topics t set develops = v.develops, checks = v.checks
from (values
  ('alapmuveletek','a fejben és írásban számolás biztonságát','hogy pontosan és gyorsan tudsz-e számolni az alapműveletekkel'),
  ('tortek','a törtekkel való műveletek és az egyszerűsítés rutinját','hogy biztosan bánsz-e a törtekkel és a vegyes számokkal'),
  ('algebra','az átalakítások, egyenletek és egyenlőtlenségek megoldásának módszerét','hogy tudsz-e rendezni, megoldani és a megoldást ellenőrizni'),
  ('szoveges_feladatok','a szöveg lefordítását matematikai modellre','hogy ki tudod-e választani az adatokat és fel tudod-e írni az egyenletet'),
  ('aranyossag','az arányos következtetést és az arányok kezelését','hogy az arányosságot felismered és helyesen számolsz vele'),
  ('egyenletek','az egyenletmegoldás lépéseit','hogy az ismeretlen kifejezését és a próbát biztosan megcsinálod'),
  ('szazalek','a százalékszámítás alapesetein túl a változásokkal való számolást','hogy az alap, az érték és a százalék viszonyát jól kezeled'),
  ('fuggvenyek','a függvények értelmezését, ábrázolását és jellemzését','hogy grafikonról és képletből is le tudod-e olvasni a tulajdonságokat'),
  ('geometria','a térlátást, a számolást síkban és térben','hogy ismered-e a képleteket, és tudod-e alkalmazni őket'),
  ('geometriai_alapok','a síkidomok és szögek alapvető tulajdonságainak ismeretét','hogy az alapfogalmakat és szögszámításokat biztosan tudod'),
  ('mertekegysegek','a mértékegységek közti átváltást','hogy a mennyiségeket helyes egységben adod meg'),
  ('kombinatorika','a leszámlálási gondolkodást','hogy meg tudod-e különböztetni a sorrendet, a kiválasztást és az ismétlést'),
  ('diagramok','az adatok olvasását és ábrázolását','hogy a diagramból pontosan kiolvasod és értelmezed az adatot'),
  ('statisztika','az adatok jellemzését és a valószínűségi gondolkodást','hogy tudod-e az átlagot, a mediánt, a szórást és a valószínűséget számolni'),
  ('sorozatok','a számtani és mértani sorozatok kezelését','hogy a képleteket jól választod és alkalmazod'),
  ('logika','a halmazokkal és állításokkal való gondolkodást','hogy a feltételeket pontosan értelmezed és következtetsz'),
  ('logikai_gondolkodas','a rendszerezést és a következtetést','hogy végig tudsz-e gondolni egy helyzetet hibátlanul'),
  ('analizis','a deriválás és integrálás szemléletét','hogy a függvényvizsgálatot és a területszámítást tudod-e alkalmazni')
) as v(slug, develops, checks)
where t.slug = v.slug;

-- 2) Kész vizsgák
create table if not exists public.exam_attempts (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  paper_id uuid not null references public.exam_papers(id) on delete cascade,
  earned numeric not null check (earned >= 0),
  max_points numeric not null check (max_points >= 0),
  answered_count int not null default 0,
  total_count int not null default 0,
  finished_at timestamptz not null default now()
);
create index if not exists exam_attempts_user_idx on public.exam_attempts(user_id, finished_at desc);
create index if not exists exam_attempts_paper_idx on public.exam_attempts(paper_id);
alter table public.exam_attempts enable row level security;

drop policy if exists exam_attempts_own_select on public.exam_attempts;
create policy exam_attempts_own_select on public.exam_attempts
  for select to authenticated using (user_id = auth.uid() or private.is_admin());
drop policy if exists exam_attempts_own_insert on public.exam_attempts;
create policy exam_attempts_own_insert on public.exam_attempts
  for insert to authenticated with check (user_id = auth.uid());

-- 3) Utolsó belépés óta új tartalom
create table if not exists public.user_visits (
  user_id uuid primary key references auth.users(id) on delete cascade,
  last_seen_at timestamptz not null default now(),
  previous_seen_at timestamptz
);
alter table public.user_visits enable row level security;
drop policy if exists user_visits_own_select on public.user_visits;
create policy user_visits_own_select on public.user_visits
  for select to authenticated using (user_id = auth.uid());

-- Belépés rögzítése: 30 percnél régebbi utolsó látogatásnál új "belépés" indul.
-- Visszaadja a korábbi belépés idejét (első belépésnél null).
create or replace function public.touch_visit()
returns timestamptz
language plpgsql
security definer
set search_path = public
as $$
declare
  uid uuid := auth.uid();
  rec public.user_visits%rowtype;
begin
  if uid is null then return null; end if;
  select * into rec from public.user_visits where user_id = uid for update;
  if not found then
    insert into public.user_visits(user_id, last_seen_at, previous_seen_at) values (uid, now(), null);
    return null;
  end if;
  if rec.last_seen_at < now() - interval '30 minutes' then
    update public.user_visits set previous_seen_at = rec.last_seen_at, last_seen_at = now() where user_id = uid;
    return rec.last_seen_at;
  end if;
  update public.user_visits set last_seen_at = now() where user_id = uid;
  return rec.previous_seen_at;
end;
$$;
revoke all on function public.touch_visit() from public, anon;
grant execute on function public.touch_visit() to authenticated;
