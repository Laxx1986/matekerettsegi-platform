-- Cover foreign keys with indexes for predictable join/delete performance.
create index if not exists admin_audit_log_admin_id_idx on public.admin_audit_log(admin_id);
create index if not exists exam_papers_created_by_idx on public.exam_papers(created_by);
create index if not exists import_jobs_created_by_idx on public.import_jobs(created_by);
create index if not exists import_jobs_reviewed_by_idx on public.import_jobs(reviewed_by);
create index if not exists task_assets_task_id_idx on public.task_assets(task_id);
create index if not exists task_attempts_part_id_idx on public.task_attempts(part_id);
create index if not exists tasks_created_by_idx on public.tasks(created_by);
create index if not exists tasks_reviewed_by_idx on public.tasks(reviewed_by);
create index if not exists topic_progress_topic_id_idx on public.topic_progress(topic_id);
create index if not exists topics_parent_id_idx on public.topics(parent_id);
