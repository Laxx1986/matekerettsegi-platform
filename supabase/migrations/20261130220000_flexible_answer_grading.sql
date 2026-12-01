-- Rugalmasabb automatikus javítás (visszafelé kompatibilis):
--  * numeric: elfogad tört (3/4), szóközös ezres tagolás (21 120), unicode mínusz, záró % vagy ° jel;
--    expected_answer.accepted_values: további elfogadott értékek; grading_config.tolerance változatlan.
--    Érvénytelen számformátum hiba helyett "nem megfelelő" választ ad (nem akasztja meg a vizsgabeadást).
--  * text: whitespace-független összevetés; expected_answer.accepted: további elfogadott alakok;
--    grading_config.mode = 'list' + expected_answer.values: pontosvesszővel elválasztott lista
--    (grading_config.ordered = true esetén sorrendhelyesen), elemenként szám- vagy szövegösszevetés.

create or replace function private.parse_hu_number(p_raw text)
returns numeric
language plpgsql immutable set search_path = ''
as $$
declare
  v text;
  v_num numeric;
  v_den numeric;
begin
  if p_raw is null then return null; end if;
  v := regexp_replace(p_raw, '[\s   ]', '', 'g');
  v := replace(replace(v, '−', '-'), '–', '-');
  v := replace(v, ',', '.');
  v := regexp_replace(v, '(%|°)$', '');
  if v ~ '^[+-]?[0-9]+([.][0-9]+)?$' then
    return v::numeric;
  elsif v ~ '^[+-]?[0-9]+([.][0-9]+)?/[0-9]+([.][0-9]+)?$' then
    v_num := split_part(v, '/', 1)::numeric;
    v_den := split_part(v, '/', 2)::numeric;
    if v_den = 0 then return null; end if;
    return v_num / v_den;
  end if;
  return null;
end;
$$;

create or replace function private.norm_answer_text(p_raw text)
returns text
language sql immutable set search_path = ''
as $$
  select lower(
    replace(replace(replace(
      regexp_replace(coalesce(p_raw, ''), '[\s   ]', '', 'g'),
    '−', '-'), '–', '-'), ',', '.')
  );
$$;

-- Egy elem összevetése: ha mindkettő szám, tűréssel; különben normalizált szövegként.
create or replace function private.answer_item_matches(p_input text, p_expected text, p_tolerance numeric)
returns boolean
language plpgsql immutable set search_path = ''
as $$
declare
  a numeric := private.parse_hu_number(p_input);
  b numeric := private.parse_hu_number(p_expected);
begin
  if a is not null and b is not null then
    return abs(a - b) <= coalesce(p_tolerance, 0);
  end if;
  return private.norm_answer_text(p_input) = private.norm_answer_text(p_expected);
end;
$$;

create or replace function private.grade_list_answer(p_input text, p_expected jsonb, p_ordered boolean, p_tolerance numeric)
returns boolean
language plpgsql immutable set search_path = ''
as $$
declare
  v_items text[];
  v_exp text[];
  v_used boolean[];
  i int;
  j int;
  v_hit boolean;
begin
  if p_expected is null or jsonb_typeof(p_expected) <> 'array' then return false; end if;
  select array_agg(x order by ord) into v_exp
  from jsonb_array_elements_text(p_expected) with ordinality as e(x, ord);
  -- zárójelek, kapcsos zárójelek elhagyása, pontosvessző az elválasztó
  select array_agg(trim(x)) into v_items
  from unnest(string_to_array(regexp_replace(coalesce(p_input, ''), '[(){}\[\]]', '', 'g'), ';')) as x
  where trim(x) <> '';
  if v_items is null or v_exp is null or cardinality(v_items) <> cardinality(v_exp) then return false; end if;
  if p_ordered then
    for i in 1..cardinality(v_exp) loop
      if not private.answer_item_matches(v_items[i], v_exp[i], p_tolerance) then return false; end if;
    end loop;
    return true;
  end if;
  v_used := array_fill(false, array[cardinality(v_exp)]);
  for i in 1..cardinality(v_items) loop
    v_hit := false;
    for j in 1..cardinality(v_exp) loop
      if not v_used[j] and private.answer_item_matches(v_items[i], v_exp[j], p_tolerance) then
        v_used[j] := true; v_hit := true; exit;
      end if;
    end loop;
    if not v_hit then return false; end if;
  end loop;
  return true;
end;
$$;

revoke all on function private.parse_hu_number(text) from public, anon, authenticated;
revoke all on function private.norm_answer_text(text) from public, anon, authenticated;
revoke all on function private.answer_item_matches(text, text, numeric) from public, anon, authenticated;
revoke all on function private.grade_list_answer(text, jsonb, boolean, numeric) from public, anon, authenticated;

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
  v_input_num numeric;
  v_tolerance numeric := 0;
  v_correct boolean;
  v_manual boolean := false;
  v_invalid boolean := false;
  v_attempt_id uuid;
  v_awarded numeric := 0;
  v_feedback text;
  v_alt jsonb;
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

  v_tolerance := coalesce(nullif(v_key.grading_config ->> 'tolerance', '')::numeric, 0);

  if v_task.answer_type = 'numeric' then
    v_input := coalesce(p_answer ->> 'value', '');
    v_input_num := private.parse_hu_number(v_input);
    v_expected := v_key.expected_answer ->> 'value';
    if v_expected is null then raise exception 'Numeric answer key is invalid'; end if;
    if v_input_num is null then
      v_invalid := true;
      v_correct := false;
    else
      v_correct := abs(v_input_num - private.parse_hu_number(v_expected)) <= v_tolerance;
      if not v_correct and jsonb_typeof(v_key.expected_answer -> 'accepted_values') = 'array' then
        for v_alt in select * from jsonb_array_elements(v_key.expected_answer -> 'accepted_values') loop
          if abs(v_input_num - private.parse_hu_number(v_alt #>> '{}')) <= v_tolerance then
            v_correct := true; exit;
          end if;
        end loop;
      end if;
    end if;
  elsif v_task.answer_type = 'text' then
    v_input := coalesce(p_answer ->> 'value', '');
    if v_key.grading_config ->> 'mode' = 'list' then
      v_correct := private.grade_list_answer(
        v_input, v_key.expected_answer -> 'values',
        coalesce((v_key.grading_config ->> 'ordered')::boolean, false), v_tolerance);
    else
      v_correct := private.norm_answer_text(v_input) = private.norm_answer_text(v_key.expected_answer ->> 'value');
      if not v_correct and jsonb_typeof(v_key.expected_answer -> 'accepted') = 'array' then
        select exists (
          select 1 from jsonb_array_elements_text(v_key.expected_answer -> 'accepted') a(x)
          where private.norm_answer_text(a.x) = private.norm_answer_text(v_input)
        ) into v_correct;
      end if;
    end if;
  elsif v_task.answer_type = 'multiple_choice' then
    v_input := trim(coalesce(p_answer ->> 'option_id', p_answer ->> 'value', ''));
    v_expected := trim(coalesce(v_key.expected_answer ->> 'correct_option_id', ''));
    v_correct := upper(v_input) = upper(v_expected);
  else
    v_manual := true;
    v_correct := null;
  end if;

  if v_correct is true then v_awarded := v_task.max_points; end if;
  v_feedback := case
    when v_manual then 'A válasz kézi ellenőrzést igényel.'
    when v_correct then 'Helyes válasz.'
    when v_invalid then 'A választ nem sikerült számként értelmezni (például: 12, 0,25 vagy 3/4). Tekintsd meg a mintamegoldást.'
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
