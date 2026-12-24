-- Nyilvános összesítő a feladatbank látogatói nézetéhez: csak darabszámot ad, feladat- vagy megoldástartalmat nem.
-- A "feladat" a feladatlapon egy főfeladat (a 12/a és 12/b egy feladat). Az ingyenes minták nem számítanak bele.
create or replace function public.get_task_overview()
returns jsonb
language sql
stable
security definer
set search_path = ''
as $$
  with grp as (
    select t.paper_id,
           split_part(t.task_number, '/', 1) as no,
           min(ep.exam_type::text) as exam_type,
           min(ep.level::text) as level,
           (array_agg(t.topic_id) filter (where t.topic_id is not null))[1] as topic_id
    from public.tasks t
    join public.exam_papers ep on ep.id = t.paper_id
    where t.status = 'published' and ep.status = 'published' and not ep.is_free_sample
    group by t.paper_id, split_part(t.task_number, '/', 1)
  )
  select jsonb_build_object(
    'total', (select count(*) from grp),
    'felveteli', (select count(*) from grp where exam_type = 'kozepiskolai_felveteli'),
    'kozep', (select count(*) from grp where exam_type = 'erettsegi' and level = 'kozep'),
    'emelt', (select count(*) from grp where exam_type = 'erettsegi' and level = 'emelt'),
    'topics', coalesce((
      select jsonb_agg(jsonb_build_object('name', tp.name, 'count', x.c) order by x.c desc, tp.name)
      from (select topic_id, count(*) as c from grp where topic_id is not null group by topic_id) x
      join public.topics tp on tp.id = x.topic_id
    ), '[]'::jsonb)
  );
$$;

revoke all on function public.get_task_overview() from public;
grant execute on function public.get_task_overview() to anon, authenticated;
