create or replace function private.has_exam_access(p_exam_type public.exam_type)
returns boolean language sql stable security definer set search_path=''
as $$ select exists(
 select 1 from public.subscriptions s join public.billing_plans p on p.code=s.plan_code join public.profiles u on u.id=s.user_id
 where s.user_id=(select auth.uid()) and u.role='student' and u.is_active
 and p.status='active' and p.access_exam_types @> array[p_exam_type]::public.exam_type[]
 and ((s.status in ('active','trialing') and (s.current_period_end is null or s.current_period_end>now()))
      or (s.status='past_due' and s.current_period_end>now()))
); $$;

create or replace function private.can_access_task(p_task_id uuid)
returns boolean language sql stable security definer set search_path=''
as $$ select exists(
 select 1 from public.tasks t
 where t.id=p_task_id and t.status='published'
 and (
   t.is_demo or private.is_admin() or private.is_active_teacher()
   or (t.paper_id is not null and exists(select 1 from public.exam_papers p where p.id=t.paper_id
       and (p.rights_status='public_domain' or private.has_exam_access(p.exam_type))))
   or exists(select 1 from public.assignment_items ai join public.assignments a on a.id=ai.assignment_id
       join public.class_members m on m.classroom_id=a.classroom_id join public.profiles u on u.id=m.student_id
       where ai.task_id=t.id and m.student_id=(select auth.uid()) and m.status='active'
       and u.role='student' and u.is_active and a.status='assigned' and (a.due_at is null or a.due_at>=now()))
 )
); $$;

create or replace function private.can_access_exam_paper(p_paper_id uuid)
returns boolean language sql stable security definer set search_path=''
as $$ select exists(
 select 1 from public.exam_papers p where p.id=p_paper_id and p.status='published'
 and (p.rights_status='public_domain' or private.is_admin() or private.is_active_teacher()
  or private.has_exam_access(p.exam_type)
  or exists(select 1 from public.tasks t join public.assignment_items ai on ai.task_id=t.id
       join public.assignments a on a.id=ai.assignment_id join public.class_members m on m.classroom_id=a.classroom_id
       join public.profiles u on u.id=m.student_id
       where t.paper_id=p.id and m.student_id=(select auth.uid()) and m.status='active'
       and u.role='student' and u.is_active and a.status='assigned' and (a.due_at is null or a.due_at>=now()))
 )
); $$;
