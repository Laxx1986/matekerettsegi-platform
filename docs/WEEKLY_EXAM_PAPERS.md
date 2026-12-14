# Heti feladatsor-automatizmus és levezetések

Ez a dokumentum az ütemezett (Claude által futtatott) heti feladatsor-készítés és a levezetések pótlásának szabályait rögzíti. A napi feladványra (`daily_puzzles`) nem vonatkozik.

## 1. Heti feladatsor (péntek 20:00, Europe/Budapest)

Minden pénteken szintenként egy új, AI-generált mintafeladatsor készül: középszint, emelt szint, felvételi. Nem hivatalos feladatsor, a szerkezet a hivatalos vizsgaleíráshoz igazodik, szöveget nem vesz át.

### Szerkezet (a meglévő sorozatokkal azonos)

| Szint | `exam_type` / `level` | Főfeladatok | Nyers pont | Hivatalos max | `scoring_rules` |
|---|---|---|---|---|---|
| Középszint | `erettsegi` / `kozep` | 1-18 (I. rész 1-12, 30 pont; II. rész 13-18, 70 pont) | 117 | 100 | `{"official_max":100,"choice_groups":[{"id":"II.B","count":2,"label":"II. rész B","groups":["16","17","18"]}]}` |
| Emelt | `erettsegi` / `emelt` | 1-9 (I. rész 1-4, 51 pont; II. rész 5-9, egyenként 16 pont) | 131 | 115 | `{"official_max":115,"choice_groups":[{"id":"II","count":4,"label":"II. rész","groups":["5","6","7","8","9"]}]}` |
| Felvételi | `kozepiskolai_felveteli` / `null` | 1-10 | 50 | 50 | `null` (pontbeosztás főfeladatonként 4,4,4,5,5,5,6,5,6,6) |

A címek: `Matematika középszint · Mintafeladatsor N`, `Matematika emelt szint · Mintafeladatsor N`, `Központi felvételi – matematika, 9. évfolyam · Mintafeladatsor N`, ahol N a szinten meglévő legnagyobb sorszám + 1.

### Rekordok

- `exam_papers`: `year` az aktuális év, `session = 'egyeb'`, `rights_notes` a meglévő mintafeladatsorok szövegével (saját készítésű, nem hivatalos), `status = 'published'` csak az ellenőrzés után. Amíg a `rights_status` oszlop létezik, az értéke `licensed` (a publikálási védelem miatt). Ha az oszlop megszűnt, nem kell.
- `tasks`: `paper_id`, `topic_id` (a `topics` tábla slugja alapján), `task_number` (`3`, vagy `3/a`, `3/b`), `title` (a főfeladat címe, alfeladatonként azonos), `statement_md`, `statement_json` (`group_title`, `group_intro`, `exam_instructions`, ahol kell `visual_svg`/`visual_alt`), `answer_type` (`numeric`, `text`, `multiple_choice`), `max_points`, `difficulty` 1-5, `source_reference = 'claude-minta-heti'`, `is_demo = false`.
- `task_answer_keys`: `expected_answer`, `grading_config`, `solution_md`.
  - Számérték: `{"value": 3}`, szükség esetén `"accepted_values": [...]`, kerekítésnél `grading_config.tolerance`.
  - Lista: `answer_type = 'text'`, `expected_answer = {"values": ["4"]}`, `grading_config = {"mode":"list","ordered":false}`.
  - A meglévő sorokat érdemes mintának nézni (`select ... where source_reference like 'claude-minta%'`).

### Minőségi szabályok

1. Minden végeredményt a feladat szövegéből függetlenül kell kiszámolni (Python, sympy, felsorolás), és össze kell vetni a megoldókulccsal. Eltérésnél a feladatsor nem publikálható.
2. Nem ismétlődhet meglévő feladat szövege vagy ugyanazok a számok.
3. A témakörök a szint tananyagához illeszkedjenek, a nehézség a meglévő sorozatokéhoz hasonló. Emelten a feladatok összetettebbek (több lépés, bizonyítás nincs, a válasz mindig beadható számérték vagy lista).
4. Beadás előtt: a pontösszeg (117, 131, 50), a feladatszám és a `scoring_rules` megegyezik a mintával.
5. Publikálás sorrendje: `exam_papers` (`published`), majd a `tasks` sorai (`published`, `published_at = now()`).
6. Hiba esetén a feladatsor `draft` marad, és a futás hibát jelent.

## 2. Levezetés minden feladathoz

A `task_answer_keys.solution_md` formátuma (a `SolutionView` érti):

```
**Végeredmény:** <végeredmény egységgel>

## Lépésről lépésre
1. ...
2. ...

## Miért így?
<magyarázat: miért ez a módszer, mi az elv>

## Figyelj!
<tipikus hiba, opcionális>
```

Szabályok:
- Mindig magyarul, tegező vagy személytelen hangnemben, rövid lépésekkel. Nincs HTML, nincs hosszú kötőjel.
- Minden lépés számolható és ellenőrizhető legyen, a végeredmény egyezzen a megoldókulccsal (`expected_answer`), kerekítés a feladat szerint.
- A közbülső számokat is ellenőrizni kell (Python), nem elég a végeredmény.
- Több alfeladatnál (a, b, c) alfeladatonként külön levezetés, de ha egy közös előszámítás kell, az is szerepeljen az alfeladatban, hogy önmagában érthető legyen.
- Nem hivatalos megoldás: a szöveg ne állítsa magáról, hogy hivatalos javítókulcs.
- A napi feladványok (`daily_puzzles`) kimaradnak.

### Pótlás a meglévő sorozatokra

A 7. mintafeladatsor mindhárom szinten kész (126 feladat). A többi sorozat sorozatonként pótolandó. Mielőtt egy sorozat levezetései felülírják a régieket:
- mentés a `backup_YYYYMMDD` sémába (`task_answer_keys_solutions_<szint>_<sorozat>`),
- felülírás csak ott, ahol a `solution_md` nem tartalmazza a `## Lépésről lépésre` címet (kész levezetést nem írunk felül),
- a futás végén ellenőrzés: hány feladat kapott levezetést, és a végeredmény sora egyezik a `expected_answer` értékével.

## 3. Vizsga közbeni megnyitás

A vizsgaszimulációban minden alfeladatnál van "Elakadtam: megoldás megnyitása" gomb. A szöveget a `public.get_task_solution(p_task_id uuid)` függvény adja (bejelentkezett, aktív profil, publikált feladat, érvényes hozzáférés kell). A pontozást a megnyitás nem módosítja. A középszint I. részében a II. rész kezdete után (zárolt rész) a gomb nem látszik.
