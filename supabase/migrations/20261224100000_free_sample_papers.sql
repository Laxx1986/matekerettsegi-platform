-- Ingyenes mintafeladatsorok: szintenként 3 feladat, előfizetés nélkül elérhető bejelentkezett felhasználónak, időkorlát nélkül.
-- A meglévő feladatsorokat, feladatokat és megoldókulcsokat nem módosítja, csak új sorokat hoz létre.
-- A tartalom AI-generált, nem hivatalos. A megoldásokat Pythonban ellenőriztük.

alter table public.exam_papers add column if not exists is_free_sample boolean not null default false;
comment on column public.exam_papers.is_free_sample is
  'Ingyenes mintafeladatsor: bejelentkezett, aktív felhasználónak előfizetés nélkül is elérhető, a vizsgaszimulációban nincs időkorlát.';

create or replace function private.has_free_sample_access()
returns boolean language sql stable security definer set search_path to '' as $$
  select exists (
    select 1 from public.profiles u
    where u.id = (select auth.uid()) and u.role = 'user'::public.app_role and u.is_active
  );
$$;
revoke all on function private.has_free_sample_access() from public, anon;

create or replace function private.can_access_exam_paper(p_paper_id uuid)
returns boolean language sql stable security definer set search_path to '' as $$
  select exists (
    select 1 from public.exam_papers ep
    where ep.id = p_paper_id
      and (private.is_admin()
        or (ep.status = 'published'
          and (private.has_exam_access(ep.exam_type, coalesce(ep.level::text, ''))
            or (ep.is_free_sample and private.has_free_sample_access()))))
  );
$$;

create or replace function private.can_access_task(p_task_id uuid)
returns boolean language sql stable security definer set search_path to '' as $$
  select exists (
    select 1 from public.tasks t
    where t.id = p_task_id
      and (private.is_admin()
        or (t.status = 'published' and t.paper_id is not null
          and exists (select 1 from public.exam_papers ep
            where ep.id = t.paper_id
              and (private.has_exam_access(ep.exam_type, coalesce(ep.level::text, ''))
                or (ep.is_free_sample and private.has_free_sample_access())))))
  );
$$;

do $seed$
declare pid uuid; j jsonb;
begin
  if not exists (select 1 from public.exam_papers where title = 'Központi felvételi – matematika, 9. évfolyam · Ingyenes minta (3 feladat)') then
    j := $json${"year": 2026, "session": "egyeb", "level": null, "exam_type": "kozepiskolai_felveteli", "title": "Központi felvételi – matematika, 9. évfolyam · Ingyenes minta (3 feladat)", "note": "Ingyenes mintafeladatsor, AI-generált, nem hivatalos feladatsor.", "tag": "Ingyenes minta, felvételi", "instr": "Ingyenes minta: 3 feladat, összesen 11 pont. Nincs időkorlát, annyi időt szánhatsz rá, amennyit szeretnél. A beadás után látod, melyik válaszod volt helyes.", "groups": [{"topic": "szazalek", "t": "Kétszeri árcsökkentés", "i": "", "rows": [["1", "Egy kerékpár eredeti ára 50 000 Ft. Először 20%-kal csökkentették az árát, majd az akciós árat még további 10%-kal leszállították. Hány forintba kerül most a kerékpár?", "numeric", 3, 2, {"value": 36000}, {}, "**Végeredmény:** 36 000 Ft\n\n## Lépésről lépésre\n1. Az első csökkentés után az ár az eredeti 80%-a: 50 000 · 0,8 = 40 000 Ft.\n2. A második csökkentés után az ár az akciós ár 90%-a: 40 000 · 0,9 = 36 000 Ft.\n3. A két csökkentés együtt nem 30%, hanem 28% (50 000 → 36 000), mert a második csökkentés már az akciós árból számolódik."]]}, {"topic": "geometria", "t": "Akvárium", "i": "", "rows": [["2", "Egy téglatest alakú akvárium belső méretei: az alapja 40 cm × 25 cm, a magassága 30 cm. Hány liter víz van benne, ha a magasságának 80%-áig van megtöltve? (1 liter = 1000 cm³)", "numeric", 4, 3, {"value": 24}, {}, "**Végeredmény:** 24 liter\n\n## Lépésről lépésre\n1. A teljes térfogat: 40 · 25 · 30 = 30 000 cm³, ez 30 liter.\n2. A víz a magasság 80%-áig ér, ezért a térfogat is 80%-a: 30 · 0,8 = 24 liter."]]}, {"topic": "szoveges_feladatok", "t": "Matricák", "i": "", "rows": [["3", "Három testvér összesen 68 matricát gyűjtött. Bori kétszer annyit gyűjtött, mint Csaba, Dani pedig 8-cal többet, mint Csaba. Hány matricája van Borinak?", "numeric", 4, 3, {"value": 30}, {}, "**Végeredmény:** 30 matrica\n\n## Lépésről lépésre\n1. Legyen Csaba matricáinak száma x. Ekkor Boriénak 2x, Daniénak x + 8.\n2. Az összegük: x + 2x + (x + 8) = 68, azaz 4x + 8 = 68.\n3. Ebből 4x = 60, tehát x = 15.\n4. Bori matricái: 2 · 15 = 30. Ellenőrzés: 15 + 30 + 23 = 68."]]}]}$json$::jsonb;
    pid := private.load_minta_paper(j);
    update public.exam_papers set status = 'published', is_free_sample = true where id = pid;
    update public.tasks set status = 'published', published_at = now() where paper_id = pid;
  end if;
  if not exists (select 1 from public.exam_papers where title = 'Matematika középszint · Ingyenes minta (3 feladat)') then
    j := $json${"year": 2026, "session": "egyeb", "level": "kozep", "exam_type": "erettsegi", "title": "Matematika középszint · Ingyenes minta (3 feladat)", "note": "Ingyenes mintafeladatsor, AI-generált, nem hivatalos feladatsor.", "tag": "Ingyenes minta, középszint", "instr": "Ingyenes minta: 3 feladat, összesen 17 pont. Nincs időkorlát, annyi időt szánhatsz rá, amennyit szeretnél. Minden feladat beleszámít. A beadás után látod, melyik válaszod volt helyes.", "groups": [{"topic": "egyenletek", "t": "Egyenletek", "i": "Oldja meg az alábbi egyenleteket a valós számok halmazán!", "rows": [["1/a", "Oldja meg az x² − 5x + 6 = 0 egyenletet! Adja meg az összes megoldást! (Az értékeket pontosvesszővel válassza el!)", "text", 2, 2, {"values": ["2", "3"]}, {"mode": "list", "ordered": false}, "**Végeredmény:** x = 2 és x = 3\n\n## Lépésről lépésre\n1. A másodfokú egyenlet megoldóképlete: x₁,₂ = (5 ± √(25 − 24)) / 2 = (5 ± 1) / 2.\n2. Innen x₁ = 3 és x₂ = 2.\n3. Ellenőrzés szorzattal: x² − 5x + 6 = (x − 2)(x − 3)."], ["1/b", "Oldja meg a (2x − 1) / 3 = (x + 4) / 2 egyenletet! Adja meg x értékét!", "numeric", 3, 2, {"value": 14}, {}, "**Végeredmény:** x = 14\n\n## Lépésről lépésre\n1. Szorozza meg az egyenlet mindkét oldalát 6-tal: 2 · (2x − 1) = 3 · (x + 4).\n2. Bontsa fel a zárójeleket: 4x − 2 = 3x + 12.\n3. Rendezze: x = 14.\n4. Ellenőrzés: (28 − 1) / 3 = 9 és (14 + 4) / 2 = 9."]]}, {"topic": "geometria", "t": "Háromszög", "i": "Egy háromszög két oldala 6 cm és 10 cm hosszú, a két oldal által közbezárt szög 60°.", "rows": [["2/a", "Mekkora a háromszög területe? Két tizedesjegyre kerekítve adja meg (cm²)!", "numeric", 3, 2, {"value": 25.98}, {"tolerance": 0.01}, "**Végeredmény:** ≈ 25,98 cm²\n\n## Lépésről lépésre\n1. A terület két oldal és a közbezárt szög szinuszával: T = (a · b · sin γ) / 2.\n2. T = (6 · 10 · sin 60°) / 2 = 30 · (√3 / 2) = 15√3.\n3. 15√3 ≈ 25,98 cm²."], ["2/b", "Milyen hosszú a háromszög harmadik oldala? Két tizedesjegyre kerekítve adja meg (cm)!", "numeric", 4, 3, {"value": 8.72}, {"tolerance": 0.01}, "**Végeredmény:** ≈ 8,72 cm\n\n## Lépésről lépésre\n1. Koszinusztétel: c² = a² + b² − 2ab · cos γ.\n2. c² = 36 + 100 − 2 · 6 · 10 · 0,5 = 76.\n3. c = √76 ≈ 8,72 cm."]]}, {"topic": "statisztika", "t": "Dolgozatok eredménye", "i": "Egy 20 fős osztály dolgozatának eredménye: 1-es: 1 tanuló, 2-es: 3 tanuló, 3-as: 5 tanuló, 4-es: 7 tanuló, 5-ös: 4 tanuló.", "rows": [["3/a", "Mennyi a dolgozatjegyek átlaga?", "numeric", 2, 1, {"value": 3.5}, {"tolerance": 0.001}, "**Végeredmény:** 3,5\n\n## Lépésről lépésre\n1. A jegyek összege: 1 · 1 + 2 · 3 + 3 · 5 + 4 · 7 + 5 · 4 = 1 + 6 + 15 + 28 + 20 = 70.\n2. Az átlag: 70 / 20 = 3,5."], ["3/b", "Mennyi a valószínűsége annak, hogy egy véletlenszerűen kiválasztott tanuló dolgozata legalább négyes? Megadhatja tizedes törtként (például 0,25) vagy törtként (például 1/4).", "numeric", 3, 2, {"value": 0.55}, {"tolerance": 0.001}, "**Végeredmény:** 0,55 (11/20)\n\n## Lépésről lépésre\n1. A legalább négyes dolgozatok száma: 7 + 4 = 11.\n2. Az összes tanuló 20, ezért a valószínűség 11 / 20 = 0,55."]]}]}$json$::jsonb;
    pid := private.load_minta_paper(j);
    update public.exam_papers set status = 'published', is_free_sample = true where id = pid;
    update public.tasks set status = 'published', published_at = now() where paper_id = pid;
  end if;
  if not exists (select 1 from public.exam_papers where title = 'Matematika emelt szint · Ingyenes minta (3 feladat)') then
    j := $json${"year": 2026, "session": "egyeb", "level": "emelt", "exam_type": "erettsegi", "title": "Matematika emelt szint · Ingyenes minta (3 feladat)", "note": "Ingyenes mintafeladatsor, AI-generált, nem hivatalos feladatsor.", "tag": "Ingyenes minta, emelt szint", "instr": "Ingyenes minta: 3 feladat, összesen 21 pont. Nincs időkorlát, annyi időt szánhatsz rá, amennyit szeretnél. Minden feladat beleszámít. A beadás után látod, melyik válaszod volt helyes.", "groups": [{"topic": "analizis", "t": "Harmadfokú függvény", "i": "Adott az f(x) = x³ − 3x² − 9x + 5 függvény (x ∈ ℝ).", "rows": [["1/a", "Hol van a függvénynek lokális maximuma? Adja meg a lokális maximumhely x-koordinátáját!", "numeric", 3, 3, {"value": -1}, {}, "**Végeredmény:** x = −1\n\n## Lépésről lépésre\n1. A derivált: f′(x) = 3x² − 6x − 9 = 3(x + 1)(x − 3).\n2. A derivált zérushelyei: x = −1 és x = 3.\n3. A második derivált: f″(x) = 6x − 6. Ha x = −1, akkor f″(−1) = −12 < 0, tehát itt lokális maximum van.\n4. Az x = 3 helyen f″(3) = 12 > 0, ott lokális minimum van."], ["1/b", "Mekkora a függvény lokális minimumának értéke?", "numeric", 4, 3, {"value": -22}, {}, "**Végeredmény:** −22\n\n## Lépésről lépésre\n1. A lokális minimumhely az x = 3 (lásd az előző részt).\n2. f(3) = 27 − 27 − 27 + 5 = −22."]]}, {"topic": "kombinatorika", "t": "Golyóhúzás", "i": "Egy dobozban 6 piros és 4 kék golyó van. Visszatevés nélkül, találomra kihúzunk 3 golyót.", "rows": [["2/a", "Mennyi a valószínűsége, hogy mind a három kihúzott golyó piros? Három tizedesjegyre kerekítve adja meg!", "numeric", 3, 3, {"value": 0.167}, {"tolerance": 0.0006}, "**Végeredmény:** ≈ 0,167\n\n## Lépésről lépésre\n1. Az összes eset: C(10; 3) = 120.\n2. A kedvező esetek: C(6; 3) = 20.\n3. A valószínűség: 20 / 120 = 1/6 ≈ 0,167."], ["2/b", "Mennyi a valószínűsége, hogy pontosan egy kék golyó van a kihúzottak között? Megadhatja tizedes törtként vagy törtként.", "numeric", 4, 3, {"value": 0.5}, {"tolerance": 0.001}, "**Végeredmény:** 0,5 (1/2)\n\n## Lépésről lépésre\n1. Az összes eset: C(10; 3) = 120.\n2. Pontosan egy kék és két piros: C(4; 1) · C(6; 2) = 4 · 15 = 60.\n3. A valószínűség: 60 / 120 = 0,5."]]}, {"topic": "sorozatok", "t": "Mértani sorozat", "i": "Egy mértani sorozat első tagja 3, hányadosa 2.", "rows": [["3/a", "Mennyi a sorozat 10. tagja?", "numeric", 3, 2, {"value": 1536}, {}, "**Végeredmény:** 1536\n\n## Lépésről lépésre\n1. A mértani sorozat n-edik tagja: aₙ = a₁ · qⁿ⁻¹.\n2. a₁₀ = 3 · 2⁹ = 3 · 512 = 1536."], ["3/b", "Legalább hány tag összege nagyobb 5000-nél? Adja meg a tagok számát!", "numeric", 4, 3, {"value": 11}, {}, "**Végeredmény:** 11 tag\n\n## Lépésről lépésre\n1. A mértani sorozat első n tagjának összege: Sₙ = 3 · (2ⁿ − 1) / (2 − 1) = 3 · (2ⁿ − 1).\n2. A feltétel: 3 · (2ⁿ − 1) > 5000, azaz 2ⁿ > 1667,67.\n3. 2¹⁰ = 1024 kevés (S₁₀ = 3069), 2¹¹ = 2048 elég (S₁₁ = 6141).\n4. Tehát legalább 11 tag kell."]]}]}$json$::jsonb;
    pid := private.load_minta_paper(j);
    update public.exam_papers set status = 'published', is_free_sample = true where id = pid;
    update public.tasks set status = 'published', published_at = now() where paper_id = pid;
  end if;
end
$seed$;
