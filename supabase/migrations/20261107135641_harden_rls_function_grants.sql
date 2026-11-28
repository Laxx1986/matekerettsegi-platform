-- Restrict helper and grading RPC grants and separate anonymous read policies.
revoke execute on function public.handle_new_user() from public, anon, authenticated;
revoke execute on function public.is_admin() from public;
grant execute on function public.is_admin() to anon, authenticated;
revoke execute on function public.submit_numeric_answer(uuid,numeric) from public, anon;
grant execute on function public.submit_numeric_answer(uuid,numeric) to authenticated;
revoke execute on function public.is_admin() from anon;

drop policy topics_read_active on public.topics;
drop policy topics_admin_all on public.topics;
create policy topics_read_anon on public.topics for select to anon using(is_active=true);
create policy topics_read_authenticated on public.topics for select to authenticated using(is_active=true or public.is_admin());
create policy topics_admin_insert on public.topics for insert to authenticated with check(public.is_admin());
create policy topics_admin_update on public.topics for update to authenticated using(public.is_admin()) with check(public.is_admin());
create policy topics_admin_delete on public.topics for delete to authenticated using(public.is_admin());

drop policy papers_read_published on public.exam_papers;
drop policy papers_admin_all on public.exam_papers;
create policy papers_read_anon on public.exam_papers for select to anon using(status='published');
create policy papers_read_authenticated on public.exam_papers for select to authenticated using(status='published' or public.is_admin());
create policy papers_admin_insert on public.exam_papers for insert to authenticated with check(public.is_admin());
create policy papers_admin_update on public.exam_papers for update to authenticated using(public.is_admin()) with check(public.is_admin());
create policy papers_admin_delete on public.exam_papers for delete to authenticated using(public.is_admin());

drop policy tasks_read_published on public.tasks;
drop policy tasks_admin_all on public.tasks;
create policy tasks_read_anon on public.tasks for select to anon using(status='published');
create policy tasks_read_authenticated on public.tasks for select to authenticated using(status='published' or public.is_admin());
create policy tasks_admin_insert on public.tasks for insert to authenticated with check(public.is_admin());
create policy tasks_admin_update on public.tasks for update to authenticated using(public.is_admin()) with check(public.is_admin());
create policy tasks_admin_delete on public.tasks for delete to authenticated using(public.is_admin());

drop policy parts_read_published_parent on public.task_parts;
drop policy parts_admin_all on public.task_parts;
create policy parts_read_anon on public.task_parts for select to anon using(exists(select 1 from public.tasks t where t.id=task_id and t.status='published'));
create policy parts_read_authenticated on public.task_parts for select to authenticated using(exists(select 1 from public.tasks t where t.id=task_id and t.status='published') or public.is_admin());
create policy parts_admin_insert on public.task_parts for insert to authenticated with check(public.is_admin());
create policy parts_admin_update on public.task_parts for update to authenticated using(public.is_admin()) with check(public.is_admin());
create policy parts_admin_delete on public.task_parts for delete to authenticated using(public.is_admin());

drop policy assets_read_published_parent on public.task_assets;
drop policy assets_admin_all on public.task_assets;
create policy assets_read_anon on public.task_assets for select to anon using(exists(select 1 from public.tasks t where t.id=task_id and t.status='published'));
create policy assets_read_authenticated on public.task_assets for select to authenticated using(exists(select 1 from public.tasks t where t.id=task_id and t.status='published') or public.is_admin());
create policy assets_admin_insert on public.task_assets for insert to authenticated with check(public.is_admin());
create policy assets_admin_update on public.task_assets for update to authenticated using(public.is_admin()) with check(public.is_admin());
create policy assets_admin_delete on public.task_assets for delete to authenticated using(public.is_admin());

drop policy subscriptions_admin_manage on public.subscriptions;
create policy subscriptions_admin_insert on public.subscriptions for insert to authenticated with check(public.is_admin());
create policy subscriptions_admin_update on public.subscriptions for update to authenticated using(public.is_admin()) with check(public.is_admin());
create policy subscriptions_admin_delete on public.subscriptions for delete to authenticated using(public.is_admin());
