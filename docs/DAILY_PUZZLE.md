# Napi feladvány

Az oldalon (`/napi-feladvany` és a főoldal) a bejelentkezett felhasználó azt a napi feladványt látja, amelyik szintre hozzáférése van (előfizetés vagy admin által adott ingyenes hozzáférés). Admin mindhárom szintet látja. Kijelentkezett vagy hozzáférés nélküli látogató nem lát feladványt, csak felhívást.

## Tábla: `public.daily_puzzles`

| Oszlop | Jelentés |
|---|---|
| `puzzle_date` | A feladvány napja, magyar (Europe/Budapest) naptári nap. Szintenként naponta egy sor (`unique (puzzle_date, level)`). |
| `level` | `felveteli`, `kozep` vagy `emelt` (ugyanaz a kód, mint a `billing_plans.access_levels`). |
| `title` | Rövid cím. |
| `statement_md` | A feladat szövege (sima szöveg, a sortörések megmaradnak, HTML nem értelmeződik). |
| `hint_md` | Opcionális segítség, a feladványnál lenyitható. |
| `final_answer` | Opcionális végeredmény, a következő naptól látszik. |
| `solution_md` | Opcionális megoldás, a következő naptól látszik. A `SolutionView` formátumát érti (`## Cím`, számozott lista, `- ` felsorolás, `**félkövér**`). |
| `status` | `draft` vagy `published`. Csak a `published` jelenik meg. |
| `source` | Szabad szöveg, például az automatizmus neve. |

## Szabályok

- A mai napra szóló feladvány megoldás nélkül jelenik meg. A legutóbbi korábbi nap feladványa a megoldásával együtt látszik ("Az előző feladvány").
- A felhasználók a táblát közvetlenül nem olvashatják (RLS: csak admin). A tartalmat a `public.get_daily_puzzles()` függvény adja ki, hozzáférés-ellenőrzéssel. A megoldás emiatt nem szivárog ki a mai nap előtt.
- Az automatizmus service role kulccsal vagy admin fiókkal írhat. Ajánlott az `upsert` a `(puzzle_date, level)` kulcsra, így az újrafuttatás nem duplikál.
- Matematikai tartalmat publikálás előtt ellenőrizni kell. Ha az automatizmus közvetlenül `published` állapotban ír, a helyességet ott kell biztosítani.

## Példa beszúrásra

```sql
insert into public.daily_puzzles (puzzle_date, level, title, statement_md, hint_md, final_answer, solution_md, status, source)
values ('2026-12-14', 'kozep', 'Százalék', 'Egy termék árát 20%-kal megemelték, majd 20%-kal csökkentették. Hány százalékkal változott az ár az eredetihez képest?',
        'Számolj 100 forinttal.', '4%-kal csökkent', E'1. A 100 Ft 120 Ft lesz.\n2. A 120 Ft 20%-os csökkentése után 96 Ft.\n3. Az ár 4%-kal lett alacsonyabb.', 'published', 'automatizmus')
on conflict (puzzle_date, level) do update
  set title = excluded.title, statement_md = excluded.statement_md, hint_md = excluded.hint_md,
      final_answer = excluded.final_answer, solution_md = excluded.solution_md,
      status = excluded.status, source = excluded.source, updated_at = now();
```

## Nincs még

- Válasz beadása és javítás a feladványhoz.
- Admin felület a feladványok szerkesztéséhez (jelenleg csak adatbázison keresztül).
- Streak, ranglista vagy értesítés.

## Automatikus generálás (minden nap 6:00, Europe/Budapest)

- `src/lib/daily-puzzle-generator.ts`: szintenként (`felveteli`, `kozep`, `emelt`) 8, 9 és 10 feladattípus. A típust a napi sorszám forgatja, a paramétereket a dátumból és a szintből képzett mag adja, ezért ugyanarra a napra mindig ugyanaz készül. Minden típus kiszámolja a választ, majd független módon (felsorolás, próbálgatás, numerikus integrálás) ellenőrzi. Eltérésnél hibával leáll, hibás feladvány nem kerül ki.
- `scripts/generate-daily-puzzles.ts`: a három szintre beírja a mai napot `published` állapotban, `source = napi-generator:<típus>`. A már meglévő sort nem írja felül (kézi feltöltés elsőbbséget élvez). `--dry-run` kiírja, `--date` más napot generál, `--force` a 6:00 előtti korlátot kapcsolja ki.
- `.github/workflows/daily-puzzles.yml`: 04:05 és 05:05 UTC-kor indul (téli és nyári idő), a script Budapesten 6:00 előtt nem csinál semmit. Kézzel is indítható (`workflow_dispatch`, opcionális dátummal).
- Szükséges GitHub titkok: `NEXT_PUBLIC_SUPABASE_URL`, `SUPABASE_SERVICE_ROLE_KEY`.
- Teszt: `npm run test:puzzles`.

Korlát: a feladványok sablonosak, a szám- és szövegértékek változnak, a típusok ismétlődnek (felvételi 8, közép 9, emelt 10 típus). Nincs kézi jóváhagyás a publikálás előtt, a helyességet a generátor belső ellenőrzése adja.

## Megőrzés: 30 nap

- A felület a mai feladvány mellett az elmúlt 30 nap feladványait mutatja megoldással ("Korábbi feladványok"). A `get_daily_puzzles()` az `archive` listában adja ki őket.
- A 30 napnál régebbi sorokat a `public.purge_old_daily_puzzles()` törli (csak service role hívhatja). A feltöltő script minden futásnál meghívja. Ha a script egy napig nem fut, a felület akkor sem mutat 30 napnál régebbit.

## Nehézség (2026-12-14)

A típusok többlépéses, a szintnek megfelelő feladatok (felvételi: szöveges és geometriai feladatok, közép: 3-4 lépéses érettségi feladatok, emelt: összetett, 4-5 lépéses feladatok, például szélsőérték-szöveges feladat, két görbe közötti terület, gyökös egyenlet hamis gyökkel, másodfokú trigonometrikus egyenlet). A generátor kikényszeríti a minimális megoldási lépésszámot (felvételi, közép: 3, emelt: 4). A tényleges nehézséget tanár még nem vetette össze hivatalos feladatsorokkal, ezt a kimenetek áttekintésével kell ellenőrizni.

## Éles automatika: Supabase (2026-12-18)

A napi feltöltést a Supabase végzi, külön titok nélkül:
- `supabase/functions/daily-puzzles/`: Edge Function (`verify_jwt = false`), a `daily-puzzle-generator.ts` a `src/lib/daily-puzzle-generator.ts` másolata, a kettőnek egyeznie kell. Generálja a mai és a hiányzó utolsó 2 nap feladványait, törli a 30 napnál régebbieket. Idempotens, meglévő sort nem ír felül, Budapesten 6:00 előtt nem csinál semmit (`?force=1` felülírja).
- `pg_cron`: `daily-puzzles-0405` (04:05 UTC) és `daily-puzzles-0505` (05:05 UTC) hívja a függvényt `pg_net`-tel, így téli és nyári időben is 6:00 után fut.
- Ellenőrzés: `select jobname, schedule, active from cron.job;` és `select * from net._http_response order by id desc limit 5;`.
- Kézi indítás: `select net.http_post(url := 'https://dnpucuyaxivkorhjzhrq.supabase.co/functions/v1/daily-puzzles', headers := '{"Content-Type":"application/json"}'::jsonb, body := '{}'::jsonb);`
- Ha a generátort módosítod, a függvényt újra kell telepíteni (a másolattal együtt).
- A GitHub Actions workflow már csak kézi tartalék, az ütemezése megszűnt (titkok nélkül hibára futott).
