# Témakörök, csoportos feladatkártyák, Kész vizsgáim, "Utolsó belépés óta új"

Migráció: `supabase/migrations/20261214120000_topic_focus_exam_attempts_visits.sql` (élesítés előtt mentés, `backup_YYYYMMDD` séma).

- `topics.develops`, `topics.checks`: a témakör mit fejleszt / mit ellenőriz. A feladatkártyák ebből dolgoznak (nincs feladatonkénti kitalált leírás).
- `exam_attempts`: beadott vizsgák (user_id, paper_id, earned, max_points, answered_count, total_count, finished_at). RLS: a saját sor olvasható és írható, admin mindent lát. A mentés az `ExamSimulation` beadásakor történik.
- `user_visits` + `touch_visit()`: a 30 percnél régebbi látogatás új belépésnek számít. Az RPC az előző belépés idejét adja vissza (első belépésnél null, ilyenkor nincs "új" szekció). A fejléc hívja meg, az oldalak ugyanazt az értéket kapják.
- Az "új" a `tasks.created_at` / `exam_papers.created_at` alapján számolódik (a `published_at` a legtöbb feladatnál üres).

Oldalak: `/temakorok` és `/temakorok/[slug]` az adatbázis aktív témaköreiből dolgozik. `/feladatok` és a témakör oldal egy kártyára vonja össze a 3/a, 3/b, 3/c részeket (`src/lib/task-groups.ts`). `/vizsgak` kategóriánként, sorszám szerint rendezett, a megoldott feladatsorok a `/kesz-vizsgaim` oldalra kerülnek az eredménnyel. A feladat oldalon megjelenik a közös szöveg (`group_intro`) és a részek közti váltó.
