# MatekÉrettségi – platformalap

Magyar matematika gyakorlóplatform, amely előkészítve támogatja:
- közép- és emelt szintű matematikaérettségit;
- 8. osztályos középiskolai központi matematika-felvételit;
- admin által létrehozott ingyenes tanári fiókokat;
- tanári osztálykezelést, tanulói meghívást, jelszó-visszaállítást és feladatkiosztást;
- PDF- vagy weboldal-források import queue-ba rögzítését;
- Stripe Checkout, subscription webhook, Customer Portal és admin oldali árazás alapjait.

## Állapot röviden

**A Supabase adatbázis-bővítés a távoli MatekÉrettségi projekten telepítve van.** A helyi migrációfájlok verzióazonosítója összehangolva a Supabase migrációs előzményekkel.

Az admin és tanári felületek, valamint a védett API útvonalak starter szinten implementálva vannak. PDF-ből és nyilvános weboldalról szövegkinyerés, OpenAI Structured Outputs alapú draft feladatgenerálás, tanulói kiosztott feladatlista és DB-alapú feladatmegoldó oldal is elkészült. A generált feladatok csak draft állapotban jönnek létre, az admin ellenőrzi őket. Magyar+angol Tesseract OCR fallback a kevés kinyerhető szöveget tartalmazó PDF-oldalakon (max. 25 oldal/feldolgozás) működik; a heurisztikus felismerés admin ellenőrzést igényel. Tanári részletes pontozó/eredmény képernyők és a teljes előfizetéses hozzáférésgating további fejlesztési fázis.

Stripe-kulcsok hiányában a fizetési végpontok biztonságosan konfigurációs hibát adnak, és nem indítanak tranzakciót.

## Követelmények
- Node.js 20.16+ (or Node.js 22.3+)
- npm 10+

## Helyi indítás

```bash
npm install
npm run dev
```

Nyisd meg: http://localhost:3000

A `.env.local` tartalmazza a projekt Supabase URL-jét és publishable key-jét. A szerveroldali kulcsok kitöltése szükséges a védett admin API-khoz:

```env
SUPABASE_SERVICE_ROLE_KEY=  # csak szerveroldalon, titokként tárolva
STRIPE_SECRET_KEY=          # Stripe tesztkulcs, sk_test_...
STRIPE_WEBHOOK_SECRET=      # webhook signing secret, whsec_...
NEXT_PUBLIC_APP_URL=http://localhost:3000
```

A `SUPABASE_SERVICE_ROLE_KEY` és `STRIPE_SECRET_KEY` értékeket soha ne tedd `NEXT_PUBLIC_` változóba, Gitbe vagy böngészőoldali kódba.

## Supabase

A részletes projektbeállítás és migrációs állapot a [`docs/SUPABASE_SETUP.md`](docs/SUPABASE_SETUP.md) fájlban található. Dashboard: https://supabase.com/dashboard/project/dnpucuyaxivkorhjzhrq

A jelenlegi schema migrációk:
- `20261107135559_initial_matekerettsegi_schema.sql`
- `20261107135641_harden_rls_function_grants.sql`
- `20261107135732_index_foreign_keys_for_performance.sql`
- `20261107140407_add_teacher_role_exam_session_value.sql`
- `20261107140425_secondary_school_entrance_classroom_stripe_ready.sql`
- `20261107141034_profile_column_privileges_and_roster_integrity.sql`
- `20261107141254_move_rls_helpers_private_merge_roster_policies_and_fk_indexes.sql`
- `20261107141433_secure_task_answer_rpc_with_solution_feedback.sql`
- `20261107141517_validate_assignment_membership_in_task_answer_rpc.sql`
- `20261107141824_enforce_active_accounts_in_rls_and_answer_rpcs.sql`
- `20261107142220_seed_entrance_exam_math_topics.sql`
- `20261107142252_add_solution_source_url_to_exam_papers.sql`
- `20261107142414_guard_publication_by_content_rights_and_paper_status.sql`
- `20261107142558_track_ai_parse_completion_on_import_jobs.sql`
- `20261107143427_enforce_subscription_and_assignment_content_entitlements.sql`
- `20261107143521_restrict_entitlements_to_active_student_profiles.sql`

## Első admin felhasználó

Regisztrálj a `/belepes` oldalon, majd Supabase SQL Editorban állítsd be a saját felhasználódat admin szerepkörre (email cserélendő):

```sql
update public.profiles
set role = 'admin', updated_at = now()
where email = 'sajat@email.hu';
```

A szerepkör adminisztrálása SQL Editorból vagy védett szerveroldali útvonalon történjen, ne a böngészőből.

## Fő útvonalak
- `/admin` – admin overview, tanári meghívók, PDF/web import queue
- `/admin/felhasznalok` – user activity, teacher class-limit/expiry, aktiválás/letiltás
- `/admin/osztalyok` – globális osztály- és roster nézet
- `/admin/importok` – kinyert szöveg review és heurisztikus feladatsor-váz
- `/admin/tartalom` – feladatsor- és feladat létrehozás, AI draftgenerálás, szerkesztés és publikálás
- `/admin/arak` – Stripe csomagok és árak adminisztrálása
- `/elofizetes` – vásárlói csomagkatalógus, Stripe Checkout és előfizetés állapot
- `/tanar` – osztályok, diákmeghívók, jelszó-reset és kiosztás
- `/jelszo-csere` – ideiglenes jelszó első belépéskori módosítása

## Stripe tesztelés

A Stripe végpontok és webhook alap implementáció a [`docs/PLATFORM_EXPANSION.md`](docs/PLATFORM_EXPANSION.md) leírásban szerepel. Tesztkulcsokat használj először; az admin oldalon létrehozott ár a Stripe Product/Price objektumokhoz kapcsolódik. A fizetési jogosultságot webhookból kell frissíteni, a success URL önmagában nem igazol fizetést.

## Biztonság / jogi megjegyzés
- RLS a tartalom-, roster-, assignment-, subscription- és ár táblákon aktív.
- A tanulói kliens nem olvashatja a megoldókulcs táblákat.
- A tanár csak saját osztályai és azok tanulói fölött rendelkezik.
- Admin API route-ok szerveroldalon ellenőrzik a role-t, a service-role kulcs csak server runtime-ban használatos.
- Hivatalos feladatlapok, megoldókulcsok és webes források kereskedelmi felhasználási jogait publikálás előtt ellenőrizni kell.

## Ellenőrzés

A fejlesztői környezetben telepítés után futtasd:

```bash
npm run typecheck
npm run lint
npm run build
```

A jelen munkamenetben a csomagok registry letöltése időtúllépéssel leállt, ezért dependency-installed build és typecheck még nem futott végig. A TypeScript fájlok szintaktikai transpile-ellenőrzése sikeres volt.

## Középiskolai felvételi + tanári/admin + Stripe előkészítés

A Supabase sémája kiegészült a 8. osztályos középiskolai felvételi vizsgatípussal, tantárgymezőkkel, tanári szerepkörrel, osztályokkal, osztálytagságokkal, feladatkiosztásokkal, verziózott HUF billing árakkal és Stripe webhook esemény naplóval. Lásd `docs/PLATFORM_EXPANSION.md`.

A webes projekt admin route-okkal tartalmazza a tanári meghívást, admin statisztikákat, felhasználó- és osztályáttekintést, PDF/web forrás import queue-t, feladat/feladatsor admin oldalt, Stripe Checkout/Customer Portal/webhook route-okat és admin árverzió létrehozást. Szerveroldali Supabase Service Role és Stripe titkos kulcsok a `.env.example`-ben dokumentáltak; azokat csak a biztonságos deploy környezetbe kell beállítani.

**Aktuális határ:** PDF/web szövegkinyerés, OCR fallback, OpenAI draftfeladat-generálás, admin review, DB-alapú tanulói feladatmegoldás, Stripe Checkout/webhook és DB-s előfizetéses tartalomvédelem kódszinten előkészítve. A teljes csomag csak a Supabase service-role, OpenAI és Stripe szerveroldali titkok konfigurálása után használható end-to-end. A teljes tanulói navigáció és a tanári részletes pontozó/eredmény képernyők további fejlesztési feladatok.

## Admini feladatsor-próba és teljes PDF OCR

- Admin dashboard: `/admin/teszt` (a dashboardról nyitható a 2026. január 24-i, 8. évfolyamos felvételi próba).
- A próbafelület admin jogosultságú API-n keresztül olvassa a draft feladatokat és a privát megoldókulcsot; tanulói próbálkozást nem ment.
- PDF import esetén a szövegréteg kinyerése mellett magyar+angol OCR fut a PDF összes oldalán (200 oldalas safety limit; a rendszer jelzi, ha a limit miatt csonkolás történt). Az OCR-átiratot admin review szövegként tárolja.
- A 2026-os felvételi tesztanyag Supabase-ben 30 részfeladatként, 50 összponttal van rögzítve; a feladatsor draft és a jogállás unverified, ezért nem publikálható automatikusan.
- A helyi futtatáshoz szükséges a `SUPABASE_SERVICE_ROLE_KEY` szerveroldali beállítása. Ne kerüljön frontendbe vagy gitbe. Az OpenAI automatikus draftfeladat-generálásához `OPENAI_API_KEY` szükséges.
- A tesztforrások a `docs/sources/` mappában találhatók (a feladatlap PDF, javítási útmutató PDF és a 17 oldalas magyar+angol OCR nyers szöveg). Ezeket az admin PDF import felületén lehet a privát Storage-ba feltölteni és feldolgozni.


## Vizsgaszimuláció (tanulói felület)

- `/vizsgak` lists published exam papers visible under Supabase RLS.
- `/vizsgak/[id]` opens the full timed exam workflow.
- Mathematics middle level: 180 minutes total; first part is timed for 45 minutes, then the remaining 135 minutes. The implementation assumes tasks numbered 1–12 belong to Part I and 13+ to Part II; Part I answers are locked after 45 minutes.
- Mathematics advanced level: 240 minutes total, freely distributable across tasks.
- Student answers, timer start and navigation are autosaved in browser local storage during the session. On submission or timeout, answered tasks are submitted through the secured `submit_task_answer` RPC; manual-review items remain marked as pending.
- Published papers/tasks only are shown. A student must be authenticated to submit answers.
