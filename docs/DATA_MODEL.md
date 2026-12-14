# Adatmodell és döntések

## Fő kapcsolatok

- `auth.users` 1:1 `profiles`
- `profiles` szerepköre: `admin` vagy `user`
- `profiles` 1:N `manual_access_grants` – admin által adott ingyenes kategória-hozzáférések
- `profiles` 1:1 `subscriptions` – Stripe előfizetési és egyszeri vásárlási állapot
- `billing_plans` 1:N `billing_prices`
- `billing_plans.access_levels` – `felveteli`, `kozep`, `emelt`
- `exam_papers` 1:N `tasks`
- `topics` 1:N `tasks`
- `tasks` 1:N `task_parts`
- `tasks` 1:1 `task_answer_keys` (privát megoldókulcs)
- `task_parts` 1:1 `task_part_answer_keys` (privát részmegoldások)
- `tasks` 1:N `task_assets`
- `profiles` 1:N `task_attempts`
- `profiles` 1:N `topic_progress`
- `profiles` 1:N `import_jobs`
- `daily_puzzles` – napi feladvány szintenként (`felveteli`, `kozep`, `emelt`), lásd `docs/DAILY_PUZZLE.md`

Iskolai, osztály-, tanár-, roster- és assignment táblák nem részei az aktív adatmodellnek.

## Szerepkörök

- `admin`: teljes tartalom- és platformkezelés.
- `user`: normál fiók, amely csak megfelelő hozzáférési joggal olvashat fizetős tartalmat.

Az új `user` enumérték a fogyasztói migrációban kerül bevezetésre. A korábbi `student` és `teacher` profilok `user` szerepkörre migrálódnak; a régi enum címkék csak visszamenőleges migrációs kompatibilitás miatt maradhatnak a PostgreSQL enum típusban.

## Ingyenes hozzáférések

A `manual_access_grants` mezői:

- `user_id`: a felhasználói profil.
- `access_level`: `felveteli`, `kozep` vagy `emelt`.
- `access_until`: lejárat; NULL esetén nincs lejárat.
- `granted_by`: a hozzáférést megadó admin profil.
- `reason`: admin megjegyzés.
- `revoked_at`: visszavonás időpontja; NULL esetén aktív rekord.

Egy felhasználó több kategóriára is kaphat ingyenes hozzáférést. A korábbi rekordok megmaradnak audit célra; új azonos kategóriájú grant előtt az admin API visszavonja a korábbit.

## Hozzáférés-ellenőrzés

Egy felhasználó akkor érhet el egy feladatot vagy vizsgasort, ha:
- admin és aktív; vagy
- aktív `user`, és a kapcsolódó vizsgaszinthez érvényes Stripe-előfizetése van; vagy
- aktív `user`, és a kapcsolódó vizsgaszinthez érvényes adminisztrátori ingyenes hozzáférése van.

A feladatok, vizsgasorok, részfeladatok és feladateszközök RLS-en keresztül szűrődnek. A `public_domain` jogállapot önmagában nem jelent ingyenes platform-hozzáférést.

## JSON mezők

A JSONB mezők célja, hogy a feladatok változatos matematikai struktúráit lehessen tárolni anélkül, hogy minden új feladattípushoz sémamódosítás kelljen.

Példa numerikus elvárt válaszra:

```json
{ "value": 20.4, "unit": "cm" }
```

Példa feleletválasztósra:

```json
{ "correct_option_id": "b" }
```

Példa toleranciára:

```json
{ "tolerance": 0.001, "decimal_places": 3 }
```

## Feladatállapotok

- `draft`: admin szerkeszti.
- `review`: ellenőrzésre vár.
- `published`: megfelelő hozzáférés mellett a felhasználó számára elérhető.
- `archived`: nem jelenik meg a feladatbankban.

## Biztonságos válaszkezelés

A privát elvárt válaszok és megoldások külön admin-only táblákban vannak. A kliens nem olvashatja közvetlenül a megoldókulcsokat. A `submit_task_answer` RPC szerveroldalon olvassa a privát kulcsot, ellenőrzi a választ, rögzíti a próbálkozást, és csak az eredményhez szükséges visszajelzést adja vissza.
