-- MatekÉrettségi: production-minded initial schema
-- Run in Supabase SQL Editor or with Supabase CLI.
create extension if not exists pgcrypto;

create type public.app_role as enum ('student', 'admin');
create type public.exam_level as enum ('kozep', 'emelt');
create type public.exam_session as enum ('majusi', 'oktoberi', 'egyeb');
create type public.task_status as enum ('draft', 'review', 'published', 'archived');
create type public.answer_type as enum ('numeric', 'text', 'expression', 'multiple_choice', 'manual');
create type public.import_status as enum ('uploaded', 'processing', 'needs_review', 'completed', 'failed');
create type public.subscription_status as enum ('inactive', 'trialing', 'active', 'past_due', 'canceled', 'incomplete');

create table public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  email text,
  full_name text,
  role public.app_role not null default 'student',
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table public.topics (
  id uuid primary key default gen_random_uuid(),
  parent_id uuid references public.topics(id) on delete set null,
  slug text not null unique,
  name text not null,
  description text,
  sort_order int not null default 0,
  is_active boolean not null default true,
  created_at timestamptz not null default now()
);

create table public.exam_papers (
  id uuid primary key default gen_random_uuid(),
  year smallint not null check (year between 2000 and 2100),
  session public.exam_session not null,
  level public.exam_level not null,
  title text not null,
  source_file_path text,
  solution_file_path text,
  source_url text,
  rights_status text not null default 'unverified',
  rights_notes text,
  status public.task_status not null default 'draft',
  created_by uuid references public.profiles(id) on delete set null,
  created_at timestamptz not null default now(),
  unique(year, session, level, title)
);

create table public.tasks (
  id uuid primary key default gen_random_uuid(),
  paper_id uuid references public.exam_papers(id) on delete set null,
  topic_id uuid references public.topics(id) on delete set null,
  task_number text not null,
  title text not null,
  statement_md text not null,
  statement_json jsonb not null default '{}'::jsonb,
  answer_type public.answer_type not null default 'manual',
  max_points numeric(7,2) not null default 0 check (max_points >= 0),
  difficulty smallint check (difficulty between 1 and 5),
  source_page int,
  source_reference text,
  status public.task_status not null default 'draft',
  is_demo boolean not null default false,
  created_by uuid references public.profiles(id) on delete set null,
  reviewed_by uuid references public.profiles(id) on delete set null,
  published_at timestamptz,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);
create index tasks_paper_idx on public.tasks(paper_id);
create index tasks_topic_idx on public.tasks(topic_id);
create index tasks_status_level_idx on public.tasks(status, paper_id);

create table public.task_parts (
  id uuid primary key default gen_random_uuid(),
  task_id uuid not null references public.tasks(id) on delete cascade,
  part_label text not null,
  statement_md text not null,
  answer_type public.answer_type not null default 'manual',
  max_points numeric(7,2) not null default 0 check (max_points >= 0),
  sort_order int not null default 0,
  created_at timestamptz not null default now(),
  unique(task_id, part_label)
);

-- Private answer keys are separated from student-readable task content.
-- Students must never be able to SELECT expected answers or solution keys.
create table public.task_answer_keys (
  task_id uuid primary key references public.tasks(id) on delete cascade,
  expected_answer jsonb not null default '{}'::jsonb,
  grading_config jsonb not null default '{}'::jsonb,
  solution_md text,
  updated_at timestamptz not null default now()
);

create table public.task_part_answer_keys (
  part_id uuid primary key references public.task_parts(id) on delete cascade,
  expected_answer jsonb not null default '{}'::jsonb,
  grading_config jsonb not null default '{}'::jsonb,
  solution_md text,
  updated_at timestamptz not null default now()
);

create table public.task_assets (
  id uuid primary key default gen_random_uuid(),
  task_id uuid not null references public.tasks(id) on delete cascade,
  storage_path text not null,
  alt_text text,
  asset_type text not null default 'image',
  sort_order int not null default 0,
  created_at timestamptz not null default now()
);

create table public.import_jobs (
  id uuid primary key default gen_random_uuid(),
  original_filename text not null,
  source_storage_path text not null,
  solution_storage_path text,
  status public.import_status not null default 'uploaded',
  extracted_payload jsonb not null default '{}'::jsonb,
  processing_notes text,
  created_by uuid not null references public.profiles(id) on delete cascade,
  reviewed_by uuid references public.profiles(id) on delete set null,
  created_at timestamptz not null default now(),
  completed_at timestamptz
);

create table public.task_attempts (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references public.profiles(id) on delete cascade,
  task_id uuid not null references public.tasks(id) on delete cascade,
  part_id uuid references public.task_parts(id) on delete set null,
  answer_payload jsonb not null,
  is_correct boolean,
  awarded_points numeric(7,2) not null default 0,
  max_points numeric(7,2) not null default 0,
  feedback_md text,
  grading_method text not null default 'manual',
  attempted_at timestamptz not null default now()
);
create index attempts_user_date_idx on public.task_attempts(user_id, attempted_at desc);
create index attempts_task_idx on public.task_attempts(task_id);

create table public.topic_progress (
  user_id uuid not null references public.profiles(id) on delete cascade,
  topic_id uuid not null references public.topics(id) on delete cascade,
  attempted_count int not null default 0,
  correct_count int not null default 0,
  total_points numeric(10,2) not null default 0,
  last_attempt_at timestamptz,
  updated_at timestamptz not null default now(),
  primary key(user_id, topic_id),
  check (attempted_count >= 0 and correct_count >= 0 and correct_count <= attempted_count)
);

create table public.subscriptions (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null unique references public.profiles(id) on delete cascade,
  stripe_customer_id text unique,
  stripe_subscription_id text unique,
  status public.subscription_status not null default 'inactive',
  plan_code text,
  current_period_start timestamptz,
  current_period_end timestamptz,
  cancel_at_period_end boolean not null default false,
  updated_at timestamptz not null default now()
);

create table public.admin_audit_log (
  id bigint generated always as identity primary key,
  admin_id uuid references public.profiles(id) on delete set null,
  action text not null,
  entity_type text not null,
  entity_id uuid,
  details jsonb not null default '{}'::jsonb,
  created_at timestamptz not null default now()
);

-- Profile creation. Role is always student on self-signup; users cannot self-promote.
create or replace function public.handle_new_user()
returns trigger
language plpgsql
security definer
set search_path = ''
as $$
begin
  insert into public.profiles (id, email, full_name, role)
  values (
    new.id,
    new.email,
    coalesce(new.raw_user_meta_data ->> 'full_name', ''),
    'student'
  )
  on conflict (id) do nothing;
  return new;
end;
$$;

drop trigger if exists on_auth_user_created on auth.users;
create trigger on_auth_user_created
after insert on auth.users
for each row execute procedure public.handle_new_user();

create or replace function public.is_admin()
returns boolean
language sql
stable
security definer
set search_path = ''
as $$
  select exists (
    select 1 from public.profiles p
    where p.id = (select auth.uid()) and p.role = 'admin'
  );
$$;

-- Simple, deterministic numeric grading. Expression/manual grading is deliberately
-- not guessed by SQL; it must be handled by a reviewed server-side grader.
create or replace function public.submit_numeric_answer(
  p_task_id uuid,
  p_answer numeric
)
returns jsonb
language plpgsql
security definer
set search_path = ''
as $$
declare
  v_user uuid := auth.uid();
  v_task public.tasks%rowtype;
  v_key public.task_answer_keys%rowtype;
  v_expected numeric;
  v_tolerance numeric := 0;
  v_correct boolean;
  v_attempt_id uuid;
  v_feedback text;
begin
  if v_user is null then
    raise exception 'Authentication required';
  end if;

  select * into v_task
  from public.tasks
  where id = p_task_id and status = 'published';

  if not found then
    raise exception 'Task not found or not published';
  end if;

  if v_task.answer_type <> 'numeric' then
    raise exception 'This task is not configured for numeric grading';
  end if;

  select * into v_key from public.task_answer_keys where task_id = p_task_id;
  if not found then
    raise exception 'Private answer key is missing';
  end if;

  v_expected := nullif(v_key.expected_answer ->> 'value', '')::numeric;
  v_tolerance := coalesce(nullif(v_key.grading_config ->> 'tolerance', '')::numeric, 0);

  if v_expected is null then
    raise exception 'Expected numeric answer is not configured';
  end if;

  v_correct := abs(p_answer - v_expected) <= v_tolerance;
  v_feedback := case when v_correct then 'Helyes válasz.' else 'Nem megfelelő válasz. Tekintsd meg a mintamegoldást.' end;

  insert into public.task_attempts (
    user_id, task_id, answer_payload, is_correct, awarded_points,
    max_points, feedback_md, grading_method
  ) values (
    v_user, p_task_id, jsonb_build_object('value', p_answer), v_correct,
    case when v_correct then v_task.max_points else 0 end,
    v_task.max_points, v_feedback, 'numeric_sql'
  ) returning id into v_attempt_id;

  if v_task.topic_id is not null then
    insert into public.topic_progress(user_id, topic_id, attempted_count, correct_count, total_points, last_attempt_at)
    values(v_user, v_task.topic_id, 1, case when v_correct then 1 else 0 end,
      case when v_correct then v_task.max_points else 0 end, now())
    on conflict(user_id, topic_id) do update set
      attempted_count = public.topic_progress.attempted_count + 1,
      correct_count = public.topic_progress.correct_count + case when v_correct then 1 else 0 end,
      total_points = public.topic_progress.total_points + case when v_correct then v_task.max_points else 0 end,
      last_attempt_at = now(),
      updated_at = now();
  end if;

  return jsonb_build_object(
    'attempt_id', v_attempt_id,
    'is_correct', v_correct,
    'awarded_points', case when v_correct then v_task.max_points else 0 end,
    'max_points', v_task.max_points,
    'feedback', v_feedback
  );
end;
$$;

revoke all on function public.submit_numeric_answer(uuid, numeric) from public;
grant execute on function public.submit_numeric_answer(uuid, numeric) to authenticated;

-- Row Level Security
alter table public.profiles enable row level security;
alter table public.topics enable row level security;
alter table public.exam_papers enable row level security;
alter table public.tasks enable row level security;
alter table public.task_parts enable row level security;
alter table public.task_answer_keys enable row level security;
alter table public.task_part_answer_keys enable row level security;
alter table public.task_assets enable row level security;
alter table public.import_jobs enable row level security;
alter table public.task_attempts enable row level security;
alter table public.topic_progress enable row level security;
alter table public.subscriptions enable row level security;
alter table public.admin_audit_log enable row level security;

create policy "profiles_select_self_or_admin" on public.profiles
for select to authenticated using (id = (select auth.uid()) or public.is_admin());
create policy "profiles_update_self_or_admin" on public.profiles
for update to authenticated using (id = (select auth.uid()) or public.is_admin())
with check (
  (id = (select auth.uid()) and role = 'student')
  or public.is_admin()
);

create policy "topics_read_active" on public.topics
for select to anon, authenticated using (is_active = true or public.is_admin());
create policy "topics_admin_all" on public.topics
for all to authenticated using (public.is_admin()) with check (public.is_admin());

create policy "papers_read_published" on public.exam_papers
for select to anon, authenticated using (status = 'published' or public.is_admin());
create policy "papers_admin_all" on public.exam_papers
for all to authenticated using (public.is_admin()) with check (public.is_admin());

create policy "tasks_read_published" on public.tasks
for select to anon, authenticated using (status = 'published' or public.is_admin());
create policy "tasks_admin_all" on public.tasks
for all to authenticated using (public.is_admin()) with check (public.is_admin());

create policy "parts_read_published_parent" on public.task_parts
for select to anon, authenticated using (
  exists(select 1 from public.tasks t where t.id = task_id and t.status = 'published')
  or public.is_admin()
);
create policy "parts_admin_all" on public.task_parts
for all to authenticated using (public.is_admin()) with check (public.is_admin());

create policy "task_answer_keys_admin_only" on public.task_answer_keys
for all to authenticated using (public.is_admin()) with check (public.is_admin());
create policy "task_part_answer_keys_admin_only" on public.task_part_answer_keys
for all to authenticated using (public.is_admin()) with check (public.is_admin());

create policy "assets_read_published_parent" on public.task_assets
for select to anon, authenticated using (
  exists(select 1 from public.tasks t where t.id = task_id and t.status = 'published')
  or public.is_admin()
);
create policy "assets_admin_all" on public.task_assets
for all to authenticated using (public.is_admin()) with check (public.is_admin());

create policy "imports_admin_only" on public.import_jobs
for all to authenticated using (public.is_admin()) with check (public.is_admin());

create policy "attempts_read_own_or_admin" on public.task_attempts
for select to authenticated using (user_id = (select auth.uid()) or public.is_admin());
create policy "attempts_admin_update" on public.task_attempts
for update to authenticated using (public.is_admin()) with check (public.is_admin());

create policy "progress_read_own_or_admin" on public.topic_progress
for select to authenticated using (user_id = (select auth.uid()) or public.is_admin());

create policy "subscriptions_read_own_or_admin" on public.subscriptions
for select to authenticated using (user_id = (select auth.uid()) or public.is_admin());
create policy "subscriptions_admin_manage" on public.subscriptions
for all to authenticated using (public.is_admin()) with check (public.is_admin());

create policy "audit_admin_read" on public.admin_audit_log
for select to authenticated using (public.is_admin());
create policy "audit_admin_insert" on public.admin_audit_log
for insert to authenticated with check (public.is_admin());

-- Storage buckets. Private originals; public task images can be moved to a separate bucket
-- only after reviewing copyright and publication rights.
insert into storage.buckets(id, name, public)
values ('exam-source-files', 'exam-source-files', false)
on conflict (id) do nothing;

create policy "exam_files_admin_select" on storage.objects
for select to authenticated
using (bucket_id = 'exam-source-files' and public.is_admin());
create policy "exam_files_admin_insert" on storage.objects
for insert to authenticated
with check (bucket_id = 'exam-source-files' and public.is_admin());
create policy "exam_files_admin_update" on storage.objects
for update to authenticated
using (bucket_id = 'exam-source-files' and public.is_admin())
with check (bucket_id = 'exam-source-files' and public.is_admin());
create policy "exam_files_admin_delete" on storage.objects
for delete to authenticated
using (bucket_id = 'exam-source-files' and public.is_admin());

-- Seed the top-level topic taxonomy. Extend after curriculum review.
insert into public.topics(slug,name,description,sort_order) values
('algebra','Algebra és számelmélet','Számolás, hatványok, gyökök, egyenletek és egyenlőtlenségek.',10),
('fuggvenyek','Függvények','Függvényvizsgálat, grafikonok, transzformációk.',20),
('geometria','Geometria','Síkgeometria, térgeometria, trigonometria.',30),
('statisztika','Statisztika és valószínűség','Adatok, diagramok, kombinatorika, valószínűség.',40),
('sorozatok','Sorozatok','Számtani és mértani sorozatok, kamatos kamat.',50),
('logika','Logika és halmazok','Halmazműveletek, logikai állítások, gráfok.',60),
('analizis','Analízis és differenciálszámítás','Emelt szintű határérték- és deriválási témakörök.',70)
on conflict (slug) do nothing;

-- IMPORTANT: create the first admin manually after signup:
-- update public.profiles set role = 'admin' where email = 'YOUR-ADMIN-EMAIL';
-- Run this only from the Supabase SQL Editor as project owner.
