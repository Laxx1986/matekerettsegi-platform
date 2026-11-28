-- Reframe the platform as a direct-to-user exam preparation product.
-- There are no teachers, schools, classrooms or assigned tasks in this product.

-- Normalize every existing non-admin account to the single consumer role.
update public.profiles
set role = 'user'::public.app_role, updated_at = now()
where role in ('student'::public.app_role, 'teacher'::public.app_role);

alter table public.profiles alter column role set default 'user'::public.app_role;

-- Earlier one-time prices were stored as UTC end-of-day. Reinterpret their
-- calendar date as the Hungarian local end-of-day to avoid extending access.
update public.billing_prices
set access_until = (((access_until at time zone 'UTC')::date + time '23:59:59.999') at time zone 'Europe/Budapest')
where interval = 'one_time' and access_until is not null;

-- Admin-granted free access is independent from Stripe billing and can be
-- granted per product category. A NULL expiry means no expiry.
create table if not exists public.manual_access_grants (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references public.profiles(id) on delete cascade,
  access_level text not null check (access_level in ('felveteli', 'kozep', 'emelt')),
  access_until timestamptz,
  granted_by uuid references public.profiles(id) on delete set null,
  reason text,
  revoked_at timestamptz,
  created_at timestamptz not null default now()
);
create index if not exists manual_access_grants_user_level_idx
  on public.manual_access_grants(user_id, access_level, access_until)
  where revoked_at is null;

alter table public.manual_access_grants enable row level security;
drop policy if exists manual_access_grants_read_own_or_admin on public.manual_access_grants;
create policy manual_access_grants_read_own_or_admin
  on public.manual_access_grants for select to authenticated
  using (user_id = (select auth.uid()) or private.is_admin());
drop policy if exists manual_access_grants_admin_insert on public.manual_access_grants;
create policy manual_access_grants_admin_insert
  on public.manual_access_grants for insert to authenticated
  with check (private.is_admin());
drop policy if exists manual_access_grants_admin_update on public.manual_access_grants;
create policy manual_access_grants_admin_update
  on public.manual_access_grants for update to authenticated
  using (private.is_admin()) with check (private.is_admin());
drop policy if exists manual_access_grants_admin_delete on public.manual_access_grants;
create policy manual_access_grants_admin_delete
  on public.manual_access_grants for delete to authenticated
  using (private.is_admin());

-- Refresh account creation: every self-signup gets the ordinary user role.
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
    'user'::public.app_role
  )
  on conflict (id) do nothing;
  return new;
end;
$$;

-- Remove the old teacher roster's profile visibility. Every user sees only
-- their own profile, while the administrator can see all profiles.
drop policy if exists profiles_teacher_roster_select on public.profiles;
drop policy if exists profiles_select_self_admin_or_teacher_roster on public.profiles;
drop policy if exists profiles_select_self_or_admin on public.profiles;
create policy profiles_select_self_or_admin
  on public.profiles for select to authenticated
  using (id = (select auth.uid()) or private.is_admin());

-- Keep the role immutable for normal users. The admin retains management rights.
drop policy if exists profiles_update_self_or_admin on public.profiles;
create policy profiles_update_self_or_admin
  on public.profiles for update to authenticated
  using (id = (select auth.uid()) or private.is_admin())
  with check (
    (id = (select auth.uid()) and role = 'user'::public.app_role)
    or private.is_admin()
  );

-- Remove classroom/assignment-specific policies before deleting their schema.
drop policy if exists attempts_read_self_admin_or_teacher_roster on public.task_attempts;
drop policy if exists attempts_read_teacher_roster on public.task_attempts;
drop policy if exists attempts_read_own_or_admin on public.task_attempts;
create policy attempts_read_own_or_admin
  on public.task_attempts for select to authenticated
  using (user_id = (select auth.uid()) or private.is_admin());

-- Remove classroom and assignment tables first so their policies no longer
-- depend on the teacher helper functions.
drop table if exists public.assignment_items cascade;
drop table if exists public.assignments cascade;
drop table if exists public.class_members cascade;
drop table if exists public.classrooms cascade;
alter table public.task_attempts drop column if exists assignment_id;

-- Teacher-only account columns and password reset workflow are obsolete.
alter table public.profiles drop column if exists teacher_max_classes;
alter table public.profiles drop column if exists teacher_access_expires_at;
alter table public.profiles drop column if exists must_change_password;

-- Entitlements are granted by either a paid subscription or an administrator's
-- manual grant. Public-domain status is a copyright status, not free platform access.
create or replace function private.has_exam_access(p_exam_type public.exam_type, p_level text)
returns boolean
language sql stable security definer set search_path = ''
as $$
  select exists (
    select 1
    from public.profiles u
    where u.id = (select auth.uid())
      and u.role = 'user'::public.app_role
      and u.is_active
      and (
        exists (
          select 1
          from public.manual_access_grants g
          where g.user_id = u.id
            and g.revoked_at is null
            and (g.access_until is null or g.access_until > now())
            and (
              (p_exam_type = 'erettsegi' and p_level = any(array['kozep','emelt']) and g.access_level = p_level)
              or (p_exam_type = 'kozepiskolai_felveteli' and g.access_level = 'felveteli')
            )
        )
        or exists (
          select 1
          from public.subscriptions s
          join public.billing_plans bp on bp.code = s.plan_code
          where s.user_id = u.id
            and bp.status = 'active'
            and bp.access_exam_types @> array[p_exam_type]::public.exam_type[]
            and (
              (p_exam_type = 'erettsegi' and p_level = any(bp.access_levels))
              or (p_exam_type = 'kozepiskolai_felveteli' and 'felveteli' = any(bp.access_levels))
            )
            and s.status in ('active','trialing','past_due')
            and s.current_period_end is not null
            and s.current_period_end > now()
        )
      )
  );
$$;
revoke all on function private.has_exam_access(public.exam_type, text) from public, anon;
grant execute on function private.has_exam_access(public.exam_type, text) to authenticated;

-- Keep the legacy one-argument helper safe for any older database objects:
-- it means that the account has at least one entitlement in the exam family.
create or replace function private.has_exam_access(p_exam_type public.exam_type)
returns boolean
language sql stable security definer set search_path = ''
as $$
  select
    private.has_exam_access(p_exam_type, 'kozep')
    or private.has_exam_access(p_exam_type, 'emelt');
$$;
revoke all on function private.has_exam_access(public.exam_type) from public, anon;
grant execute on function private.has_exam_access(public.exam_type) to authenticated;

create or replace function private.can_access_task(p_task_id uuid)
returns boolean
language sql stable security definer set search_path = ''
as $$
  select exists (
    select 1
    from public.tasks t
    where t.id = p_task_id
      and (
        private.is_admin()
        or (
          t.status = 'published'
          and t.paper_id is not null
          and exists (
            select 1
            from public.exam_papers ep
            where ep.id = t.paper_id
              and ep.rights_status in ('licensed','permission_granted','public_domain')
              and private.has_exam_access(ep.exam_type, coalesce(ep.level::text, ''))
          )
        )
      )
  );
$$;
revoke all on function private.can_access_task(uuid) from public, anon;
grant execute on function private.can_access_task(uuid) to authenticated;

create or replace function private.can_access_exam_paper(p_paper_id uuid)
returns boolean
language sql stable security definer set search_path = ''
as $$
  select exists (
    select 1
    from public.exam_papers ep
    where ep.id = p_paper_id
      and (
        private.is_admin()
        or (
          ep.status = 'published'
          and ep.rights_status in ('licensed','permission_granted','public_domain')
          and private.has_exam_access(ep.exam_type, coalesce(ep.level::text, ''))
        )
      )
  );
$$;
revoke all on function private.can_access_exam_paper(uuid) from public, anon;
grant execute on function private.can_access_exam_paper(uuid) to authenticated;

-- Old helper functions are no longer part of the account or entitlement model.
-- They are dropped after replacing the functions that used to call them.
drop function if exists private.is_active_teacher();
drop function if exists private.is_class_teacher(uuid);
drop function if exists private.is_class_student(uuid);
drop function if exists private.teacher_can_create_class();
drop function if exists public.is_student_profile(uuid);

-- Remove anonymous published-content reads. The public demo is a static,
-- locally authored sample and does not require exposing the paid content tables.
drop policy if exists papers_read_anon on public.exam_papers;
drop policy if exists papers_read_authenticated on public.exam_papers;
create policy papers_read_authenticated
  on public.exam_papers for select to authenticated
  using (private.can_access_exam_paper(id));

drop policy if exists tasks_read_anon on public.tasks;
drop policy if exists tasks_read_authenticated on public.tasks;
create policy tasks_read_authenticated
  on public.tasks for select to authenticated
  using (private.can_access_task(id));

drop policy if exists parts_read_anon on public.task_parts;
drop policy if exists parts_read_authenticated on public.task_parts;
create policy parts_read_authenticated
  on public.task_parts for select to authenticated
  using (private.can_access_task(task_id));

drop policy if exists assets_read_anon on public.task_assets;
drop policy if exists assets_read_authenticated on public.task_assets;
create policy assets_read_authenticated
  on public.task_assets for select to authenticated
  using (private.can_access_task(task_id));

-- Answers are saved against the user's account, never against a classroom assignment.
create or replace function public.submit_task_answer(p_task_id uuid, p_answer jsonb)
returns jsonb
language plpgsql security definer set search_path = ''
as $$
declare
  v_user uuid := auth.uid();
  v_task public.tasks%rowtype;
  v_key public.task_answer_keys%rowtype;
  v_expected text;
  v_input text;
  v_tolerance numeric := 0;
  v_correct boolean;
  v_manual boolean := false;
  v_attempt_id uuid;
  v_awarded numeric := 0;
  v_feedback text;
begin
  if v_user is null or not exists (
    select 1 from public.profiles p where p.id = v_user and p.is_active
  ) then
    raise exception 'Active authentication required';
  end if;

  select * into v_task
  from public.tasks
  where id = p_task_id and status = 'published';
  if not found then raise exception 'Task not found or not published'; end if;

  if not private.can_access_task(p_task_id) then
    raise exception 'An active subscription or an administrator-granted access is required';
  end if;

  select * into v_key from public.task_answer_keys where task_id = p_task_id;
  if not found then raise exception 'Private answer key is missing'; end if;

  if v_task.answer_type = 'numeric' then
    v_input := replace(trim(coalesce(p_answer ->> 'value', '')), ',', '.');
    v_expected := v_key.expected_answer ->> 'value';
    if v_input !~ '^[+-]?[0-9]+([.][0-9]+)?$' or v_expected is null then
      raise exception 'Numeric answer is invalid';
    end if;
    v_tolerance := coalesce(nullif(v_key.grading_config ->> 'tolerance', '')::numeric, 0);
    v_correct := abs(v_input::numeric - v_expected::numeric) <= v_tolerance;
  elsif v_task.answer_type = 'text' then
    v_input := lower(trim(regexp_replace(coalesce(p_answer ->> 'value', ''), '\\s+', ' ', 'g')));
    v_expected := lower(trim(regexp_replace(coalesce(v_key.expected_answer ->> 'value', ''), '\\s+', ' ', 'g')));
    v_correct := v_input = v_expected;
  elsif v_task.answer_type = 'multiple_choice' then
    v_input := trim(coalesce(p_answer ->> 'option_id', p_answer ->> 'value', ''));
    v_expected := trim(coalesce(v_key.expected_answer ->> 'correct_option_id', ''));
    v_correct := v_input = v_expected;
  else
    v_manual := true;
    v_correct := null;
  end if;

  if v_correct is true then v_awarded := v_task.max_points; end if;
  v_feedback := case
    when v_manual then 'A válasz kézi ellenőrzést igényel.'
    when v_correct then 'Helyes válasz.'
    else 'Nem megfelelő válasz. Tekintsd meg a mintamegoldást.'
  end;

  insert into public.task_attempts (
    user_id, task_id, answer_payload, is_correct, awarded_points,
    max_points, feedback_md, grading_method
  ) values (
    v_user, p_task_id, p_answer, v_correct, v_awarded,
    v_task.max_points, v_feedback,
    case when v_manual then 'manual_pending' else 'server_exact' end
  ) returning id into v_attempt_id;

  if v_task.topic_id is not null and not v_manual then
    insert into public.topic_progress(
      user_id, topic_id, attempted_count, correct_count, total_points, last_attempt_at
    ) values (
      v_user, v_task.topic_id, 1, case when v_correct then 1 else 0 end, v_awarded, now()
    )
    on conflict(user_id, topic_id) do update set
      attempted_count = public.topic_progress.attempted_count + 1,
      correct_count = public.topic_progress.correct_count + case when v_correct then 1 else 0 end,
      total_points = public.topic_progress.total_points + v_awarded,
      last_attempt_at = now(),
      updated_at = now();
  end if;

  return jsonb_build_object(
    'attempt_id', v_attempt_id,
    'is_correct', v_correct,
    'requires_manual_review', v_manual,
    'awarded_points', v_awarded,
    'max_points', v_task.max_points,
    'feedback', v_feedback,
    'sample_solution', case when v_manual or v_correct is false then v_key.solution_md else null end
  );
end;
$$;
revoke all on function public.submit_task_answer(uuid, jsonb) from public, anon;
grant execute on function public.submit_task_answer(uuid, jsonb) to authenticated;
