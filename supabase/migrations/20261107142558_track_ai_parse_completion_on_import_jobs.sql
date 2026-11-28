alter table public.import_jobs add column if not exists ai_parse_completed_at timestamptz,
 add column if not exists ai_parse_task_count integer not null default 0 check(ai_parse_task_count>=0);
