-- Adatvezérelt beszámítási szabály a vizsgasorokhoz (additív, visszafelé kompatibilis).
-- Ez a migráció már alkalmazva van az éles adatbázison (verzió: 20261212195820,
-- név: add_exam_scoring_rules). Újrafuttatni nem kell, de idempotens.
-- A szabály nélküli vizsgasorok (pl. 8. osztályos felvételi) változatlanul működnek.
alter table public.exam_papers add column if not exists scoring_rules jsonb;

alter table public.exam_papers drop constraint if exists exam_papers_scoring_rules_object_check;
alter table public.exam_papers add constraint exam_papers_scoring_rules_object_check
  check (scoring_rules is null or jsonb_typeof(scoring_rules) = 'object');

comment on column public.exam_papers.scoring_rules is
  'Beszámítási szabály. Példa: {"official_max":100,"choice_groups":[{"id":"II.B","label":"II. rész B","groups":["16","17","18"],"count":2}]}. A groups a task_number "/" előtti része. Ha a diák nem jelöli a kihagyott feladatot, a groups lista utolsó eleme marad ki (hivatalos vizsgaleírás).';

-- Középszint: II. rész B, 3 feladatból 2 értékelhető, hivatalos maximum 100 pont.
update public.exam_papers
set scoring_rules = '{"official_max":100,"choice_groups":[{"id":"II.B","label":"II. rész B","groups":["16","17","18"],"count":2}]}'::jsonb
where exam_type = 'erettsegi' and level = 'kozep' and scoring_rules is null;

-- Emelt szint: II. rész, 5 feladatból 4 értékelhető, hivatalos maximum 115 pont.
update public.exam_papers
set scoring_rules = '{"official_max":115,"choice_groups":[{"id":"II","label":"II. rész","groups":["5","6","7","8","9"],"count":4}]}'::jsonb
where exam_type = 'erettsegi' and level = 'emelt' and scoring_rules is null;
