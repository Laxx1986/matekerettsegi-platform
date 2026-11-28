create schema if not exists private;
revoke all on schema private from public, anon;
grant usage on schema private to authenticated;

alter function public.is_admin() set schema private;
alter function public.current_app_role() set schema private;
alter function public.is_class_teacher(uuid) set schema private;
alter function public.is_class_student(uuid) set schema private;
alter function public.teacher_can_create_class() set schema private;
alter function public.is_student_profile(uuid) set schema private;

revoke all on function private.is_admin() from public, anon;
revoke all on function private.current_app_role() from public, anon;
revoke all on function private.is_class_teacher(uuid) from public, anon;
revoke all on function private.is_class_student(uuid) from public, anon;
revoke all on function private.teacher_can_create_class() from public, anon;
revoke all on function private.is_student_profile(uuid) from public, anon;
grant execute on function private.is_admin() to authenticated;
grant execute on function private.current_app_role() to authenticated;
grant execute on function private.is_class_teacher(uuid) to authenticated;
grant execute on function private.is_class_student(uuid) to authenticated;
grant execute on function private.teacher_can_create_class() to authenticated;
grant execute on function private.is_student_profile(uuid) to authenticated;

drop policy if exists profiles_select_self_or_admin on public.profiles;
drop policy if exists profiles_teacher_roster_select on public.profiles;
create policy profiles_select_self_admin_or_teacher_roster on public.profiles for select to authenticated
using(id=(select auth.uid()) or private.is_admin() or
 (role='student' and exists(select 1 from public.class_members m
  where m.student_id=profiles.id and m.status='active' and private.is_class_teacher(m.classroom_id))));

drop policy if exists attempts_read_own_or_admin on public.task_attempts;
drop policy if exists attempts_read_teacher_roster on public.task_attempts;
create policy attempts_read_self_admin_or_teacher_roster on public.task_attempts for select to authenticated
using(user_id=(select auth.uid()) or private.is_admin() or exists(
 select 1 from public.class_members m where m.student_id=task_attempts.user_id and m.status='active' and private.is_class_teacher(m.classroom_id)));

create index if not exists assignment_items_task_id_idx on public.assignment_items(task_id);
create index if not exists assignments_teacher_id_idx on public.assignments(teacher_id);
create index if not exists billing_prices_created_by_idx on public.billing_prices(created_by);
create index if not exists subscriptions_billing_price_id_idx on public.subscriptions(billing_price_id);
