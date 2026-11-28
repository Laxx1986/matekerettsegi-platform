create type public.exam_type as enum ('erettsegi','kozepiskolai_felveteli');
create type public.subject_type as enum ('matematika','magyar_nyelv','egyeb');
create type public.billing_interval as enum ('month','year','one_time');
create type public.billing_plan_status as enum ('draft','active','archived');

alter table public.profiles add column if not exists is_active boolean not null default true,
 add column if not exists teacher_max_classes integer not null default 1 check(teacher_max_classes>=0),
 add column if not exists teacher_access_expires_at timestamptz,
 add column if not exists must_change_password boolean not null default false;
alter table public.exam_papers add column if not exists exam_type public.exam_type not null default 'erettsegi',
 add column if not exists subject public.subject_type not null default 'matematika';
alter table public.exam_papers alter column level drop not null;
create index if not exists exam_papers_exam_scope_idx on public.exam_papers(year,session,exam_type,subject,level,title);
alter table public.import_jobs add column if not exists source_type text not null default 'pdf' check(source_type in ('pdf','webpage','manual')),
 add column if not exists source_url text, add column if not exists source_metadata jsonb not null default '{}'::jsonb;

create table public.classrooms (
 id uuid primary key default gen_random_uuid(), teacher_id uuid not null references public.profiles(id) on delete cascade,
 name text not null, grade_label text, school_name text, join_code text unique, is_active boolean not null default true,
 created_at timestamptz not null default now(), updated_at timestamptz not null default now()
);
create index classrooms_teacher_idx on public.classrooms(teacher_id);
create table public.class_members (
 id uuid primary key default gen_random_uuid(), classroom_id uuid not null references public.classrooms(id) on delete cascade,
 student_id uuid not null references public.profiles(id) on delete cascade,
 status text not null default 'active' check(status in ('active','removed')), joined_at timestamptz not null default now(),
 unique(classroom_id,student_id)
);
create index class_members_student_idx on public.class_members(student_id,classroom_id);
create table public.assignments (
 id uuid primary key default gen_random_uuid(), classroom_id uuid not null references public.classrooms(id) on delete cascade,
 teacher_id uuid not null references public.profiles(id) on delete cascade, title text not null, instructions text,
 due_at timestamptz, status text not null default 'assigned' check(status in ('draft','assigned','closed','archived')),
 assigned_at timestamptz, created_at timestamptz not null default now(), updated_at timestamptz not null default now()
);
create index assignments_classroom_idx on public.assignments(classroom_id,status,due_at);
create table public.assignment_items (
 id uuid primary key default gen_random_uuid(), assignment_id uuid not null references public.assignments(id) on delete cascade,
 task_id uuid not null references public.tasks(id) on delete restrict, sort_order integer not null default 0,
 points_override numeric(7,2) check(points_override is null or points_override>=0), created_at timestamptz not null default now(),
 unique(assignment_id,task_id)
);
create index assignment_items_assignment_idx on public.assignment_items(assignment_id,sort_order);
alter table public.task_attempts add column if not exists assignment_id uuid references public.assignments(id) on delete set null;
create index if not exists task_attempts_assignment_idx on public.task_attempts(assignment_id,user_id,attempted_at desc);

create table public.billing_plans (
 id uuid primary key default gen_random_uuid(), code text not null unique, name text not null, description text,
 stripe_product_id text unique, status public.billing_plan_status not null default 'draft', sort_order integer not null default 0,
 access_exam_types public.exam_type[] not null default array['erettsegi']::public.exam_type[],
 created_at timestamptz not null default now(), updated_at timestamptz not null default now()
);
create table public.billing_prices (
 id uuid primary key default gen_random_uuid(), plan_id uuid not null references public.billing_plans(id) on delete cascade,
 stripe_price_id text unique, amount_huf bigint not null check(amount_huf>=0), currency text not null default 'huf' check(currency='huf'),
 interval public.billing_interval not null default 'month', active boolean not null default true, version integer not null default 1,
 created_by uuid references public.profiles(id) on delete set null, created_at timestamptz not null default now(),
 unique(plan_id,interval,version)
);
create index billing_prices_active_idx on public.billing_prices(plan_id,active,interval);
alter table public.subscriptions add column if not exists billing_price_id uuid references public.billing_prices(id) on delete set null,
 add column if not exists stripe_checkout_session_id text unique;
create table public.stripe_webhook_events (
 id text primary key, event_type text not null, processed_at timestamptz, processing_error text, created_at timestamptz not null default now()
);

create or replace function public.current_app_role() returns public.app_role language sql stable security definer set search_path=''
as $$ select p.role from public.profiles p where p.id=(select auth.uid()); $$;
revoke all on function public.current_app_role() from public,anon; grant execute on function public.current_app_role() to authenticated;
create or replace function public.is_class_teacher(p_classroom_id uuid) returns boolean language sql stable security definer set search_path=''
as $$ select exists(select 1 from public.classrooms c where c.id=p_classroom_id and c.teacher_id=(select auth.uid())); $$;
revoke all on function public.is_class_teacher(uuid) from public,anon; grant execute on function public.is_class_teacher(uuid) to authenticated;
create or replace function public.is_class_student(p_classroom_id uuid) returns boolean language sql stable security definer set search_path=''
as $$ select exists(select 1 from public.class_members m where m.classroom_id=p_classroom_id and m.student_id=(select auth.uid()) and m.status='active'); $$;
revoke all on function public.is_class_student(uuid) from public,anon; grant execute on function public.is_class_student(uuid) to authenticated;
create or replace function public.teacher_can_create_class() returns boolean language sql stable security definer set search_path=''
as $$ select exists(select 1 from public.profiles p where p.id=(select auth.uid()) and p.role='teacher' and p.is_active
 and (p.teacher_access_expires_at is null or p.teacher_access_expires_at>now())
 and (select count(*) from public.classrooms c where c.teacher_id=p.id and c.is_active)<p.teacher_max_classes); $$;
revoke all on function public.teacher_can_create_class() from public,anon; grant execute on function public.teacher_can_create_class() to authenticated;

drop policy if exists profiles_update_self_or_admin on public.profiles;
create policy profiles_update_self_or_admin on public.profiles for update to authenticated using(id=(select auth.uid()) or public.is_admin())
with check((id=(select auth.uid()) and role=public.current_app_role()) or public.is_admin());
create policy profiles_teacher_roster_select on public.profiles for select to authenticated
using(role='student' and exists(select 1 from public.class_members m join public.classrooms c on c.id=m.classroom_id where m.student_id=profiles.id and c.teacher_id=(select auth.uid()) and m.status='active'));

alter table public.classrooms enable row level security;
alter table public.class_members enable row level security;
alter table public.assignments enable row level security;
alter table public.assignment_items enable row level security;
alter table public.billing_plans enable row level security;
alter table public.billing_prices enable row level security;
alter table public.stripe_webhook_events enable row level security;

create policy classrooms_read_teacher_student_admin on public.classrooms for select to authenticated using(teacher_id=(select auth.uid()) or public.is_class_student(id) or public.is_admin());
create policy classrooms_teacher_insert on public.classrooms for insert to authenticated with check(teacher_id=(select auth.uid()) and public.teacher_can_create_class());
create policy classrooms_teacher_update on public.classrooms for update to authenticated using(public.is_class_teacher(id) or public.is_admin()) with check(public.is_class_teacher(id) or public.is_admin());
create policy classrooms_teacher_delete on public.classrooms for delete to authenticated using(public.is_class_teacher(id) or public.is_admin());

create policy class_members_read_teacher_student_admin on public.class_members for select to authenticated using(student_id=(select auth.uid()) or public.is_class_teacher(classroom_id) or public.is_admin());
create policy class_members_teacher_insert on public.class_members for insert to authenticated with check(public.is_class_teacher(classroom_id) and exists(select 1 from public.profiles p where p.id=student_id and p.role='student'));
create policy class_members_teacher_update on public.class_members for update to authenticated using(public.is_class_teacher(classroom_id) or public.is_admin()) with check(public.is_class_teacher(classroom_id) or public.is_admin());
create policy class_members_teacher_delete on public.class_members for delete to authenticated using(public.is_class_teacher(classroom_id) or public.is_admin());

create policy assignments_read_teacher_student_admin on public.assignments for select to authenticated using(teacher_id=(select auth.uid()) or public.is_class_student(classroom_id) or public.is_admin());
create policy assignments_teacher_insert on public.assignments for insert to authenticated with check(teacher_id=(select auth.uid()) and public.is_class_teacher(classroom_id));
create policy assignments_teacher_update on public.assignments for update to authenticated using((teacher_id=(select auth.uid()) and public.is_class_teacher(classroom_id)) or public.is_admin()) with check((teacher_id=(select auth.uid()) and public.is_class_teacher(classroom_id)) or public.is_admin());
create policy assignments_teacher_delete on public.assignments for delete to authenticated using((teacher_id=(select auth.uid()) and public.is_class_teacher(classroom_id)) or public.is_admin());

create policy assignment_items_read_teacher_student_admin on public.assignment_items for select to authenticated using(exists(select 1 from public.assignments a where a.id=assignment_id and (a.teacher_id=(select auth.uid()) or public.is_class_student(a.classroom_id) or public.is_admin())));
create policy assignment_items_teacher_insert on public.assignment_items for insert to authenticated with check(exists(select 1 from public.assignments a join public.tasks t on t.id=task_id where a.id=assignment_id and (a.teacher_id=(select auth.uid()) or public.is_admin()) and t.status='published'));
create policy assignment_items_teacher_update on public.assignment_items for update to authenticated using(exists(select 1 from public.assignments a where a.id=assignment_id and (a.teacher_id=(select auth.uid()) or public.is_admin()))) with check(exists(select 1 from public.assignments a join public.tasks t on t.id=task_id where a.id=assignment_id and (a.teacher_id=(select auth.uid()) or public.is_admin()) and t.status='published'));
create policy assignment_items_teacher_delete on public.assignment_items for delete to authenticated using(exists(select 1 from public.assignments a where a.id=assignment_id and (a.teacher_id=(select auth.uid()) or public.is_admin())));

create policy billing_plans_read_active on public.billing_plans for select to anon,authenticated using(status='active' or public.is_admin());
create policy billing_plans_admin_insert on public.billing_plans for insert to authenticated with check(public.is_admin());
create policy billing_plans_admin_update on public.billing_plans for update to authenticated using(public.is_admin()) with check(public.is_admin());
create policy billing_plans_admin_delete on public.billing_plans for delete to authenticated using(public.is_admin());
create policy billing_prices_read_active on public.billing_prices for select to anon,authenticated using((active=true and exists(select 1 from public.billing_plans p where p.id=plan_id and p.status='active')) or public.is_admin());
create policy billing_prices_admin_insert on public.billing_prices for insert to authenticated with check(public.is_admin());
create policy billing_prices_admin_update on public.billing_prices for update to authenticated using(public.is_admin()) with check(public.is_admin());
create policy billing_prices_admin_delete on public.billing_prices for delete to authenticated using(public.is_admin());
create policy stripe_webhook_events_admin_select on public.stripe_webhook_events for select to authenticated using(public.is_admin());
create policy stripe_webhook_events_admin_update on public.stripe_webhook_events for update to authenticated using(public.is_admin()) with check(public.is_admin());

insert into public.billing_plans(code,name,description,status,sort_order,access_exam_types) values
('kozep','Középszint','Középszintű matematikaérettségi feladatbank.','draft',10,array['erettsegi']::public.exam_type[]),
('emelt','Emelt szint','Emelt szintű matematikaérettségi feladatbank.','draft',20,array['erettsegi']::public.exam_type[]),
('felveteli','Középiskolai felvételi','8. osztályos középiskolai felvételi matematika gyakorlás.','draft',30,array['kozepiskolai_felveteli']::public.exam_type[]),
('teljes','Teljes hozzáférés','Minden matematika feladatbank és feladatsor.','draft',40,array['erettsegi','kozepiskolai_felveteli']::public.exam_type[])
on conflict(code) do nothing;
