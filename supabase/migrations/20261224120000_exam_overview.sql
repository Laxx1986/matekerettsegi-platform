-- Nyilvános összesítő a vizsgák oldal látogatói nézetéhez: csak darabszámot ad, tartalmat nem.
-- Az ingyenes minták nem számítanak bele.
create or replace function public.get_exam_overview()
returns jsonb
language sql
stable
security definer
set search_path = ''
as $$
  select jsonb_build_object(
    'total', count(*),
    'felveteli', count(*) filter (where exam_type = 'kozepiskolai_felveteli'),
    'kozep', count(*) filter (where exam_type = 'erettsegi' and level = 'kozep'),
    'emelt', count(*) filter (where exam_type = 'erettsegi' and level = 'emelt')
  )
  from public.exam_papers
  where status = 'published' and not is_free_sample;
$$;

revoke all on function public.get_exam_overview() from public;
grant execute on function public.get_exam_overview() to anon, authenticated;
