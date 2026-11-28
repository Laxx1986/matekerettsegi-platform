-- Optional demo seed. The web preview currently uses local demo data.
-- These rows can be inserted after the migration. They are original sample questions,
-- not official examination items.
with topic as (select id from public.topics where slug='algebra' limit 1),
paper as (
  insert into public.exam_papers(year,session,level,title,status,rights_status)
  values(2025,'majusi','kozep','Bemutató feladatsor – középszint','published','original_demo')
  on conflict(year,session,level,title) do update set title=excluded.title
  returning id
)
insert into public.tasks(
  paper_id,topic_id,task_number,title,statement_md,answer_type,
  max_points,status,is_demo
)
select paper.id,topic.id,'1','Bemutató százalékszámítás',
  'Egy termék eredeti ára 24 000 Ft. Az árát 15%-kal csökkentik. Mennyi lesz az új ára?',
  'numeric',2,'published',true
from paper,topic
where not exists(select 1 from public.tasks where title='Bemutató százalékszámítás');


-- Keep the answer key in the private table, never in the student-readable task row.
insert into public.task_answer_keys(task_id, expected_answer, grading_config, solution_md)
select id, '{"value":20400}'::jsonb, '{"tolerance":0}'::jsonb,
  'A kedvezmény 3 600 Ft, ezért az új ár 20 400 Ft.'
from public.tasks
where title='Bemutató százalékszámítás'
on conflict (task_id) do update set
  expected_answer=excluded.expected_answer,
  grading_config=excluded.grading_config,
  solution_md=excluded.solution_md,
  updated_at=now();
