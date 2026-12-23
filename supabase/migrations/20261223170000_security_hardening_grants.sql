-- Biztonsági megerősítés (2026-12-23). Az éles adatbázison már lefutott (security_hardening_grants_2026_12_23).
revoke insert, update, delete, truncate, references, trigger on all tables in schema public from anon;
revoke truncate, references, trigger on all tables in schema public from authenticated;
-- A profilt a kliens sosem írja közvetlenül, csak a szerveroldali admin API (service role).
revoke insert, update, delete on public.profiles from authenticated;
alter default privileges in schema public revoke insert, update, delete, truncate, references, trigger on tables from anon;
revoke all on function public.guard_task_publication() from public, anon, authenticated;
revoke all on function public.unpublish_tasks_when_paper_closed() from public, anon, authenticated;

create or replace function public.touch_visit()
returns timestamp with time zone
language plpgsql security definer set search_path = ''
as $$
declare
  uid uuid := auth.uid();
  rec public.user_visits%rowtype;
begin
  if uid is null then return null; end if;
  select * into rec from public.user_visits where user_id = uid for update;
  if not found then
    insert into public.user_visits(user_id, last_seen_at, previous_seen_at) values (uid, now(), null);
    return null;
  end if;
  if rec.last_seen_at < now() - interval '30 minutes' then
    update public.user_visits set previous_seen_at = rec.last_seen_at, last_seen_at = now() where user_id = uid;
    return rec.last_seen_at;
  end if;
  update public.user_visits set last_seen_at = now() where user_id = uid;
  return rec.previous_seen_at;
end;
$$;
revoke all on function public.touch_visit() from public, anon;
grant execute on function public.touch_visit() to authenticated;
