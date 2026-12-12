-- Removes exam_papers.rights_status and every rule that depended on it.
-- Publication is now controlled only by the paper/task status.
-- Backup of the old values: backup_20261212.exam_papers_rights_status

create schema if not exists backup_20261212;
create table if not exists backup_20261212.exam_papers_rights_status as
  select id, rights_status, rights_notes from public.exam_papers;

drop trigger if exists exam_papers_publication_guard on public.exam_papers;
drop trigger if exists exam_papers_unpublish_dependent_tasks on public.exam_papers;
drop function if exists public.guard_exam_paper_publication();

create or replace function public.unpublish_tasks_when_paper_closed()
returns trigger language plpgsql set search_path to '' as $$
begin
  if new.status<>'published' then
    update public.tasks set status='draft',published_at=null,updated_at=now()
    where paper_id=new.id and status='published';
  end if;
  return new;
end;
$$;
create trigger exam_papers_unpublish_dependent_tasks
  after update of status on public.exam_papers
  for each row execute function public.unpublish_tasks_when_paper_closed();

create or replace function public.guard_task_publication()
returns trigger language plpgsql set search_path to '' as $$
declare v_paper_status public.task_status;
begin
  if new.status='published' then
    if new.paper_id is null then
      if not new.is_demo then raise exception 'Published non-demo tasks must be linked to a source exam paper'; end if;
    else
      select p.status into v_paper_status from public.exam_papers p where p.id=new.paper_id;
      if not found or v_paper_status<>'published' then
        raise exception 'A task can be published only when its exam paper is published';
      end if;
    end if;
  end if;
  return new;
end;
$$;

create or replace function private.can_access_exam_paper(p_paper_id uuid)
returns boolean language sql stable security definer set search_path to '' as $$
  select exists (
    select 1 from public.exam_papers ep
    where ep.id = p_paper_id
      and (private.is_admin()
        or (ep.status = 'published'
          and private.has_exam_access(ep.exam_type, coalesce(ep.level::text, ''))))
  );
$$;

create or replace function private.can_access_task(p_task_id uuid)
returns boolean language sql stable security definer set search_path to '' as $$
  select exists (
    select 1 from public.tasks t
    where t.id = p_task_id
      and (private.is_admin()
        or (t.status = 'published' and t.paper_id is not null
          and exists (select 1 from public.exam_papers ep
            where ep.id = t.paper_id
              and private.has_exam_access(ep.exam_type, coalesce(ep.level::text, '')))))
  );
$$;

create or replace function private.load_minta_paper(j jsonb)
returns uuid language plpgsql security definer set search_path to '' as $$
declare pid uuid; tid uuid; g jsonb; r jsonb;
begin
  insert into public.exam_papers(year, session, level, title, rights_notes, status, exam_type, subject)
  values ((j->>'year')::smallint, (j->>'session')::public.exam_session, (j->>'level')::public.exam_level, j->>'title',
          j->>'note', 'draft', (j->>'exam_type')::public.exam_type, 'matematika') returning id into pid;
  for g in select * from jsonb_array_elements(j->'groups') loop
    for r in select * from jsonb_array_elements(g->'rows') loop
      insert into public.tasks(paper_id, topic_id, task_number, title, statement_md, statement_json, answer_type, max_points, difficulty, source_reference, status, is_demo)
      values (pid, (select id from public.topics where slug = g->>'topic'), r->>0, g->>'t', r->>1,
              coalesce(r->8, '{}'::jsonb) || jsonb_build_object('exam_instructions', j->>'instr', 'group_title', g->>'t', 'group_intro', g->>'i'),
              (r->>2)::public.answer_type, (r->>3)::numeric, (r->>4)::smallint, j->>'tag', 'draft', false) returning id into tid;
      insert into public.task_answer_keys(task_id, expected_answer, grading_config, solution_md) values (tid, r->5, r->6, r->>7);
    end loop;
  end loop;
  return pid;
end;
$$;

alter table public.exam_papers drop column rights_status;
