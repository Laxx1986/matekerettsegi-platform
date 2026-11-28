# Adatmodell és döntések

## Fő kapcsolatok

- `auth.users` 1:1 `profiles`
- `topics` önmagára hivatkozó hierarchia (`parent_id`)
- `exam_papers` 1:N `tasks`
- `topics` 1:N `tasks`
- `tasks` 1:N `task_parts`
- `tasks` 1:1 `task_answer_keys` (privát megoldókulcs)
- `task_parts` 1:1 `task_part_answer_keys` (privát részmegoldások)
- `tasks` 1:N `task_assets`
- `profiles` 1:N `task_attempts`
- `tasks` 1:N `task_attempts`
- `profiles` 1:N `topic_progress`
- `profiles` 1:1 `subscriptions`
- `profiles` 1:N `import_jobs`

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

A JSONB rugalmas, de a beküldött tartalmat alkalmazásoldali sémával (pl. Zod) validálni kell. A JSON önmagában nem helyettesíti a típusellenőrzést.

## Feladatállapotok

- `draft`: admin szerkeszti.
- `review`: ellenőrzésre vár.
- `published`: tanuló számára elérhető.
- `archived`: nem jelenik meg a feladatbankban.

## Importállapotok

- `uploaded`
- `processing`
- `needs_review`
- `completed`
- `failed`

## Biztonságos válaszkezelés

A teljes `tasks.expected_answer` és `tasks.grading_config` mezőt nem szabad tanulói kliensnek kiadni. A `tasks` és `task_parts` táblák csak a tanuló számára megjeleníthető tartalmat tárolják. Az elvárt válaszok, toleranciák és megoldások külön admin-only táblákban vannak. A `submit_numeric_answer` RPC szerveroldalon olvassa a privát kulcsot, és a tanuló csak az eredményt kapja vissza. A frontend bekötése még nem része ennek a csomagnak.
