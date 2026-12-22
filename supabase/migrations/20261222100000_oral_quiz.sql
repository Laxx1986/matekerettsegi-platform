-- Szóbeli tételek: feleletválasztós kérdésbank témakörönként (csak emelt szinten elérhető).
-- A helyes válasz és a magyarázat csak a check_oral_answer() hívás után jut el a böngészőbe.

create table if not exists public.oral_topics (
  id uuid primary key default gen_random_uuid(),
  slug text not null unique,
  name text not null,
  description text,
  sort_order int not null default 0,
  is_active boolean not null default true,
  created_at timestamptz not null default now()
);

create table if not exists public.oral_questions (
  id uuid primary key default gen_random_uuid(),
  topic_id uuid not null references public.oral_topics(id) on delete cascade,
  kind text not null check (kind in ('fogalom', 'keplet', 'tetel', 'bizonyitas')),
  prompt text not null,
  hint text,
  explanation text not null,
  sort_order int not null default 0,
  status text not null default 'published' check (status in ('draft', 'published')),
  created_at timestamptz not null default now(),
  unique (topic_id, prompt)
);
create index if not exists oral_questions_topic_idx on public.oral_questions(topic_id, status);

create table if not exists public.oral_question_options (
  id uuid primary key default gen_random_uuid(),
  question_id uuid not null references public.oral_questions(id) on delete cascade,
  position int not null check (position between 1 and 4),
  text text not null,
  is_correct boolean not null default false,
  unique (question_id, position),
  unique (question_id, text)
);
-- Kérdésenként pontosan egy helyes válasz lehet.
create unique index if not exists oral_one_correct_idx on public.oral_question_options(question_id) where is_correct;

alter table public.oral_topics enable row level security;
alter table public.oral_questions enable row level security;
alter table public.oral_question_options enable row level security;

drop policy if exists oral_topics_admin_all on public.oral_topics;
create policy oral_topics_admin_all on public.oral_topics for all to authenticated
  using (private.is_admin()) with check (private.is_admin());
drop policy if exists oral_questions_admin_all on public.oral_questions;
create policy oral_questions_admin_all on public.oral_questions for all to authenticated
  using (private.is_admin()) with check (private.is_admin());
drop policy if exists oral_options_admin_all on public.oral_question_options;
create policy oral_options_admin_all on public.oral_question_options for all to authenticated
  using (private.is_admin()) with check (private.is_admin());

-- Témakörök a kérdések számával, típusonként. Hozzáférés nélkül üres lista.
create or replace function public.get_oral_topics()
returns jsonb
language plpgsql stable security definer set search_path = ''
as $$
begin
  if (select auth.uid()) is null or not coalesce(private.has_level_access('emelt'), false) then
    return '[]'::jsonb;
  end if;
  return coalesce((
    select jsonb_agg(jsonb_build_object(
      'slug', t.slug,
      'name', t.name,
      'description', t.description,
      'total', (select count(*) from public.oral_questions q where q.topic_id = t.id and q.status = 'published'),
      'kinds', (
        select coalesce(jsonb_object_agg(k.kind, k.n), '{}'::jsonb)
        from (select q.kind, count(*) as n from public.oral_questions q
              where q.topic_id = t.id and q.status = 'published' group by q.kind) k
      )
    ) order by t.sort_order, t.name)
    from public.oral_topics t
    where t.is_active
  ), '[]'::jsonb);
end;
$$;

-- Egy témakör kvíze: kérdések véletlen sorrendben, válaszok helyes jelölés NÉLKÜL.
create or replace function public.get_oral_quiz(p_topic text, p_kinds text[] default null, p_limit int default null)
returns jsonb
language plpgsql stable security definer set search_path = ''
as $$
declare
  v_topic public.oral_topics%rowtype;
begin
  if (select auth.uid()) is null or not coalesce(private.has_level_access('emelt'), false) then
    raise exception 'Nincs hozzáférés a szóbeli kérdésekhez.' using errcode = '42501';
  end if;
  select * into v_topic from public.oral_topics where slug = p_topic and is_active;
  if not found then
    return null;
  end if;
  return jsonb_build_object(
    'topic', jsonb_build_object('slug', v_topic.slug, 'name', v_topic.name, 'description', v_topic.description),
    'questions', coalesce((
      select jsonb_agg(x.q)
      from (
        select jsonb_build_object(
          'id', q.id,
          'kind', q.kind,
          'prompt', q.prompt,
          'hint', q.hint,
          'options', (
            select jsonb_agg(jsonb_build_object('id', o.id, 'text', o.text) order by o.position)
            from public.oral_question_options o where o.question_id = q.id
          )
        ) as q
        from public.oral_questions q
        where q.topic_id = v_topic.id
          and q.status = 'published'
          and (p_kinds is null or q.kind = any(p_kinds))
        order by random()
        limit coalesce(p_limit, 100000)
      ) x
    ), '[]'::jsonb)
  );
end;
$$;

-- Válasz ellenőrzése: megmondja, helyes-e, melyik a helyes válasz, és adja a magyarázatot.
create or replace function public.check_oral_answer(p_question uuid, p_option uuid)
returns jsonb
language plpgsql stable security definer set search_path = ''
as $$
declare
  v_correct uuid;
  v_explanation text;
begin
  if (select auth.uid()) is null or not coalesce(private.has_level_access('emelt'), false) then
    raise exception 'Nincs hozzáférés a szóbeli kérdésekhez.' using errcode = '42501';
  end if;
  select o.id, q.explanation into v_correct, v_explanation
  from public.oral_questions q
  join public.oral_question_options o on o.question_id = q.id and o.is_correct
  where q.id = p_question and q.status = 'published';
  if v_correct is null then
    return null;
  end if;
  if not exists (select 1 from public.oral_question_options where id = p_option and question_id = p_question) then
    return null;
  end if;
  return jsonb_build_object(
    'correct', (p_option = v_correct),
    'correct_option_id', v_correct,
    'explanation', v_explanation
  );
end;
$$;

revoke all on function public.get_oral_topics() from public, anon;
revoke all on function public.get_oral_quiz(text, text[], int) from public, anon;
revoke all on function public.check_oral_answer(uuid, uuid) from public, anon;
grant execute on function public.get_oral_topics() to authenticated;
grant execute on function public.get_oral_quiz(text, text[], int) to authenticated;
grant execute on function public.check_oral_answer(uuid, uuid) to authenticated;
