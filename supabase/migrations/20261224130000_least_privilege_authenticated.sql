-- A böngészőből csak az admin tartalomszerkesztő ír, három táblába: exam_papers, tasks, task_answer_keys.
-- A többi táblát szerveroldali kód (service role) vagy security definer függvény írja, ezért ott a közvetlen írási jog felesleges.
revoke insert, update, delete on
  public.admin_audit_log, public.billing_plans, public.billing_prices, public.daily_puzzles,
  public.import_jobs, public.manual_access_grants, public.oral_topics, public.oral_questions,
  public.oral_question_options, public.stripe_webhook_events, public.subscriptions, public.task_assets,
  public.task_attempts, public.task_part_answer_keys, public.task_parts, public.topic_progress,
  public.topics, public.user_visits
from authenticated;

-- Régi, a kódból már nem hívott javítófüggvény.
revoke execute on function public.submit_numeric_answer(uuid, numeric) from public, anon, authenticated;

-- A forrásfájlok tárolója csak PDF-et fogad, legfeljebb 40 MB-ig (ugyanaz a korlát, mint az admin feltöltőben).
update storage.buckets set file_size_limit = 41943040, allowed_mime_types = array['application/pdf'] where id = 'exam-source-files';
