alter table public.billing_plans
  add column if not exists access_levels text[] not null default '{}';

update public.billing_plans set access_levels = array['kozep'] where code='kozep';
update public.billing_plans set access_levels = array['emelt'] where code='emelt';
update public.billing_plans set access_levels = array['felveteli'] where code='felveteli';
update public.billing_plans set status='archived', updated_at=now() where code='teljes';

create or replace function private.has_exam_access(p_exam_type public.exam_type, p_level text)
returns boolean
language sql stable security definer set search_path=''
as $$
  select exists(
    select 1
    from public.subscriptions s
    join public.billing_plans bp on bp.code=s.plan_code
    where s.user_id=(select auth.uid())
      and bp.status='active'
      and bp.access_exam_types @> array[p_exam_type]::public.exam_type[]
      and (
        (p_exam_type='erettsegi' and p_level=any(bp.access_levels))
        or (p_exam_type='kozepiskolai_felveteli' and 'felveteli'=any(bp.access_levels))
      )
      and (
        (s.status in ('active','trialing') and s.current_period_end>now())
        or (s.status='past_due' and s.current_period_end>now())
      )
  );
$$;
revoke all on function private.has_exam_access(public.exam_type,text) from public,anon;
grant execute on function private.has_exam_access(public.exam_type,text) to authenticated;

create or replace function private.can_access_task(p_task_id uuid)
returns boolean language sql stable security definer set search_path=''
as $$
  select exists(
    select 1 from public.tasks t
    where t.id=p_task_id and t.status='published'
      and (
        t.is_demo
        or private.is_admin()
        or (
          t.paper_id is not null and exists(
            select 1 from public.exam_papers ep
            where ep.id=t.paper_id
              and (ep.rights_status='public_domain' or private.has_exam_access(ep.exam_type,coalesce(ep.level::text,'')))
          )
        )
      )
  );
$$;
revoke all on function private.can_access_task(uuid) from public,anon;
grant execute on function private.can_access_task(uuid) to authenticated;

create or replace function private.can_access_exam_paper(p_paper_id uuid)
returns boolean language sql stable security definer set search_path=''
as $$
  select exists(
    select 1 from public.exam_papers ep
    where ep.id=p_paper_id and ep.status='published'
      and (
        ep.rights_status='public_domain'
        or private.is_admin()
        or private.has_exam_access(ep.exam_type,coalesce(ep.level::text,''))
      )
  );
$$;
revoke all on function private.can_access_exam_paper(uuid) from public,anon;
grant execute on function private.can_access_exam_paper(uuid) to authenticated;
