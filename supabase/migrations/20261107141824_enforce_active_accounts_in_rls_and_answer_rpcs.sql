create or replace function private.is_admin()
returns boolean language sql stable security definer set search_path=''
as $$ select exists(select 1 from public.profiles p where p.id=(select auth.uid()) and p.role='admin' and p.is_active); $$;
create or replace function private.is_class_teacher(p_classroom_id uuid)
returns boolean language sql stable security definer set search_path=''
as $$ select exists(select 1 from public.classrooms c join public.profiles p on p.id=c.teacher_id
 where c.id=p_classroom_id and c.teacher_id=(select auth.uid()) and p.role='teacher' and p.is_active
 and (p.teacher_access_expires_at is null or p.teacher_access_expires_at>now())); $$;
create or replace function private.is_class_student(p_classroom_id uuid)
returns boolean language sql stable security definer set search_path=''
as $$ select exists(select 1 from public.class_members m join public.profiles p on p.id=m.student_id
 where m.classroom_id=p_classroom_id and m.student_id=(select auth.uid()) and m.status='active' and p.role='student' and p.is_active); $$;

create or replace function public.submit_task_answer(p_task_id uuid,p_answer jsonb)
returns jsonb language plpgsql security definer set search_path=''
as $$
declare
 v_user uuid:=auth.uid(); v_task public.tasks%rowtype; v_key public.task_answer_keys%rowtype;
 v_expected text; v_input text; v_tolerance numeric:=0; v_correct boolean; v_manual boolean:=false;
 v_attempt_id uuid; v_awarded numeric:=0; v_feedback text; v_assignment uuid;
begin
 if v_user is null or not exists(select 1 from public.profiles p where p.id=v_user and p.is_active) then raise exception 'Active authentication required'; end if;
 select * into v_task from public.tasks where id=p_task_id and status='published';
 if not found then raise exception 'Task not found or not published'; end if;
 if nullif(p_answer->>'assignment_id','') is not null then
   v_assignment:=(p_answer->>'assignment_id')::uuid;
   if not exists(select 1 from public.assignments a join public.assignment_items ai on ai.assignment_id=a.id join public.class_members m on m.classroom_id=a.classroom_id
     where a.id=v_assignment and ai.task_id=p_task_id and a.status='assigned' and m.student_id=v_user and m.status='active' and (a.due_at is null or a.due_at>=now())) then
     raise exception 'This task is not assigned to the current user or the assignment has expired';
   end if;
 end if;
 select * into v_key from public.task_answer_keys where task_id=p_task_id;
 if not found then raise exception 'Private answer key is missing'; end if;
 if v_task.answer_type='numeric' then
   v_input:=replace(trim(coalesce(p_answer->>'value','')),',','.'); v_expected:=v_key.expected_answer->>'value';
   if v_input !~ '^[+-]?[0-9]+([.][0-9]+)?$' or v_expected is null then raise exception 'Numeric answer is invalid'; end if;
   v_tolerance:=coalesce(nullif(v_key.grading_config->>'tolerance','')::numeric,0); v_correct:=abs(v_input::numeric-v_expected::numeric)<=v_tolerance;
 elsif v_task.answer_type='text' then
   v_input:=lower(trim(regexp_replace(coalesce(p_answer->>'value',''), '\s+', ' ', 'g')));
   v_expected:=lower(trim(regexp_replace(coalesce(v_key.expected_answer->>'value',''), '\s+', ' ', 'g'))); v_correct:=v_input=v_expected;
 elsif v_task.answer_type='multiple_choice' then
   v_input:=trim(coalesce(p_answer->>'option_id',p_answer->>'value','')); v_expected:=trim(coalesce(v_key.expected_answer->>'correct_option_id','')); v_correct:=v_input=v_expected;
 else v_manual:=true; v_correct:=null;
 end if;
 if v_correct is true then v_awarded:=v_task.max_points; end if;
 v_feedback:=case when v_manual then 'A válasz kézi ellenőrzést igényel.' when v_correct then 'Helyes válasz.' else 'Nem megfelelő válasz. Tekintsd meg a mintamegoldást.' end;
 insert into public.task_attempts(user_id,task_id,assignment_id,answer_payload,is_correct,awarded_points,max_points,feedback_md,grading_method)
 values(v_user,p_task_id,v_assignment,p_answer,v_correct,v_awarded,v_task.max_points,v_feedback,case when v_manual then 'manual_pending' else 'server_exact' end) returning id into v_attempt_id;
 if v_task.topic_id is not null and not v_manual then
   insert into public.topic_progress(user_id,topic_id,attempted_count,correct_count,total_points,last_attempt_at)
   values(v_user,v_task.topic_id,1,case when v_correct then 1 else 0 end,v_awarded,now())
   on conflict(user_id,topic_id) do update set attempted_count=public.topic_progress.attempted_count+1,
   correct_count=public.topic_progress.correct_count+case when v_correct then 1 else 0 end,
   total_points=public.topic_progress.total_points+v_awarded,last_attempt_at=now(),updated_at=now();
 end if;
 return jsonb_build_object('attempt_id',v_attempt_id,'is_correct',v_correct,'requires_manual_review',v_manual,
 'awarded_points',v_awarded,'max_points',v_task.max_points,'feedback',v_feedback,
 'sample_solution',case when v_manual or v_correct is false then v_key.solution_md else null end);
end;
$$;
revoke all on function public.submit_task_answer(uuid,jsonb) from public,anon;
grant execute on function public.submit_task_answer(uuid,jsonb) to authenticated;

create or replace function public.submit_numeric_answer(p_task_id uuid,p_answer numeric)
returns jsonb language plpgsql security definer set search_path=''
as $$
declare
 v_user uuid:=auth.uid(); v_task public.tasks%rowtype; v_key public.task_answer_keys%rowtype;
 v_expected numeric; v_tolerance numeric:=0; v_correct boolean; v_attempt_id uuid; v_feedback text;
begin
 if v_user is null or not exists(select 1 from public.profiles p where p.id=v_user and p.is_active) then raise exception 'Active authentication required'; end if;
 select * into v_task from public.tasks where id=p_task_id and status='published';
 if not found then raise exception 'Task not found or not published'; end if;
 if v_task.answer_type<>'numeric' then raise exception 'This task is not configured for numeric grading'; end if;
 select * into v_key from public.task_answer_keys where task_id=p_task_id;
 if not found then raise exception 'Private answer key is missing'; end if;
 v_expected:=nullif(v_key.expected_answer->>'value','')::numeric;
 v_tolerance:=coalesce(nullif(v_key.grading_config->>'tolerance','')::numeric,0);
 if v_expected is null then raise exception 'Expected numeric answer is not configured'; end if;
 v_correct:=abs(p_answer-v_expected)<=v_tolerance;
 v_feedback:=case when v_correct then 'Helyes válasz.' else 'Nem megfelelő válasz. Tekintsd meg a mintamegoldást.' end;
 insert into public.task_attempts(user_id,task_id,answer_payload,is_correct,awarded_points,max_points,feedback_md,grading_method)
 values(v_user,p_task_id,jsonb_build_object('value',p_answer),v_correct,case when v_correct then v_task.max_points else 0 end,v_task.max_points,v_feedback,'numeric_sql') returning id into v_attempt_id;
 if v_task.topic_id is not null then
   insert into public.topic_progress(user_id,topic_id,attempted_count,correct_count,total_points,last_attempt_at)
   values(v_user,v_task.topic_id,1,case when v_correct then 1 else 0 end,case when v_correct then v_task.max_points else 0 end,now())
   on conflict(user_id,topic_id) do update set attempted_count=public.topic_progress.attempted_count+1,
   correct_count=public.topic_progress.correct_count+case when v_correct then 1 else 0 end,
   total_points=public.topic_progress.total_points+case when v_correct then v_task.max_points else 0 end,last_attempt_at=now(),updated_at=now();
 end if;
 return jsonb_build_object('attempt_id',v_attempt_id,'is_correct',v_correct,'awarded_points',case when v_correct then v_task.max_points else 0 end,
 'max_points',v_task.max_points,'feedback',v_feedback,'sample_solution',case when v_correct then null else v_key.solution_md end);
end;
$$;
revoke all on function public.submit_numeric_answer(uuid,numeric) from public,anon;
grant execute on function public.submit_numeric_answer(uuid,numeric) to authenticated;
