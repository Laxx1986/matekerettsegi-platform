-- Vizsga közben is megnyitható levezetés.
-- A megoldókulcs (task_answer_keys) továbbra sem olvasható közvetlenül a kliensből.
-- Ez a függvény ugyanazt a hozzáférés-ellenőrzést végzi, mint a submit_task_answer:
-- bejelentkezett, aktív profil, publikált feladat, érvényes hozzáférés a szinthez.
-- Csak a solution_md szövegét adja vissza, a javítási szabályt és a várt választ nem.
create or replace function public.get_task_solution(p_task_id uuid)
returns text
language plpgsql
stable
security definer
set search_path = ''
as $$
declare
  v_user uuid := auth.uid();
  v_solution text;
begin
  if v_user is null or not exists (
    select 1 from public.profiles p where p.id = v_user and p.is_active
  ) then
    raise exception 'Active authentication required';
  end if;

  if not exists (select 1 from public.tasks where id = p_task_id and status = 'published') then
    raise exception 'Task not found or not published';
  end if;

  if not private.can_access_task(p_task_id) then
    raise exception 'An active subscription or an administrator-granted access is required';
  end if;

  select k.solution_md into v_solution
  from public.task_answer_keys k
  where k.task_id = p_task_id;

  return v_solution;
end;
$$;

revoke all on function public.get_task_solution(uuid) from public, anon;
grant execute on function public.get_task_solution(uuid) to authenticated;
