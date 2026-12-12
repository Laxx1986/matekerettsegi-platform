-- A beadás után a megoldókulcs szövege (solution_md) helyes válasznál is visszajön,
-- így a diák a levezetést és a magyarázatot mindig látja a próbálkozása után.
-- A megoldás továbbra is csak beadott válasz után, szerveroldalon kerül ki.
do $$
declare v_def text;
begin
  v_def := pg_get_functiondef('public.submit_task_answer(uuid,jsonb)'::regprocedure);
  if position('''sample_solution'', v_key.solution_md' in v_def) > 0 then
    return; -- már alkalmazva
  end if;
  if position('''sample_solution'', case when v_manual or v_correct is false then v_key.solution_md else null end' in v_def) = 0 then
    raise exception 'submit_task_answer: a várt sample_solution sor nem található, kézi ellenőrzés kell';
  end if;
  v_def := replace(v_def,
    '''sample_solution'', case when v_manual or v_correct is false then v_key.solution_md else null end',
    '''sample_solution'', v_key.solution_md');
  execute v_def;
end $$;
