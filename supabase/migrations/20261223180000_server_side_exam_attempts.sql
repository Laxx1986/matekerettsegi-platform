-- A vizsga pontszámát a szerver számolja a már szerveroldalon értékelt feladatkísérletekből (task_attempts),
-- a kliens nem írhat közvetlenül az exam_attempts táblába.

create or replace function public.record_exam_attempt(p_paper_id uuid, p_excluded text[] default '{}')
returns jsonb
language plpgsql
security definer
set search_path = ''
as $$
declare
  v_user uuid := auth.uid();
  v_rules jsonb;
  v_excluded text[] := '{}';
  cg jsonb;
  v_groups text[];
  v_count int;
  v_need int;
  v_picked text[];
  v_official_max numeric := 0;
  v_official_earned numeric := 0;
  v_answered int := 0;
  v_total int := 0;
  v_id uuid;
begin
  if v_user is null or not exists (select 1 from public.profiles p where p.id = v_user and p.is_active) then
    raise exception 'Active authentication required' using errcode = '42501';
  end if;
  if not exists (select 1 from public.exam_papers where id = p_paper_id and status = 'published') then
    raise exception 'Exam paper not found or not published';
  end if;
  if not private.can_access_exam_paper(p_paper_id) then
    raise exception 'Access to this exam paper is required' using errcode = '42501';
  end if;

  -- Kihagyott feladatszámok: a diák választása, ha érvényes, különben az alapértelmezés (a lista vége).
  select scoring_rules into v_rules from public.exam_papers where id = p_paper_id;
  if v_rules is not null and jsonb_typeof(v_rules -> 'choice_groups') = 'array' then
    for cg in select * from jsonb_array_elements(v_rules -> 'choice_groups') loop
      select array_agg(x) into v_groups from jsonb_array_elements_text(cg -> 'groups') x;
      v_count := (cg ->> 'count')::int;
      if v_groups is null or v_count is null or v_count < 1 or v_count >= cardinality(v_groups) then
        continue;
      end if;
      v_need := cardinality(v_groups) - v_count;
      select coalesce(array_agg(g), '{}') into v_picked from unnest(v_groups) g where g = any(coalesce(p_excluded, '{}'));
      if cardinality(v_picked) = v_need then
        v_excluded := v_excluded || v_picked;
      else
        v_excluded := v_excluded || v_groups[v_count + 1:cardinality(v_groups)];
      end if;
    end loop;
  end if;

  -- Feladatonként a legutóbbi (az elmúlt 8 órában tett) szerveroldali értékelés.
  with t as (
    select id, split_part(task_number, '/', 1) as grp, max_points
    from public.tasks where paper_id = p_paper_id and status = 'published'
  ), last_attempt as (
    select distinct on (a.task_id, a.part_id) a.task_id, a.awarded_points
    from public.task_attempts a
    where a.user_id = v_user and a.task_id in (select id from t)
      and a.attempted_at > now() - interval '8 hours'
    order by a.task_id, a.part_id, a.attempted_at desc
  ), task_sum as (
    select task_id, sum(coalesce(awarded_points, 0)) as pts from last_attempt group by task_id
  ), per_task as (
    select t.grp, t.max_points, least(coalesce(ts.pts, 0), t.max_points) as earned, (ts.task_id is not null) as answered
    from t left join task_sum ts on ts.task_id = t.id
  ), per_group as (
    select grp, sum(max_points) as gmax, least(sum(earned), sum(max_points)) as gearned from per_task group by grp
  )
  select
    coalesce(sum(gmax) filter (where not (grp = any(v_excluded))), 0),
    coalesce(sum(gearned) filter (where not (grp = any(v_excluded))), 0),
    (select count(*) from per_task where answered),
    (select count(*) from per_task)
  into v_official_max, v_official_earned, v_answered, v_total
  from per_group;

  insert into public.exam_attempts (user_id, paper_id, earned, max_points, answered_count, total_count)
  values (v_user, p_paper_id, v_official_earned, v_official_max, v_answered, v_total)
  returning id into v_id;

  return jsonb_build_object('id', v_id, 'earned', v_official_earned, 'max_points', v_official_max,
                            'answered_count', v_answered, 'total_count', v_total, 'excluded', to_jsonb(v_excluded));
end;
$$;

revoke all on function public.record_exam_attempt(uuid, text[]) from public, anon;
grant execute on function public.record_exam_attempt(uuid, text[]) to authenticated;

-- Közvetlen írás megvonása: csak a fenti függvényen át lehet eredményt rögzíteni.
drop policy if exists exam_attempts_own_insert on public.exam_attempts;
revoke insert, update, delete on public.exam_attempts from authenticated;
