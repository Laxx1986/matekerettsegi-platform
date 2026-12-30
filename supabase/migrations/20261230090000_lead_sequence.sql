-- B ág levélsorozata: név a feliratkozóhoz, szerkeszthető levelek, küldési napló. Csak a szerver éri el.
alter table public.newsletter_subscribers
  add column if not exists first_name text,
  add column if not exists last_name text,
  add column if not exists lead_started_at timestamptz;

create table if not exists public.lead_emails (
  id uuid primary key default gen_random_uuid(),
  level text not null check (level in ('kozep', 'emelt')),
  kind text not null default 'followup' check (kind in ('delivery', 'followup')),
  delay_days integer not null default 1 check (delay_days between 0 and 365),
  subject text not null default '',
  preview_text text not null default '',
  body_md text not null default '',
  active boolean not null default false,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);
create unique index if not exists lead_emails_delivery_key on public.lead_emails (level) where kind = 'delivery';

create table if not exists public.lead_email_sends (
  subscriber_id uuid not null references public.newsletter_subscribers(id) on delete cascade,
  email_id uuid not null references public.lead_emails(id) on delete cascade,
  sent_at timestamptz not null default now(),
  primary key (subscriber_id, email_id)
);
create index if not exists lead_email_sends_email_idx on public.lead_email_sends (email_id);

alter table public.lead_emails enable row level security;
alter table public.lead_email_sends enable row level security;
revoke all on public.lead_emails from anon, authenticated;
revoke all on public.lead_email_sends from anon, authenticated;

-- Kezdő szövegek. A kísérő levél mindig kimegy, a sorozat levelei kikapcsolva indulnak.
insert into public.lead_emails (level, kind, delay_days, active, subject, preview_text, body_md)
select level, kind, delay_days, kind = 'delivery', subject, preview_text, body_md
from (values
  ('kozep', 'delivery', 0, 'Itt a feladatsor, amit kértél', 'A megoldások külön oldalakon vannak, előbb csak a feladatokat add oda.',
   E'Szia {keresztnev}!\n\nKérted az ingyenes középszintű feladatsort, itt tudod letölteni:\n\n[Letöltöm a feladatsort]({letoltes_link})\n\nElöl vannak a feladatok, a megoldások külön oldalakon, úgyhogy először csak az első két oldalt add oda neki.\n\nSzép napot kívánok,\nLaci'),
  ('emelt', 'delivery', 0, 'Itt a feladatsor, amit kértél', 'A megoldások külön oldalakon vannak, előbb csak a feladatokat add oda.',
   E'Szia {keresztnev}!\n\nKérted az ingyenes emelt szintű feladatsort, itt tudod letölteni:\n\n[Letöltöm a feladatsort]({letoltes_link})\n\nElöl vannak a feladatok, a megoldások külön oldalakon, úgyhogy először csak az első két oldalt add oda neki.\n\nSzép napot kívánok,\nLaci'),
  ('kozep', 'followup', 2, 'Sikerült leülni a feladatsorral?', 'Így érdemes átnézni, ami nem ment.',
   E'Szia {keresztnev}!\n\nHa már kitöltötte a feladatsort, nézzétek át együtt. Ehhez neked nem kell értened a matekot: az utolsó oldalon be tudjátok jelölni, mi ment, és abból látszik, melyik témakörrel érdemes kezdeni.\n\nAhol elakadt, kérd meg, hogy mondja el, hogyan gondolkodott. Sokszor menet közben maga is észreveszi, hol csúszott el.\n\nHa még nem került elő, itt újra le tudod tölteni: [Letöltöm a feladatsort]({letoltes_link})\n\nSzép napot kívánok,\nLaci'),
  ('kozep', 'followup', 5, 'Mivel folytassátok?', 'Pár mintafeladat belépés nélkül is kipróbálható.',
   E'Szia {keresztnev}!\n\nHa megvan, melyik témakör megy nehezebben, azzal érdemes folytatni, egyszerre csak eggyel.\n\nAz EduUp oldalán vannak mintafeladatok, amiket belépés és fizetés nélkül ki lehet próbálni. Beadás után rögtön látja, jó lett-e a megoldás.\n\n[Megnézzük a mintafeladatokat]({mintak_link})\n\nMelyik témakör volt a legnehezebb? Ha van kedved, írd meg válaszban.\n\nSzép napot kívánok,\nLaci'),
  ('kozep', 'followup', 9, 'Ha rendszeresen szeretne gyakorolni', 'Témakörönként vagy teljes feladatsorral, a saját tempójában.',
   E'Szia {keresztnev}!\n\nAz EduUp online matekgyakorló oldal érettségire készülőknek. Lehet témakörönként gyakorolni, vagy teljes vizsgaszimulációt megoldani. A rendszer ellenőrzi a válaszokat, és a feladatok nagy részénél lépésről lépésre megoldás is van.\n\nElőfizetni 18 éves kortól lehet, úgyhogy ezt te tudod elintézni neki.\n\n[Megnézem a csomagokat]({csomagok_link})\n\nHa kérdésed van, válaszolj erre a levélre.\n\nSzép napot kívánok,\nLaci'),
  ('emelt', 'followup', 2, 'Sikerült leülni a feladatsorral?', 'A lépésenkénti pontokból látszik, hol megy el a pont.',
   E'Szia {keresztnev}!\n\nHa már megoldotta a feladatokat, érdemes a megoldással együtt átnéznie. Minden lépés mellett ott van, hány pontot ér (ez a saját pontozásunk, nem hivatalos javítókulcs), így látja, hol maradt ki az indoklás.\n\nNeked annyi a dolgod, hogy megkérdezed, melyik feladatnál akadt el.\n\nHa még nem került elő, itt újra le tudod tölteni: [Letöltöm a feladatsort]({letoltes_link})\n\nSzép napot kívánok,\nLaci'),
  ('emelt', 'followup', 5, 'Mivel folytassa?', 'Pár mintafeladat belépés nélkül is kipróbálható.',
   E'Szia {keresztnev}!\n\nAz emelt szinten egy-egy összetett feladat több témakört is érint, ezért azt érdemes elővenni, amelyiknél a legtöbb pont elveszett.\n\nAz EduUp oldalán vannak mintafeladatok, amiket belépés és fizetés nélkül ki lehet próbálni. Beadás után rögtön látja, jó lett-e a megoldás.\n\n[Megnézzük a mintafeladatokat]({mintak_link})\n\nSzép napot kívánok,\nLaci'),
  ('emelt', 'followup', 9, 'Ha rendszeresen szeretne gyakorolni', 'Témakörönként vagy teljes feladatsorral, a saját tempójában.',
   E'Szia {keresztnev}!\n\nAz EduUp online matekgyakorló oldal érettségire készülőknek. Lehet témakörönként gyakorolni, vagy teljes vizsgaszimulációt megoldani. A rendszer ellenőrzi a válaszokat, és a feladatok nagy részénél lépésről lépésre megoldás is van.\n\nElőfizetni 18 éves kortól lehet, úgyhogy ezt te tudod elintézni neki.\n\n[Megnézem a csomagokat]({csomagok_link})\n\nHa kérdésed van, válaszolj erre a levélre.\n\nSzép napot kívánok,\nLaci')
) as seed(level, kind, delay_days, subject, preview_text, body_md)
where not exists (select 1 from public.lead_emails);
