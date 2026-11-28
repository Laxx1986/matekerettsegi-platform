create or replace function public.guard_exam_paper_publication()
returns trigger language plpgsql set search_path=''
as $$
begin
 if new.status='published' and new.rights_status not in ('licensed','permission_granted','public_domain') then
   raise exception 'Publishing requires a verified content license/permission/public-domain status';
 end if;
 return new;
end;
$$;
drop trigger if exists exam_papers_publication_guard on public.exam_papers;
create trigger exam_papers_publication_guard before insert or update of status,rights_status on public.exam_papers
for each row execute function public.guard_exam_paper_publication();

create or replace function public.guard_task_publication()
returns trigger language plpgsql set search_path=''
as $$
declare v_paper_status public.task_status; v_rights_status text;
begin
 if new.status='published' then
   if new.paper_id is null then
     if not new.is_demo then raise exception 'Published non-demo tasks must be linked to a source exam paper'; end if;
   else
     select p.status,p.rights_status into v_paper_status,v_rights_status from public.exam_papers p where p.id=new.paper_id;
     if not found or v_paper_status<>'published' or v_rights_status not in ('licensed','permission_granted','public_domain') then
       raise exception 'A task can be published only when its exam paper is published and rights-cleared';
     end if;
   end if;
 end if;
 return new;
end;
$$;
drop trigger if exists tasks_publication_guard on public.tasks;
create trigger tasks_publication_guard before insert or update of status,paper_id,is_demo on public.tasks
for each row execute function public.guard_task_publication();

create or replace function public.unpublish_tasks_when_paper_closed()
returns trigger language plpgsql set search_path=''
as $$
begin
 if new.status<>'published' or new.rights_status not in ('licensed','permission_granted','public_domain') then
   update public.tasks set status='draft',published_at=null,updated_at=now()
   where paper_id=new.id and status='published';
 end if;
 return new;
end;
$$;
drop trigger if exists exam_papers_unpublish_dependent_tasks on public.exam_papers;
create trigger exam_papers_unpublish_dependent_tasks after update of status,rights_status on public.exam_papers
for each row execute function public.unpublish_tasks_when_paper_closed();
