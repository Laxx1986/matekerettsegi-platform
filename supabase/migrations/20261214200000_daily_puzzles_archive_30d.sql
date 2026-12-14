-- Napi feladvány: 30 napos visszanézés és takarítás.
-- A get_daily_puzzles() kiegészül egy "archive" listával: az elmúlt 30 nap
-- megjelent feladványai megoldással. A mai nap továbbra is megoldás nélkül jön.
-- A 30 napnál régebbi sorokat a purge_old_daily_puzzles() törli (a feltöltő script naponta meghívja).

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
        ),
        'archive', coalesce((
          select jsonb_agg(jsonb_build_object(
            'id', a.id,
            'date', a.puzzle_date,
            'title', a.title,
            'statement_md', a.statement_md,
            'final_answer', a.final_answer,
            'solution_md', a.solution_md
          ) order by a.puzzle_date desc)
          from public.daily_puzzles a
          where a.level = l.level
            and a.status = 'published'
            and a.puzzle_date < v_today
            and a.puzzle_date >= v_today - 30
        ), '[]'::jsonb)
      ) as entry
    from (values ('felveteli', 1), ('kozep', 2), ('emelt', 3)) as l(level, ord)
    where private.has_level_access(l.level)
  ) s;

  return v_result;
end;
$$;
revoke all on function public.get_daily_puzzles() from public, anon;
grant execute on function public.get_daily_puzzles() to authenticated;

-- A 30 napnál régebbi napi feladványok törlése. Csak a service role hívhatja.
create or replace function public.purge_old_daily_puzzles()
returns integer
language plpgsql security definer set search_path = ''
as $$
declare
  v_today date := (now() at time zone 'Europe/Budapest')::date;
  v_deleted integer;
begin
  delete from public.daily_puzzles where puzzle_date < v_today - 30;
  get diagnostics v_deleted = row_count;
  return v_deleted;
end;
$$;
revoke all on function public.purge_old_daily_puzzles() from public, anon, authenticated;
grant execute on function public.purge_old_daily_puzzles() to service_role;
