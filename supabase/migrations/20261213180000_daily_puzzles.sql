-- Napi feladvány.
-- Egy sor = egy szint egy napi feladványa. A sorokat külön automatizmus tölti fel
-- (service role-lal vagy admin fiókkal). A felhasználók a táblát közvetlenül nem
-- olvashatják, csak a public.get_daily_puzzles() függvényen keresztül, amely a
-- fiók hozzáférése alapján szűr, és a megoldást csak a feladvány napja után adja ki.

create table if not exists public.daily_puzzles (
  id uuid primary key default gen_random_uuid(),
  puzzle_date date not null,
  level text not null check (level in ('felveteli', 'kozep', 'emelt')),
  title text not null,
  statement_md text not null,
  hint_md text,
  solution_md text,
  final_answer text,
  status text not null default 'draft' check (status in ('draft', 'published')),
  source text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  unique (puzzle_date, level)
);

comment on table public.daily_puzzles is 'Napi feladvány szintenként. puzzle_date magyar (Europe/Budapest) naptári nap.';
comment on column public.daily_puzzles.level is 'felveteli, kozep vagy emelt: ugyanaz a kód, mint a billing_plans.access_levels.';
comment on column public.daily_puzzles.solution_md is 'A megoldás csak a puzzle_date utáni naptól látszik a felhasználóknak.';

create index if not exists daily_puzzles_level_date_idx on public.daily_puzzles (level, puzzle_date desc);

alter table public.daily_puzzles enable row level security;

revoke all on public.daily_puzzles from anon;

drop policy if exists daily_puzzles_admin_all on public.daily_puzzles;
create policy daily_puzzles_admin_all on public.daily_puzzles
  for all to authenticated
  using (private.is_admin())
  with check (private.is_admin());

-- Hozzáférés egy szinthez: admin, vagy érvényes előfizetés / ingyenes hozzáférés az adott szintre.
create or replace function private.has_level_access(p_level text)
returns boolean
language sql stable security definer set search_path = ''
as $$
  select private.is_admin()
    or case p_level
      when 'felveteli' then private.has_exam_access('kozepiskolai_felveteli'::public.exam_type, 'felveteli')
      when 'kozep' then private.has_exam_access('erettsegi'::public.exam_type, 'kozep')
      when 'emelt' then private.has_exam_access('erettsegi'::public.exam_type, 'emelt')
      else false
    end;
$$;
revoke all on function private.has_level_access(text) from public, anon;
grant execute on function private.has_level_access(text) to authenticated;

-- A bejelentkezett felhasználó szintjeihez tartozó napi feladványok.
-- Minden elérhető szinthez: a mai (megoldás nélkül) és a legutóbbi korábbi (megoldással).
create or replace function public.get_daily_puzzles()
returns jsonb
language plpgsql stable security definer set search_path = ''
as $$
declare
  v_today date := (now() at time zone 'Europe/Budapest')::date;
  v_result jsonb;
begin
  if (select auth.uid()) is null then
    return '[]'::jsonb;
  end if;

  select coalesce(jsonb_agg(s.entry order by s.ord), '[]'::jsonb)
  into v_result
  from (
    select
      l.ord,
      jsonb_build_object(
        'level', l.level,
        'today', (
          select jsonb_build_object(
            'id', p.id,
            'date', p.puzzle_date,
            'title', p.title,
            'statement_md', p.statement_md,
            'hint_md', p.hint_md
          )
          from public.daily_puzzles p
          where p.level = l.level and p.puzzle_date = v_today and p.status = 'published'
        ),
        'previous', (
          select jsonb_build_object(
            'id', p.id,
            'date', p.puzzle_date,
            'title', p.title,
            'statement_md', p.statement_md,
            'final_answer', p.final_answer,
            'solution_md', p.solution_md
          )
          from public.daily_puzzles p
          where p.level = l.level and p.puzzle_date < v_today and p.status = 'published'
          order by p.puzzle_date desc
          limit 1
        )
      ) as entry
    from (values ('felveteli', 1), ('kozep', 2), ('emelt', 3)) as l(level, ord)
    where private.has_level_access(l.level)
  ) s;

  return v_result;
end;
$$;
revoke all on function public.get_daily_puzzles() from public, anon;
grant execute on function public.get_daily_puzzles() to authenticated;
