create or replace function public.is_student_profile(p_student_id uuid)
returns boolean language sql stable security definer set search_path=''
as $$ select exists(select 1 from public.profiles p where p.id=p_student_id and p.role='student' and p.is_active); $$;
revoke all on function public.is_student_profile(uuid) from public,anon;
grant execute on function public.is_student_profile(uuid) to authenticated;

drop policy if exists class_members_teacher_insert on public.class_members;
create policy class_members_teacher_insert on public.class_members for insert to authenticated
with check(public.is_class_teacher(classroom_id) and public.is_student_profile(student_id));
drop policy if exists class_members_teacher_update on public.class_members;
create policy class_members_teacher_update on public.class_members for update to authenticated
using(public.is_class_teacher(classroom_id) or public.is_admin())
with check((public.is_class_teacher(classroom_id) and public.is_student_profile(student_id)) or public.is_admin());

create policy attempts_read_teacher_roster on public.task_attempts for select to authenticated
using(exists(select 1 from public.class_members m join public.classrooms c on c.id=m.classroom_id
 where m.student_id=task_attempts.user_id and c.teacher_id=(select auth.uid()) and m.status='active'));

revoke update on public.profiles from authenticated;
grant update(email,full_name,updated_at) on public.profiles to authenticated;
