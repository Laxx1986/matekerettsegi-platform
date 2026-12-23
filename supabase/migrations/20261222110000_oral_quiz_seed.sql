-- Szóbeli kérdésbank (automatikusan generálva: node scripts/build-oral-seed.mjs). Ne szerkeszd kézzel, a data/oral/*.json a forrás.
begin;
insert into public.oral_topics (slug, name, description, sort_order) values ('halmazok-es-logika', 'Halmazok és logika', 'Halmazműveletek, logikai kapcsolatok, kvantorok, bizonyítási módszerek.', 1)
on conflict (slug) do update set name = excluded.name, description = excluded.description, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '9eeac6de-b66c-bc15-2477-e34e68673942', id, 'fogalom', 'Mit nevezünk az A halmaz komplementerének az U alaphalmazban (A ⊆ U)?', null, 'A komplementer A′ = {x ∈ U | x ∉ A}. Az alaphalmaz nélkül a komplementer nem értelmezhető.', 1 from public.oral_topics where slug = 'halmazok-es-logika'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '3a9c684d-9cc9-c2be-fc5d-53f62086562d', id, 'fogalom', 'Hogyan definiáljuk az A és B halmaz metszetét?', null, 'A metszet azokat az elemeket tartalmazza, amelyek mindkét halmazban benne vannak.', 2 from public.oral_topics where slug = 'halmazok-es-logika'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'e8b308da-5e87-6e93-0bec-f0027f5c9d6d', id, 'fogalom', 'Hogyan definiáljuk az A és B halmaz unióját?', null, 'Az unió azokat az elemeket tartalmazza, amelyek legalább az egyik halmazban benne vannak. A logikai „vagy” itt megengedő.', 3 from public.oral_topics where slug = 'halmazok-es-logika'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '58a758a6-b71b-41ce-1371-c47d67cf1f87', id, 'fogalom', 'Hogyan definiáljuk az A és B halmaz különbségét?', null, 'Az A \ B azokat az A-beli elemeket tartalmazza, amelyek nincsenek B-ben. Általában A \ B ≠ B \ A.', 4 from public.oral_topics where slug = 'halmazok-es-logika'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'b5f91df1-8152-28f7-bf9d-810bff31e877', id, 'fogalom', 'Mikor mondjuk, hogy az A halmaz részhalmaza a B halmaznak (A ⊆ B)?', null, 'A ⊆ B azt jelenti, hogy x ∈ A esetén mindig x ∈ B. Ez megengedi az A = B esetet is.', 5 from public.oral_topics where slug = 'halmazok-es-logika'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'b48c81c7-6fed-d9e2-18a5-51c74f318df9', id, 'fogalom', 'Mikor valódi részhalmaza az A halmaz a B halmaznak (A ⊂ B)?', null, 'Valódi részhalmaz esetén B-nek van olyan eleme, amely nincs A-ban.', 6 from public.oral_topics where slug = 'halmazok-es-logika'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '56e1eda5-7786-71a8-fbdc-02fbfa17a7e4', id, 'tetel', 'Melyik állítás igaz az üres halmazra?', null, 'Az üres halmaz minden halmaz részhalmaza, mert nincs olyan eleme, amely ne lenne benne a másik halmazban.', 7 from public.oral_topics where slug = 'halmazok-es-logika'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '6a6904f3-e6a3-e357-f034-bba5472323b0', id, 'fogalom', 'Mikor egyenlő az A és a B halmaz?', null, 'Két halmaz akkor egyenlő, ha ugyanazok az elemeik. Ezt kétirányú részhalmaz-bizonyítással szokás igazolni.', 8 from public.oral_topics where slug = 'halmazok-es-logika'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'bfd6ace1-f04c-d095-0c62-9b01d5597828', id, 'keplet', 'Hány részhalmaza van egy n elemű halmaznak (az üres halmazt és a halmazt magát is beleértve)?', null, 'Minden elemről kétféleképpen dönthetünk: bekerül vagy nem kerül be a részhalmazba. Ez 2·2·…·2 = 2ⁿ lehetőség.', 9 from public.oral_topics where slug = 'halmazok-es-logika'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '8d62219c-8741-6f26-29d3-8f1cd1e41ff0', id, 'keplet', 'Hány valódi részhalmaza van egy n elemű halmaznak (a halmaz maga nem számít valódi részhalmaznak, az üres halmaz igen)?', null, 'Az összes részhalmaz száma 2ⁿ, ebből csak a halmaz maga nem valódi részhalmaz.', 10 from public.oral_topics where slug = 'halmazok-es-logika'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '7d3ac78e-b8d5-b99a-e117-470c4ed727ea', id, 'keplet', 'Mivel egyenlő két véges halmaz unió elemszáma?', null, 'A közös elemeket az |A| + |B| összegben kétszer számoltuk, ezért egyszer le kell vonni.', 11 from public.oral_topics where slug = 'halmazok-es-logika'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '883fca72-e5a7-c187-ba0d-435c62ba5d41', id, 'keplet', 'Melyik a három halmazra vonatkozó szitaformula?', null, 'A páronkénti metszeteket levonva a hármas metszetet háromszor vontuk le, miközben háromszor számoltuk, ezért egyszer vissza kell adni.', 12 from public.oral_topics where slug = 'halmazok-es-logika'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '22ce735c-5644-63b4-ebcd-3b34c5a3ad5c', id, 'tetel', 'Mit állít az első De Morgan-azonosság halmazokra?', null, 'Az unió komplementere a komplementerek metszete.', 13 from public.oral_topics where slug = 'halmazok-es-logika'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '227f60d8-e425-0b4e-2958-d66e674cfb22', id, 'tetel', 'Mit állít a második De Morgan-azonosság halmazokra?', null, 'A metszet komplementere a komplementerek uniója.', 14 from public.oral_topics where slug = 'halmazok-es-logika'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '52a1cc21-7fd4-219c-59e4-10f2e59a3510', id, 'bizonyitas', 'Hogyan bizonyítjuk a (A ∪ B)′ = A′ ∩ B′ azonosságot?', null, 'Az x pontosan akkor nincs az unióban, ha egyik halmazban sincs benne. Ez éppen azt jelenti, hogy x mindkét komplementerben benne van, vagyis a komplementerek metszetében.', 15 from public.oral_topics where slug = 'halmazok-es-logika'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '21b24343-e723-6694-cd81-99fa7c9d105a', id, 'keplet', 'Hogyan fejezhető ki az A \ B különbség metszettel és komplementerrel?', null, 'Az A \ B azok az elemek, amelyek A-ban vannak és B-ben nincsenek, vagyis A-ban és B′-ben is benne vannak.', 16 from public.oral_topics where slug = 'halmazok-es-logika'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '81bf72b1-6ec5-9288-10ef-3fb5a99ce29b', id, 'keplet', 'Mivel egyenlő A ∪ A′ és A ∩ A′, ha A ⊆ U?', null, 'Minden U-beli elem vagy A-ban, vagy A′-ben van, és egyszerre mindkettőben nincs.', 17 from public.oral_topics where slug = 'halmazok-es-logika'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'a267566b-8ff2-69e8-26a9-9a0c3c6dc931', id, 'tetel', 'Melyik a metszet uniójára vonatkozó disztributív azonosság?', null, 'A metszet az unióra nézve disztributív, ahogy a szorzás az összeadásra.', 18 from public.oral_topics where slug = 'halmazok-es-logika'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '2d8bba80-e77e-d532-56a3-1a40d45d50e4', id, 'tetel', 'Melyik az unió metszetre vonatkozó disztributív azonosság?', null, 'Az unió is disztributív a metszetre nézve, ez a számok szorzásánál nincs így.', 19 from public.oral_topics where slug = 'halmazok-es-logika'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'e8f35c1c-f55f-458b-dbf0-473fbaec991d', id, 'fogalom', 'Melyik a számhalmazok helyes tartalmazási láncolata?', null, 'A természetes számok az egész számok, azok a racionális számok, azok pedig a valós számok részhalmazai.', 20 from public.oral_topics where slug = 'halmazok-es-logika'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '7b289b69-8c5c-e239-0ba8-347402e4b22b', id, 'fogalom', 'Mi egy halmaz hatványhalmaza?', null, 'Az n elemű halmaz hatványhalmazának 2ⁿ eleme van.', 21 from public.oral_topics where slug = 'halmazok-es-logika'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'bd425e15-1683-1100-e16d-9515c91b80b8', id, 'fogalom', 'Mit jelent az [a; b[ intervallumjelölés?', null, 'A szögletes zárójel a végpont hozzátartozását, a fordított zárójel annak hiányát jelzi.', 22 from public.oral_topics where slug = 'halmazok-es-logika'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '96a8c72c-cad7-6580-1865-dd2164299df3', id, 'fogalom', 'Mikor nevezünk két halmazt diszjunktnak?', null, 'Diszjunkt halmazoknak nincs közös elemük, A ∩ B = ∅.', 23 from public.oral_topics where slug = 'halmazok-es-logika'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'd0591e7c-b321-51b2-ed2e-02c207f42f3a', id, 'fogalom', 'Mi az A × B Descartes-szorzat?', null, 'A rendezett pároknál a sorrend számít, ezért általában A × B ≠ B × A.', 24 from public.oral_topics where slug = 'halmazok-es-logika'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '4b82cc4f-bb85-1dcd-fd60-b10e8acbf984', id, 'keplet', 'Hány eleme van az A × B Descartes-szorzatnak, ha |A| = m és |B| = n?', null, 'Az első elemet m, a másodikat n féleképpen választhatjuk, ez m·n rendezett pár.', 25 from public.oral_topics where slug = 'halmazok-es-logika'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '3763a1d4-41eb-d1ff-b0f8-b4ce927489f7', id, 'fogalom', 'Melyik kijelentés állítás a matematikai logika értelmében?', null, 'Állítás az a kijelentés, amelyről egyértelműen eldönthető, hogy igaz vagy hamis. A kérdések, felszólítások és a véleménykijelentések nem azok.', 26 from public.oral_topics where slug = 'halmazok-es-logika'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '70f0bc1e-2002-eb01-d98a-cb8f636e2bd3', id, 'fogalom', 'Mikor igaz az A ∧ B (konjunkció) állítás?', null, 'A „és” kapcsolat akkor igaz, ha mindkét tagja igaz.', 27 from public.oral_topics where slug = 'halmazok-es-logika'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'df8ed9dc-526b-c04d-3409-8a3e35e9f744', id, 'fogalom', 'Mikor hamis az A ∨ B (diszjunkció) állítás?', null, 'A megengedő „vagy” csak akkor hamis, ha mindkét tag hamis.', 28 from public.oral_topics where slug = 'halmazok-es-logika'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '860cc047-e7cb-c487-e040-5a0203f375b8', id, 'fogalom', 'Mikor hamis az A → B (implikáció) állítás?', null, 'Az „ha A, akkor B” állítást egyedül az cáfolja, ha az előtag igaz és az utótag hamis.', 29 from public.oral_topics where slug = 'halmazok-es-logika'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '03d10453-ec18-0901-b350-8a9e3c148531', id, 'fogalom', 'Mikor igaz az A ↔ B (ekvivalencia) állítás?', null, 'Az ekvivalencia igaz, ha A és B egyszerre igaz vagy egyszerre hamis.', 30 from public.oral_topics where slug = 'halmazok-es-logika'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '32f55962-f9ea-b0c1-8233-6a3a1ea925d3', id, 'tetel', 'Melyik a ¬(A ∧ B) állítás De Morgan szerinti átírása?', null, 'Egy „és” kapcsolat tagadása akkor igaz, ha legalább az egyik tag hamis.', 31 from public.oral_topics where slug = 'halmazok-es-logika'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'ff2e8f1b-1c6a-b5bc-e2d6-4fa17f9f44ac', id, 'tetel', 'Melyik a ¬(A ∨ B) állítás De Morgan szerinti átírása?', null, 'Egy „vagy” kapcsolat tagadása akkor igaz, ha mindkét tag hamis.', 32 from public.oral_topics where slug = 'halmazok-es-logika'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '05d57552-5918-a945-672c-8da410b72a10', id, 'tetel', 'Melyik állítással ekvivalens az A → B implikáció (kontrapozíció)?', null, 'Egy implikáció és a kontrapozíciója mindig azonos logikai értékű. A megfordítása és az inverze nem ekvivalens vele.', 33 from public.oral_topics where slug = 'halmazok-es-logika'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'ad1530d8-8c8e-7734-1ef6-45655dc909d1', id, 'tetel', 'Melyik formulával ekvivalens az A → B?', null, 'Az igazságtáblázat szerint a két formula pontosan akkor hamis, ha A igaz és B hamis.', 34 from public.oral_topics where slug = 'halmazok-es-logika'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '37dec3cf-62ca-e145-e46a-548671e02e43', id, 'fogalom', 'Melyik az „Ha A, akkor B” állítás megfordítása?', null, 'Az „ha nem A, akkor nem B” az inverz, az „ha nem B, akkor nem A” a kontrapozíció. A megfordítás nem ekvivalens az eredetivel.', 35 from public.oral_topics where slug = 'halmazok-es-logika'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '4a57b4b1-c668-e885-4f17-d83387d5429c', id, 'fogalom', 'Mit jelent az, hogy A elégséges feltétele B-nek?', null, 'Ha A fennáll, akkor B is, ezért A-ból B már következik, vagyis A elég B-hez.', 36 from public.oral_topics where slug = 'halmazok-es-logika'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'a462813d-f355-b2c4-9e10-9846f0e7ed99', id, 'fogalom', 'Mit jelent az, hogy A szükséges feltétele B-nek?', null, 'B nem állhat fenn A nélkül, vagyis B-ből következik A.', 37 from public.oral_topics where slug = 'halmazok-es-logika'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '1c03fe4b-53a4-d74c-dc9d-2694b6cd9c53', id, 'fogalom', 'Melyik állítás igaz: a 6-tal való oszthatóság és a 3-mal való oszthatóság viszonya?', null, 'Ha egy szám osztható 6-tal, akkor 3-mal is, de a 9 osztható 3-mal és nem osztható 6-tal.', 38 from public.oral_topics where slug = 'halmazok-es-logika'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '32fc3892-61df-b77a-9922-288d4e6184ec', id, 'fogalom', 'Mi a ¬(∀x P(x)) állítással ekvivalens állítás?', null, 'Ha nem minden x-re igaz P, akkor van olyan x, amelyre nem igaz.', 39 from public.oral_topics where slug = 'halmazok-es-logika'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '11b4eca8-f81b-c860-1adb-6d5108c88638', id, 'fogalom', 'Mi a ¬(∃x P(x)) állítással ekvivalens állítás?', null, 'Ha nincs olyan x, amelyre P igaz, akkor minden x-re hamis.', 40 from public.oral_topics where slug = 'halmazok-es-logika'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '2ab66cbe-e5bf-0937-65d2-38fa344ee13f', id, 'fogalom', 'Mi az „Minden diák ért matematikát” állítás tagadása?', null, 'Az „minden” tagadása „van olyan, amelyre nem”. A „senki sem” túl erős tagadás lenne.', 41 from public.oral_topics where slug = 'halmazok-es-logika'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '1c8e2b29-2cc2-7a74-1d84-11082416b9b7', id, 'fogalom', 'Mi az „Legalább három szám páros” állítás tagadása?', null, 'A „legalább 3” tagadása „kevesebb mint 3”, azaz „legfeljebb 2”.', 42 from public.oral_topics where slug = 'halmazok-es-logika'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '9100e210-5f7e-0012-0201-8379fa214525', id, 'fogalom', 'Mi az indirekt bizonyítás lényege?', null, 'Ha a tagadásból ellentmondás következik, akkor a tagadás hamis, tehát az eredeti állítás igaz.', 43 from public.oral_topics where slug = 'halmazok-es-logika'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'a3a93a78-c07a-6ffa-06af-f8d3f7fb5cfc', id, 'bizonyitas', 'Mi az ellentmondás lényege a √2 irracionalitását bizonyító indirekt gondolatmenetben?', null, 'Az egyenlőséget négyzetre emelve p² = 2q². Ebből p páros, majd q² = 2r², így q is páros, de akkor p és q nem lehetnek relatív prímek, ami ellentmondás.', 44 from public.oral_topics where slug = 'halmazok-es-logika'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '87ef0c8f-7882-8797-3d64-d402ad064f88', id, 'fogalom', 'Mit mond ki a skatulyaelv (Dirichlet-elv) a legegyszerűbb alakjában?', null, 'A skatulyaelv a „legalább” állítást adja, pontos eloszlást nem garantál.', 45 from public.oral_topics where slug = 'halmazok-es-logika'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'cfafe1f9-3be6-e944-3c37-16d7752e0523', id, 'fogalom', 'Mi a teljes indukció elve?', null, 'Az indukció két lépésből áll: az alapeset igazolása és az öröklődés (indukciós lépés). Mindkettő szükséges.', 46 from public.oral_topics where slug = 'halmazok-es-logika'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '50d85bbd-b68a-8e29-e481-3d0d73dd67eb', id, 'bizonyitas', 'Mi az indukciós lépés az 1 + 2 + … + n = n(n + 1)/2 állítás bizonyításában?', null, 'A (k + 1)-edik tag hozzáadása után k(k + 1)/2 + (k + 1) = (k + 1)(k/2 + 1) = (k + 1)(k + 2)/2, ami az állítás n = k + 1-re.', 47 from public.oral_topics where slug = 'halmazok-es-logika'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '0b4f2d70-48f6-cdd1-3efe-e7dea05eecba', id, 'fogalom', 'Mi a tautológia?', null, 'Tautológia például az A ∨ ¬A (kizárt harmadik elve).', 48 from public.oral_topics where slug = 'halmazok-es-logika'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'b3fd4c2d-c211-1728-ab00-b6456ac28259', id, 'fogalom', 'Melyik nem tautológia?', null, 'Az A → ¬A formula A igaz értékénél hamis. A többi minden értékre igaz.', 49 from public.oral_topics where slug = 'halmazok-es-logika'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'f15b56da-64cd-289b-2d18-6a151610a1ef', id, 'fogalom', 'Mi a különbség a definíció és a tétel között?', null, 'A definíció megállapodás egy fogalomról, a tétel olyan állítás, amelynek igazságát bizonyítással igazoljuk.', 50 from public.oral_topics where slug = 'halmazok-es-logika'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '825b05f8-cc4f-3379-fca9-4cebf82192b7', id, 'fogalom', 'Mit nevezünk axiómának?', null, 'Az axiómák a matematikai elmélet kiindulópontjai, belőlük levezetett állítások a tételek.', 51 from public.oral_topics where slug = 'halmazok-es-logika'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '51827e7b-39b8-05fe-421b-3748c0263460', id, 'fogalom', 'Mi a Pitagorasz-tétel megfordításának állítása?', null, 'A megfordítás igaz: az oldalakra felírt egyenlőség derékszögű háromszöget jelent. Ezért az egyenlőséggel ellenőrizhetjük, hogy egy háromszög derékszögű-e.', 52 from public.oral_topics where slug = 'halmazok-es-logika'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '859e64a8-22c3-88b2-ed69-05094df9c36a', id, 'fogalom', 'Melyik logikai jelet használjuk a „van olyan x” kifejezésére?', null, 'Az ∃ az egzisztenciális kvantor, a ∀ az univerzális kvantor jele.', 53 from public.oral_topics where slug = 'halmazok-es-logika'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '796b74b2-9ea2-35c4-5928-5d920fdd59c2', id, 'fogalom', 'Mit jelent az ∀x ∈ ℝ: x² ≥ 0 állítás?', null, 'Valós számok négyzete soha nem negatív, de a 0 négyzete 0, ezért „pozitív” állítás nem igaz.', 54 from public.oral_topics where slug = 'halmazok-es-logika'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '08c0cee0-68bb-a487-973b-5f94e3abb9b6', id, 'fogalom', 'Melyik állítás igaz minden A, B halmazra?', null, 'Ami mindkét halmazban benne van, az legalább az egyikben is benne van. A többi állítás csak speciális esetekben igaz.', 55 from public.oral_topics where slug = 'halmazok-es-logika'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '268429fe-887b-c7bf-c9d9-71ddf8236814', id, 'keplet', 'Egy 30 fős osztályban 18-an tanulnak angolt, 15-en németet, és 5-en egyiket sem. Hányan tanulnak mindkét nyelvet?', null, 'Legalább az egyik nyelvet 30 − 5 = 25 fő tanulja, ezért 18 + 15 − x = 25, amiből x = 8.', 56 from public.oral_topics where slug = 'halmazok-es-logika'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
delete from public.oral_question_options where question_id in ('9eeac6de-b66c-bc15-2477-e34e68673942','3a9c684d-9cc9-c2be-fc5d-53f62086562d','e8b308da-5e87-6e93-0bec-f0027f5c9d6d','58a758a6-b71b-41ce-1371-c47d67cf1f87','b5f91df1-8152-28f7-bf9d-810bff31e877','b48c81c7-6fed-d9e2-18a5-51c74f318df9','56e1eda5-7786-71a8-fbdc-02fbfa17a7e4','6a6904f3-e6a3-e357-f034-bba5472323b0','bfd6ace1-f04c-d095-0c62-9b01d5597828','8d62219c-8741-6f26-29d3-8f1cd1e41ff0','7d3ac78e-b8d5-b99a-e117-470c4ed727ea','883fca72-e5a7-c187-ba0d-435c62ba5d41','22ce735c-5644-63b4-ebcd-3b34c5a3ad5c','227f60d8-e425-0b4e-2958-d66e674cfb22','52a1cc21-7fd4-219c-59e4-10f2e59a3510','21b24343-e723-6694-cd81-99fa7c9d105a','81bf72b1-6ec5-9288-10ef-3fb5a99ce29b','a267566b-8ff2-69e8-26a9-9a0c3c6dc931','2d8bba80-e77e-d532-56a3-1a40d45d50e4','e8f35c1c-f55f-458b-dbf0-473fbaec991d','7b289b69-8c5c-e239-0ba8-347402e4b22b','bd425e15-1683-1100-e16d-9515c91b80b8','96a8c72c-cad7-6580-1865-dd2164299df3','d0591e7c-b321-51b2-ed2e-02c207f42f3a','4b82cc4f-bb85-1dcd-fd60-b10e8acbf984','3763a1d4-41eb-d1ff-b0f8-b4ce927489f7','70f0bc1e-2002-eb01-d98a-cb8f636e2bd3','df8ed9dc-526b-c04d-3409-8a3e35e9f744','860cc047-e7cb-c487-e040-5a0203f375b8','03d10453-ec18-0901-b350-8a9e3c148531','32f55962-f9ea-b0c1-8233-6a3a1ea925d3','ff2e8f1b-1c6a-b5bc-e2d6-4fa17f9f44ac','05d57552-5918-a945-672c-8da410b72a10','ad1530d8-8c8e-7734-1ef6-45655dc909d1','37dec3cf-62ca-e145-e46a-548671e02e43','4a57b4b1-c668-e885-4f17-d83387d5429c','a462813d-f355-b2c4-9e10-9846f0e7ed99','1c03fe4b-53a4-d74c-dc9d-2694b6cd9c53','32fc3892-61df-b77a-9922-288d4e6184ec','11b4eca8-f81b-c860-1adb-6d5108c88638','2ab66cbe-e5bf-0937-65d2-38fa344ee13f','1c8e2b29-2cc2-7a74-1d84-11082416b9b7','9100e210-5f7e-0012-0201-8379fa214525','a3a93a78-c07a-6ffa-06af-f8d3f7fb5cfc','87ef0c8f-7882-8797-3d64-d402ad064f88','cfafe1f9-3be6-e944-3c37-16d7752e0523','50d85bbd-b68a-8e29-e481-3d0d73dd67eb','0b4f2d70-48f6-cdd1-3efe-e7dea05eecba','b3fd4c2d-c211-1728-ab00-b6456ac28259','f15b56da-64cd-289b-2d18-6a151610a1ef','825b05f8-cc4f-3379-fca9-4cebf82192b7','51827e7b-39b8-05fe-421b-3748c0263460','859e64a8-22c3-88b2-ed69-05094df9c36a','796b74b2-9ea2-35c4-5928-5d920fdd59c2','08c0cee0-68bb-a487-973b-5f94e3abb9b6','268429fe-887b-c7bf-c9d9-71ddf8236814');
insert into public.oral_question_options (id, question_id, position, text, is_correct) values
('0333b0aa-0e8b-cea8-e090-77708fa95e99', '9eeac6de-b66c-bc15-2477-e34e68673942', 1, 'Az A és az U közös elemeinek halmazát', false),
('649ef197-82da-efa3-867b-b9acc8275c24', '9eeac6de-b66c-bc15-2477-e34e68673942', 2, 'Az U azon elemeinek halmazát, amelyek nem elemei A-nak', true),
('294a4c82-0807-7886-9cb2-b8f9df17a894', '9eeac6de-b66c-bc15-2477-e34e68673942', 3, 'Az U azon elemeinek halmazát, amelyek elemei A-nak', false),
('578fc3bd-1be4-4903-3b94-421caf092c1f', '9eeac6de-b66c-bc15-2477-e34e68673942', 4, 'Az A azon elemeinek halmazát, amelyek nem elemei U-nak', false),
('030eafaf-5a12-f87e-0c3d-a2141f56146d', '3a9c684d-9cc9-c2be-fc5d-53f62086562d', 1, 'A ∩ B = {x | x ∈ A és x ∉ B}', false),
('32b87aca-be80-cca5-4c8a-5e68088e7c6e', '3a9c684d-9cc9-c2be-fc5d-53f62086562d', 2, 'A ∩ B = {x | x ∉ A és x ∈ B}', false),
('fcbd5a0f-746a-b085-fc95-8479a97a0f3e', '3a9c684d-9cc9-c2be-fc5d-53f62086562d', 3, 'A ∩ B = {x | x ∈ A és x ∈ B}', true),
('11e64608-fd62-9653-b5c7-32fbc4e9d8c2', '3a9c684d-9cc9-c2be-fc5d-53f62086562d', 4, 'A ∩ B = {x | x ∈ A vagy x ∈ B}', false),
('68a2dede-c9d4-4c6e-a720-3ac4a8954efd', 'e8b308da-5e87-6e93-0bec-f0027f5c9d6d', 1, 'A ∪ B = {x | x ∉ A vagy x ∉ B}', false),
('94128e7d-a111-2491-828a-2910633ab455', 'e8b308da-5e87-6e93-0bec-f0027f5c9d6d', 2, 'A ∪ B = {x | x ∈ A vagy x ∈ B}', true),
('d37abbff-2093-3f32-d21a-01d5cd1b8314', 'e8b308da-5e87-6e93-0bec-f0027f5c9d6d', 3, 'A ∪ B = {x | x ∈ A és x ∈ B}', false),
('12c1e223-96a8-56e0-fe7d-d46b301cc5da', 'e8b308da-5e87-6e93-0bec-f0027f5c9d6d', 4, 'A ∪ B = {x | x ∈ A és x ∉ B}', false),
('3d38d99f-822c-9a73-97e4-9c8c6fb42f0f', '58a758a6-b71b-41ce-1371-c47d67cf1f87', 1, 'A \ B = {x | x ∈ A és x ∉ B}', true),
('f02dde68-b75c-3fd1-8175-9b98280da290', '58a758a6-b71b-41ce-1371-c47d67cf1f87', 2, 'A \ B = {x | x ∉ A és x ∈ B}', false),
('75c21509-acf9-fe3c-95fd-e1c805a427ac', '58a758a6-b71b-41ce-1371-c47d67cf1f87', 3, 'A \ B = {x | x ∈ A vagy x ∉ B}', false),
('452f3ce1-13b4-f42e-af57-4f0c8fc27928', '58a758a6-b71b-41ce-1371-c47d67cf1f87', 4, 'A \ B = {x | x ∈ A és x ∈ B}', false),
('cfdc4e1b-bf12-19dc-3a13-6788a4ccda6e', 'b5f91df1-8152-28f7-bf9d-810bff31e877', 1, 'Ha B minden eleme A-nak is eleme', false),
('4477fd01-5985-1aac-990b-5d613265b10c', 'b5f91df1-8152-28f7-bf9d-810bff31e877', 2, 'Ha A-nak és B-nek van közös eleme', false),
('9afa8cd7-645a-4d45-855b-8f0d40aa916f', 'b5f91df1-8152-28f7-bf9d-810bff31e877', 3, 'Ha A-nak legalább egy eleme B-nek is eleme', false),
('862a34e8-683f-d0ea-0b4b-61ce5dac20af', 'b5f91df1-8152-28f7-bf9d-810bff31e877', 4, 'Ha A minden eleme B-nek is eleme', true),
('29524767-0870-7d6c-f355-70adb3891181', 'b48c81c7-6fed-d9e2-18a5-51c74f318df9', 1, 'Ha A ⊆ B és A = B', false),
('96198ad4-df62-a086-5bb1-6a87d7bf8316', 'b48c81c7-6fed-d9e2-18a5-51c74f318df9', 2, 'Ha B ⊆ A és A ≠ B', false),
('7ecf4402-2601-1944-017d-740846716c99', 'b48c81c7-6fed-d9e2-18a5-51c74f318df9', 3, 'Ha A ∩ B = ∅', false),
('e58d00b6-d66e-349f-5538-bfb098125088', 'b48c81c7-6fed-d9e2-18a5-51c74f318df9', 4, 'Ha A ⊆ B és A ≠ B', true),
('293b0c52-3405-e666-1498-b25d3baeb0cd', '56e1eda5-7786-71a8-fbdc-02fbfa17a7e4', 1, 'Minden halmaznak részhalmaza', true),
('802efc0a-a172-fadf-c5f0-e73ebe417e6a', '56e1eda5-7786-71a8-fbdc-02fbfa17a7e4', 2, 'Csak a nem üres halmazoknak részhalmaza', false),
('f8ab6669-b1fb-efdb-7b1b-2c8159f56a18', '56e1eda5-7786-71a8-fbdc-02fbfa17a7e4', 3, 'Egyetlen halmaznak sem valódi részhalmaza', false),
('309c671b-c9e9-93f0-ac59-68eb69f3e55d', '56e1eda5-7786-71a8-fbdc-02fbfa17a7e4', 4, 'Csak önmagának részhalmaza', false),
('8754d152-be94-6536-e018-857c7e10cf6d', '6a6904f3-e6a3-e357-f034-bba5472323b0', 1, 'Ha |A| = |B|', false),
('35877685-d0d9-ce3f-fee1-018141a4e615', '6a6904f3-e6a3-e357-f034-bba5472323b0', 2, 'Ha A ⊆ B és B ⊆ A', true),
('48d6e0b6-c032-715d-153b-1b44fe4a691c', '6a6904f3-e6a3-e357-f034-bba5472323b0', 3, 'Ha A ⊆ B vagy B ⊆ A', false),
('2637ffed-d1fb-c79f-98f6-e1e22caf27a3', '6a6904f3-e6a3-e357-f034-bba5472323b0', 4, 'Ha A ∩ B ≠ ∅', false),
('43906206-e117-ee04-5f3c-d0798a4135be', 'bfd6ace1-f04c-d095-0c62-9b01d5597828', 1, 'n²', false),
('ab85ec5d-0252-4037-9a1f-fe31a856b1d4', 'bfd6ace1-f04c-d095-0c62-9b01d5597828', 2, '2ⁿ − 1', false),
('096faff7-a760-6af6-e019-ab3baa77988b', 'bfd6ace1-f04c-d095-0c62-9b01d5597828', 3, '2ⁿ', true),
('4ef6ad09-93d0-b4ae-1f7c-1650afc840f4', 'bfd6ace1-f04c-d095-0c62-9b01d5597828', 4, '2n', false),
('70da6c27-efde-2592-b7e2-f15f68d88a77', '8d62219c-8741-6f26-29d3-8f1cd1e41ff0', 1, '2ⁿ − 1', true),
('a58b2dc8-2165-12b9-f0a2-8e692ca805a2', '8d62219c-8741-6f26-29d3-8f1cd1e41ff0', 2, '2ⁿ', false),
('a6c3ff65-33fd-d4b1-a331-a15707d74417', '8d62219c-8741-6f26-29d3-8f1cd1e41ff0', 3, '2ⁿ − 2', false),
('8e5dd366-22eb-8805-ee6a-eade1eecf451', '8d62219c-8741-6f26-29d3-8f1cd1e41ff0', 4, '2ⁿ⁻¹', false),
('9d73a24c-4ba4-8241-bac9-5607362a46a1', '7d3ac78e-b8d5-b99a-e117-470c4ed727ea', 1, '|A ∪ B| = |A| · |B| − |A ∩ B|', false),
('691dae1b-b034-24e6-8f02-400f405bdf29', '7d3ac78e-b8d5-b99a-e117-470c4ed727ea', 2, '|A ∪ B| = |A| + |B|', false),
('41538be7-80af-7aba-cfed-d8b73b64b7db', '7d3ac78e-b8d5-b99a-e117-470c4ed727ea', 3, '|A ∪ B| = |A| + |B| − |A ∩ B|', true),
('f29977ff-c387-08b0-c8b1-5d99992ec990', '7d3ac78e-b8d5-b99a-e117-470c4ed727ea', 4, '|A ∪ B| = |A| + |B| + |A ∩ B|', false),
('888a8921-6494-19be-08d5-73c228ab7582', '883fca72-e5a7-c187-ba0d-435c62ba5d41', 1, '|A ∪ B ∪ C| = |A| + |B| + |C| − |A ∩ B| − |A ∩ C| − |B ∩ C| + |A ∩ B ∩ C|', true),
('f6db0e5d-2df9-8a36-fc15-ba60120409c2', '883fca72-e5a7-c187-ba0d-435c62ba5d41', 2, '|A ∪ B ∪ C| = |A| + |B| + |C| − |A ∩ B| − |A ∩ C| − |B ∩ C| − |A ∩ B ∩ C|', false),
('a9aa995d-af48-45ff-4345-cfe2297d1b8c', '883fca72-e5a7-c187-ba0d-435c62ba5d41', 3, '|A ∪ B ∪ C| = |A| + |B| + |C| − |A ∩ B ∩ C|', false),
('e9e1237f-d841-f630-4d3c-5ff06c12723f', '883fca72-e5a7-c187-ba0d-435c62ba5d41', 4, '|A ∪ B ∪ C| = |A| + |B| + |C| + |A ∩ B| + |A ∩ C| + |B ∩ C| − |A ∩ B ∩ C|', false),
('8341819c-3615-c240-902a-372bd126a54c', '22ce735c-5644-63b4-ebcd-3b34c5a3ad5c', 1, '(A ∪ B)′ = A′ ∩ B', false),
('1e39a348-bf39-f69c-c514-15d867e1ee07', '22ce735c-5644-63b4-ebcd-3b34c5a3ad5c', 2, '(A ∪ B)′ = A′ ∩ B′', true),
('67a2636e-e0a5-a02d-8f31-ae31b305e083', '22ce735c-5644-63b4-ebcd-3b34c5a3ad5c', 3, '(A ∪ B)′ = A′ ∪ B′', false),
('fd6d44b3-c4ce-ee17-8e6f-4fcf2b81f79f', '22ce735c-5644-63b4-ebcd-3b34c5a3ad5c', 4, '(A ∪ B)′ = A ∩ B′', false),
('adeb864b-6eed-9f4d-8de9-38dde4d48610', '227f60d8-e425-0b4e-2958-d66e674cfb22', 1, '(A ∩ B)′ = A′ ∪ B', false),
('8dfd7615-f720-ed2a-7e59-d49c732c32dc', '227f60d8-e425-0b4e-2958-d66e674cfb22', 2, '(A ∩ B)′ = A′ ∪ B′', true),
('535e1078-0515-9c5b-dcf4-d46318eb88a2', '227f60d8-e425-0b4e-2958-d66e674cfb22', 3, '(A ∩ B)′ = A′ ∩ B′', false),
('d7a44270-202b-63d4-d1a2-6fa06af2249a', '227f60d8-e425-0b4e-2958-d66e674cfb22', 4, '(A ∩ B)′ = A ∪ B′', false),
('0d05866d-6231-5642-1dca-82eb09a3e756', '52a1cc21-7fd4-219c-59e4-10f2e59a3510', 1, 'x ∈ (A ∪ B)′ ⇔ x ∈ A ∪ B ⇔ x ∉ A és x ∉ B ⇔ x ∈ A′ és x ∈ B′ ⇔ x ∈ A′ ∩ B′', false),
('2b6ecec6-c9dd-628e-833c-263ea7d216f0', '52a1cc21-7fd4-219c-59e4-10f2e59a3510', 2, 'x ∈ (A ∪ B)′ ⇔ x ∉ A ∪ B ⇔ x ∈ A és x ∈ B ⇔ x ∈ A ∩ B ⇔ x ∈ A′ ∩ B′', false),
('956257a5-d960-e3ca-eaff-984ed0d72c0a', '52a1cc21-7fd4-219c-59e4-10f2e59a3510', 3, 'x ∈ (A ∪ B)′ ⇔ x ∉ A ∪ B ⇔ x ∉ A és x ∉ B ⇔ x ∈ A′ és x ∈ B′ ⇔ x ∈ A′ ∩ B′', true),
('3072be50-05fe-537a-604a-8d5a9cbc420a', '52a1cc21-7fd4-219c-59e4-10f2e59a3510', 4, 'x ∈ (A ∪ B)′ ⇔ x ∉ A ∪ B ⇔ x ∉ A vagy x ∉ B ⇔ x ∈ A′ vagy x ∈ B′ ⇔ x ∈ A′ ∪ B′', false),
('ece0db59-5655-090e-35a2-b229e03f817c', '21b24343-e723-6694-cd81-99fa7c9d105a', 1, 'A \ B = (A ∩ B)′', false),
('c2e2a942-54b7-8413-9daa-b1b5575384b9', '21b24343-e723-6694-cd81-99fa7c9d105a', 2, 'A \ B = A ∩ B′', true),
('9fa67273-3525-f833-79e2-47f5364a0099', '21b24343-e723-6694-cd81-99fa7c9d105a', 3, 'A \ B = A ∪ B′', false),
('e4c73aa6-a86f-3c2f-f74a-5a6b807bdcfb', '21b24343-e723-6694-cd81-99fa7c9d105a', 4, 'A \ B = A′ ∩ B', false),
('c6f29e50-03c7-e8cb-8366-74ce7ca8ae48', '81bf72b1-6ec5-9288-10ef-3fb5a99ce29b', 1, 'A ∪ A′ = A és A ∩ A′ = ∅', false),
('ed558b68-e627-0143-a0a1-e07393516460', '81bf72b1-6ec5-9288-10ef-3fb5a99ce29b', 2, 'A ∪ A′ = U és A ∩ A′ = A', false),
('3e71b2bd-206e-3eb3-a501-ac249722c737', '81bf72b1-6ec5-9288-10ef-3fb5a99ce29b', 3, 'A ∪ A′ = U és A ∩ A′ = ∅', true),
('f3a0e824-c9b2-3c4c-2a39-2096015bdc3b', '81bf72b1-6ec5-9288-10ef-3fb5a99ce29b', 4, 'A ∪ A′ = ∅ és A ∩ A′ = U', false),
('764a28b1-828e-df51-0218-a5401a0ff9c3', 'a267566b-8ff2-69e8-26a9-9a0c3c6dc931', 1, 'A ∩ (B ∪ C) = (A ∩ B) ∩ (A ∩ C)', false),
('0ecde9f5-dc37-c369-aef3-3041f751a990', 'a267566b-8ff2-69e8-26a9-9a0c3c6dc931', 2, 'A ∩ (B ∪ C) = (A ∪ B) ∩ (A ∪ C)', false),
('494f6e69-9d7b-c5cb-4cf7-3f36e36f5e13', 'a267566b-8ff2-69e8-26a9-9a0c3c6dc931', 3, 'A ∩ (B ∪ C) = (A ∪ B) ∪ (A ∩ C)', false),
('03a8871c-8821-72c6-8177-255592c39d43', 'a267566b-8ff2-69e8-26a9-9a0c3c6dc931', 4, 'A ∩ (B ∪ C) = (A ∩ B) ∪ (A ∩ C)', true),
('125025be-cb86-5653-04ae-7af7a91e9f11', '2d8bba80-e77e-d532-56a3-1a40d45d50e4', 1, 'A ∪ (B ∩ C) = (A ∪ B) ∪ (A ∪ C)', false),
('597e9825-d95f-8c02-4bd1-fc518a0545e9', '2d8bba80-e77e-d532-56a3-1a40d45d50e4', 2, 'A ∪ (B ∩ C) = (A ∩ B) ∪ (A ∩ C)', false),
('af4d211e-afda-c9e4-d996-c8fd404ec32a', '2d8bba80-e77e-d532-56a3-1a40d45d50e4', 3, 'A ∪ (B ∩ C) = (A ∩ B) ∩ (A ∪ C)', false),
('a2fe093b-36b4-3ffc-a66f-dc8f23ccc880', '2d8bba80-e77e-d532-56a3-1a40d45d50e4', 4, 'A ∪ (B ∩ C) = (A ∪ B) ∩ (A ∪ C)', true),
('ad08e1d3-4a0d-b283-cc19-f995ae5d76d3', 'e8f35c1c-f55f-458b-dbf0-473fbaec991d', 1, 'ℤ ⊂ ℕ ⊂ ℚ ⊂ ℝ', false),
('088a3b0c-076d-194e-6b10-b35847e8cabc', 'e8f35c1c-f55f-458b-dbf0-473fbaec991d', 2, 'ℕ ⊂ ℤ ⊂ ℝ ⊂ ℚ', false),
('be16a1bc-aae4-dfff-b1cb-be6f3ee60fd0', 'e8f35c1c-f55f-458b-dbf0-473fbaec991d', 3, 'ℕ ⊂ ℤ ⊂ ℚ ⊂ ℝ', true),
('56e535a6-f861-13c4-9df7-9ad8780e6d53', 'e8f35c1c-f55f-458b-dbf0-473fbaec991d', 4, 'ℕ ⊂ ℚ ⊂ ℤ ⊂ ℝ', false),
('b26990dd-c639-5f9f-ff53-bcaaf4ef082f', '7b289b69-8c5c-e239-0ba8-347402e4b22b', 1, 'A halmaz elemeinek négyzeteiből álló halmaz', false),
('4aade9f0-b186-61f8-8c46-b8867a0ce755', '7b289b69-8c5c-e239-0ba8-347402e4b22b', 2, 'A halmaz összes valódi részhalmazának uniója', false),
('6ac890a3-033b-eaab-d9ac-c620bf224a82', '7b289b69-8c5c-e239-0ba8-347402e4b22b', 3, 'A halmaz elemeinek összes rendezett párja', false),
('d13e253e-8556-ee77-9f33-210fd926a994', '7b289b69-8c5c-e239-0ba8-347402e4b22b', 4, 'A halmaz összes részhalmazának halmaza', true),
('62474f30-4f32-d3dc-66e8-3e454d367be9', 'bd425e15-1683-1100-e16d-9515c91b80b8', 1, '{x ∈ ℝ | a ≤ x < b}', true),
('3e9e3ece-f324-9e43-1659-8e9fcdae0129', 'bd425e15-1683-1100-e16d-9515c91b80b8', 2, '{x ∈ ℝ | a < x ≤ b}', false),
('bbc5c610-9ac7-9789-a919-3d17025d961f', 'bd425e15-1683-1100-e16d-9515c91b80b8', 3, '{x ∈ ℝ | a < x < b}', false),
('6a5df671-ce56-3474-8b4a-7d76d8795ae9', 'bd425e15-1683-1100-e16d-9515c91b80b8', 4, '{x ∈ ℝ | a ≤ x ≤ b}', false),
('acb28602-9fcb-4daa-e1c8-3fd1eca5bf19', '96a8c72c-cad7-6580-1865-dd2164299df3', 1, 'Ha elemszámuk különbözik', false),
('b28422bf-3625-b4c5-8103-ab227902e6c1', '96a8c72c-cad7-6580-1865-dd2164299df3', 2, 'Ha a metszetük üres', true),
('4ff255f6-04ed-b56d-562c-e1b5aa8b96e2', '96a8c72c-cad7-6580-1865-dd2164299df3', 3, 'Ha az uniójuk üres', false),
('43712e4f-9783-34d1-c2dd-e0fe47273d4c', '96a8c72c-cad7-6580-1865-dd2164299df3', 4, 'Ha az egyik részhalmaza a másiknak', false),
('841e8f48-eeea-8ad1-8c44-0938e2a90f2c', 'd0591e7c-b321-51b2-ed2e-02c207f42f3a', 1, 'Az (a; b) rendezett párok halmaza, ahol a ∈ A vagy b ∈ B', false),
('e96deee0-6518-e5d9-df54-d8a66ec5ca3c', 'd0591e7c-b321-51b2-ed2e-02c207f42f3a', 2, 'Az (a; b) rendezett párok halmaza, ahol a ∈ A és b ∈ B', true),
('c48b4836-8b9d-7f9b-e229-5de565264c52', 'd0591e7c-b321-51b2-ed2e-02c207f42f3a', 3, 'Az a · b szorzatok halmaza, ahol a ∈ A és b ∈ B', false),
('076df155-3466-725a-a62a-e554f2736f51', 'd0591e7c-b321-51b2-ed2e-02c207f42f3a', 4, 'Az A és B közös elemeinek halmaza', false),
('88c1501c-0842-1964-9a84-a799bd14f81a', '4b82cc4f-bb85-1dcd-fd60-b10e8acbf984', 1, 'm · n − 1', false),
('95072f8f-005a-bb57-7d52-ab27a2db2975', '4b82cc4f-bb85-1dcd-fd60-b10e8acbf984', 2, 'm · n', true),
('d25c77a9-b783-ca65-4dbe-960024d0bd3d', '4b82cc4f-bb85-1dcd-fd60-b10e8acbf984', 3, 'm + n', false),
('53bc61ca-7709-99ca-5528-f0f6f025bfff', '4b82cc4f-bb85-1dcd-fd60-b10e8acbf984', 4, 'mⁿ', false),
('f3b80800-32d5-7035-aa5b-38a3277c018b', '3763a1d4-41eb-d1ff-b0f8-b4ce927489f7', 1, 'Oldd meg az egyenletet!', false),
('c5d5a045-477c-307a-787a-01c1d005445d', '3763a1d4-41eb-d1ff-b0f8-b4ce927489f7', 2, 'Gyönyörű ez a kép.', false),
('04954550-0f6a-8128-5867-9f1913cde5d5', '3763a1d4-41eb-d1ff-b0f8-b4ce927489f7', 3, 'A 17 prímszám.', true),
('153b92f4-1b91-8d83-3681-6f583d058c56', '3763a1d4-41eb-d1ff-b0f8-b4ce927489f7', 4, 'Mennyi 3 + 5?', false),
('44069e07-6ebd-5500-6cc6-7f3a092b8556', '70f0bc1e-2002-eb01-d98a-cb8f636e2bd3', 1, 'Csak akkor, ha A és B is igaz', true),
('fea532d4-3f76-06ea-5a90-b74e012f713f', '70f0bc1e-2002-eb01-d98a-cb8f636e2bd3', 2, 'Ha A és B közül legalább az egyik igaz', false),
('b565a932-b980-ed5a-bc6a-73c6e118f924', '70f0bc1e-2002-eb01-d98a-cb8f636e2bd3', 3, 'Csak akkor, ha A és B közül pontosan az egyik igaz', false),
('d6856ca2-8852-7fa6-d91b-8acc32b1020b', '70f0bc1e-2002-eb01-d98a-cb8f636e2bd3', 4, 'Ha A és B közül legalább az egyik hamis', false),
('d4973711-a877-41eb-66f3-fad8bda007bb', 'df8ed9dc-526b-c04d-3409-8a3e35e9f744', 1, 'Csak akkor, ha A és B közül pontosan az egyik hamis', false),
('173dd3b1-505a-8fb8-1bfc-e647dc4ec2c6', 'df8ed9dc-526b-c04d-3409-8a3e35e9f744', 2, 'Ha A és B közül legalább az egyik igaz', false),
('c9470373-9c40-e70b-9a71-8a85163890a9', 'df8ed9dc-526b-c04d-3409-8a3e35e9f744', 3, 'Csak akkor, ha A és B is hamis', true),
('e32a900f-a10c-3a00-8525-cff31104481d', 'df8ed9dc-526b-c04d-3409-8a3e35e9f744', 4, 'Ha A és B közül legalább az egyik hamis', false),
('84aa7079-7e67-67be-1bf9-35595636ad4a', '860cc047-e7cb-c487-e040-5a0203f375b8', 1, 'Csak akkor, ha A hamis és B igaz', false),
('b78acd0d-b9dc-e755-0c7f-fba3d59c9b33', '860cc047-e7cb-c487-e040-5a0203f375b8', 2, 'Csak akkor, ha A és B is hamis', false),
('2be6503b-f5d8-835b-ee4a-ba82df232400', '860cc047-e7cb-c487-e040-5a0203f375b8', 3, 'Ha A és B közül legalább az egyik hamis', false),
('57e54e50-dcad-fdf7-7518-6aed21a4482d', '860cc047-e7cb-c487-e040-5a0203f375b8', 4, 'Csak akkor, ha A igaz és B hamis', true),
('ac0c41b4-3d82-72e1-ede0-3e38684e0b29', '03d10453-ec18-0901-b350-8a9e3c148531', 1, 'Csak akkor, ha A és B is igaz', false),
('f607db5d-31b5-4a3a-b9ae-f06e0c1d32bd', '03d10453-ec18-0901-b350-8a9e3c148531', 2, 'Ha A és B logikai értéke különbözik', false),
('8cc00253-3b56-4e98-e214-d0c6d437eb0e', '03d10453-ec18-0901-b350-8a9e3c148531', 3, 'Ha A és B logikai értéke megegyezik', true),
('9995ac47-983d-7123-4bff-65c8620cd8c1', '03d10453-ec18-0901-b350-8a9e3c148531', 4, 'Ha A és B közül legalább az egyik igaz', false),
('f1d7595c-60e3-c567-b9f3-24f715c60de0', '32f55962-f9ea-b0c1-8233-6a3a1ea925d3', 1, '¬A ∧ ¬B', false),
('bbd1c1c2-8cf8-0bd1-2ad3-67d46bac5a8f', '32f55962-f9ea-b0c1-8233-6a3a1ea925d3', 2, 'A ∨ B', false),
('9cf41772-7068-0109-5c2a-f230a1d787a1', '32f55962-f9ea-b0c1-8233-6a3a1ea925d3', 3, '¬A → ¬B', false),
('3ba53ca8-f245-7f77-fa37-aa3a779b6e91', '32f55962-f9ea-b0c1-8233-6a3a1ea925d3', 4, '¬A ∨ ¬B', true),
('51363af4-1085-2c75-c894-9ca99ee946ee', 'ff2e8f1b-1c6a-b5bc-e2d6-4fa17f9f44ac', 1, 'A ∧ B', false),
('a5d2bc54-5500-f432-bc58-2bb33ed89710', 'ff2e8f1b-1c6a-b5bc-e2d6-4fa17f9f44ac', 2, '¬A → ¬B', false),
('32437245-074a-0b7c-1398-7f039d1851ba', 'ff2e8f1b-1c6a-b5bc-e2d6-4fa17f9f44ac', 3, '¬A ∧ ¬B', true),
('a53a7b27-08c8-5b62-383a-d383623bdb6e', 'ff2e8f1b-1c6a-b5bc-e2d6-4fa17f9f44ac', 4, '¬A ∨ ¬B', false),
('3fd8a212-2b2e-14f3-690e-cd0e8a84ff50', '05d57552-5918-a945-672c-8da410b72a10', 1, 'B → A', false),
('c378c575-2127-c5c0-5c61-ea15f711ceef', '05d57552-5918-a945-672c-8da410b72a10', 2, '¬A → ¬B', false),
('ec4daa90-e88f-4546-7e8a-473ee921e55c', '05d57552-5918-a945-672c-8da410b72a10', 3, 'A → ¬B', false),
('4f15614f-cba0-e42a-d1cf-0701105d8188', '05d57552-5918-a945-672c-8da410b72a10', 4, '¬B → ¬A', true),
('5feaa631-30fb-3662-22f5-6fbb16340e7c', 'ad1530d8-8c8e-7734-1ef6-45655dc909d1', 1, '¬A ∨ B', true),
('98ad0bcf-2fdc-c869-4629-22d32b65d05b', 'ad1530d8-8c8e-7734-1ef6-45655dc909d1', 2, 'A ∨ ¬B', false),
('62333cc6-17cd-919f-9834-cd846e0c50d0', 'ad1530d8-8c8e-7734-1ef6-45655dc909d1', 3, '¬A ∧ B', false),
('5805f059-c136-c524-2cc2-b9eb6d00fe33', 'ad1530d8-8c8e-7734-1ef6-45655dc909d1', 4, 'A ∧ ¬B', false),
('2b520b10-0fde-b239-d0bc-79bf6c1930a4', '37dec3cf-62ca-e145-e46a-548671e02e43', 1, 'Ha A, akkor nem B', false),
('54e69798-b1d0-51f0-50be-016e199b7fea', '37dec3cf-62ca-e145-e46a-548671e02e43', 2, 'Ha B, akkor A', true),
('fc59aa60-8566-7eb5-696b-61292d2a7e0b', '37dec3cf-62ca-e145-e46a-548671e02e43', 3, 'Ha nem A, akkor nem B', false),
('fbd7d6dd-1714-1979-76e1-7738a1e6654d', '37dec3cf-62ca-e145-e46a-548671e02e43', 4, 'Ha nem B, akkor nem A', false),
('0b67a174-7409-4527-121c-0684a33b9c7e', '4a57b4b1-c668-e885-4f17-d83387d5429c', 1, 'B → A', false),
('5b076875-ea67-f65d-bbb0-ab97ba6c2b27', '4a57b4b1-c668-e885-4f17-d83387d5429c', 2, 'A ↔ B', false),
('0514cf24-fd4e-25dc-ffeb-0dfe424c3141', '4a57b4b1-c668-e885-4f17-d83387d5429c', 3, '¬A → ¬B', false),
('9f162b85-b79a-8512-3cdc-e5bdd3561ce4', '4a57b4b1-c668-e885-4f17-d83387d5429c', 4, 'A → B', true),
('2346baef-0be9-840f-619b-78119c9b654b', 'a462813d-f355-b2c4-9e10-9846f0e7ed99', 1, 'A → B', false),
('ff12a21d-205b-21ef-a8bd-1646d9c31eeb', 'a462813d-f355-b2c4-9e10-9846f0e7ed99', 2, 'A ↔ B', false),
('5ffcdfc4-917c-5e81-a1a4-b11c1fd1da1c', 'a462813d-f355-b2c4-9e10-9846f0e7ed99', 3, '¬B → A', false),
('6e76fb7f-f751-1896-742a-950ec8300c2f', 'a462813d-f355-b2c4-9e10-9846f0e7ed99', 4, 'B → A', true),
('d745f7d9-7b72-015f-b4d3-d406c55aeab8', '1c03fe4b-53a4-d74c-dc9d-2694b6cd9c53', 1, 'A 3-mal való oszthatóság sem nem szükséges, sem nem elégséges a 6-tal való oszthatósághoz', false),
('4d6b8c71-aace-c6a8-c2c3-ca30e4f47a2b', '1c03fe4b-53a4-d74c-dc9d-2694b6cd9c53', 2, 'A 3-mal való oszthatóság szükséges, de nem elégséges a 6-tal való oszthatósághoz', true),
('ed7a5ade-36b3-970e-cee1-391e72942d71', '1c03fe4b-53a4-d74c-dc9d-2694b6cd9c53', 3, 'A 3-mal való oszthatóság elégséges, de nem szükséges a 6-tal való oszthatósághoz', false),
('bf53b329-982a-c9b8-ddf0-bee0ce26c540', '1c03fe4b-53a4-d74c-dc9d-2694b6cd9c53', 4, 'A 3-mal való oszthatóság szükséges és elégséges a 6-tal való oszthatósághoz', false),
('116da6c3-a689-71e4-89a2-02f9ab43d468', '32fc3892-61df-b77a-9922-288d4e6184ec', 1, '∀x ¬P(x)', false),
('1dd19f2e-3056-bb03-c3be-55a2ce2a0c71', '32fc3892-61df-b77a-9922-288d4e6184ec', 2, '¬∃x P(x)', false),
('84b03731-bd0b-245c-fdab-018170bdde10', '32fc3892-61df-b77a-9922-288d4e6184ec', 3, '∃x P(x)', false),
('db0e79f8-1fa0-9b2c-0b60-390a98926221', '32fc3892-61df-b77a-9922-288d4e6184ec', 4, '∃x ¬P(x)', true),
('85217615-6a64-bfcd-397e-33d1a8958d1f', '11b4eca8-f81b-c860-1adb-6d5108c88638', 1, '∀x ¬P(x)', true),
('ad52d5e8-95f9-4695-b2d9-6904e9d354c2', '11b4eca8-f81b-c860-1adb-6d5108c88638', 2, '∃x ¬P(x)', false),
('860c2377-038b-3982-7bcc-459ee6b2d124', '11b4eca8-f81b-c860-1adb-6d5108c88638', 3, '¬∀x P(x)', false),
('c067f307-444c-735f-a79c-efdefe742219', '11b4eca8-f81b-c860-1adb-6d5108c88638', 4, '∀x P(x)', false),
('89d13f10-6377-afdb-2584-445b39cb748d', '2ab66cbe-e5bf-0937-65d2-38fa344ee13f', 1, 'Egyetlen diák sem ért matematikát', false),
('8a9284fd-1bbe-b263-f7b7-081c2cafd8cf', '2ab66cbe-e5bf-0937-65d2-38fa344ee13f', 2, 'Van olyan diák, aki ért matematikát', false),
('9e4d02a3-9235-be0a-dae6-bcff9b95313c', '2ab66cbe-e5bf-0937-65d2-38fa344ee13f', 3, 'Nem minden diák ért matematikát, de legalább kettő igen', false),
('54011857-e93f-22a8-d0ad-515b07155f8f', '2ab66cbe-e5bf-0937-65d2-38fa344ee13f', 4, 'Van olyan diák, aki nem ért matematikát', true),
('01e542df-4278-4b1c-2d76-bff25cd6296e', '1c8e2b29-2cc2-7a74-1d84-11082416b9b7', 1, 'Legfeljebb két szám páros', true),
('7ecb978f-8b5e-bcdb-3dc0-bab307d8a37d', '1c8e2b29-2cc2-7a74-1d84-11082416b9b7', 2, 'Legfeljebb három szám páros', false),
('17caddd0-38ba-44bb-0623-6976bad94ec5', '1c8e2b29-2cc2-7a74-1d84-11082416b9b7', 3, 'Legalább három szám páratlan', false),
('5a278951-52d4-12c6-02cb-6453b936cc0e', '1c8e2b29-2cc2-7a74-1d84-11082416b9b7', 4, 'Pontosan két szám páros', false),
('1f524ff1-7c67-95e5-d3fb-70c7f39c60a7', '9100e210-5f7e-0012-0201-8379fa214525', 1, 'Az állítást egy példán igazoljuk', false),
('d1c0fe9a-cc4c-a242-2331-be1e04cc38a5', '9100e210-5f7e-0012-0201-8379fa214525', 2, 'Feltesszük az állítás tagadását, és ellentmondásra jutunk', true),
('8c199204-947a-4ac4-8cf7-be05b096e181', '9100e210-5f7e-0012-0201-8379fa214525', 3, 'Feltesszük az állítás megfordítását, és igazoljuk', false),
('770f37c4-f3a5-1b4d-b9bc-89b826395549', '9100e210-5f7e-0012-0201-8379fa214525', 4, 'Az állítást minden lehetséges esetre ellenőrizzük', false),
('c9be3a88-629d-c5cc-57d6-be6151a626e0', 'a3a93a78-c07a-6ffa-06af-f8d3f7fb5cfc', 1, 'Ha √2 = p/q (p és q relatív prímek), akkor p² = 2q², így p páros, p = 2r, ebből q² = 2r², tehát q is páros. Ez ellentmond annak, hogy p és q relatív prímek', true),
('6441218f-6a17-3dff-409b-2bb9a1097edf', 'a3a93a78-c07a-6ffa-06af-f8d3f7fb5cfc', 2, 'Ha √2 = p/q (p és q relatív prímek), akkor p² = 2q², így p páros, p = 2r, ebből q² = 2r², tehát q páratlan. Ez ellentmond annak, hogy p páros', false),
('69649af3-c847-b9ac-0059-54d4810bf1d0', 'a3a93a78-c07a-6ffa-06af-f8d3f7fb5cfc', 3, 'Ha √2 = p/q (p és q relatív prímek), akkor p² = 2q, így p páros, p = 2r, ebből q = 2r², tehát q páros. Ez ellentmond annak, hogy p és q relatív prímek', false),
('a05cfc39-b6bd-05e4-d660-fa5b0118f937', 'a3a93a78-c07a-6ffa-06af-f8d3f7fb5cfc', 4, 'Ha √2 = p/q (p és q relatív prímek), akkor p = 2q², így p páros, p = 2r, ebből q² = r, tehát q páros. Ez ellentmond annak, hogy p és q relatív prímek', false),
('56a0bee0-3a18-4036-e212-c59679c11512', '87ef0c8f-7882-8797-3d64-d402ad064f88', 1, 'Ha n tárgyat n + 1 dobozba helyezünk, van olyan doboz, amely üres', false),
('99af6770-9904-79e1-2e4c-a0e6de5c5477', '87ef0c8f-7882-8797-3d64-d402ad064f88', 2, 'Ha n + 1 tárgyat n dobozba helyezünk, van olyan doboz, amelyben legalább két tárgy van', true),
('c1997386-05f4-e716-8c0d-b22996864d7a', '87ef0c8f-7882-8797-3d64-d402ad064f88', 3, 'Ha n tárgyat n dobozba helyezünk, minden dobozban pontosan egy tárgy van', false),
('e3f500bf-0995-c839-cc74-44c2295d66f6', '87ef0c8f-7882-8797-3d64-d402ad064f88', 4, 'Ha n + 1 tárgyat n dobozba helyezünk, van olyan doboz, amelyben pontosan két tárgy van', false),
('1bb7f969-1c15-5da5-7a36-899ac74fa53f', 'cfafe1f9-3be6-e944-3c37-16d7752e0523', 1, 'Ha az állítás igaz minden páros n-re, akkor minden n természetes számra igaz', false),
('715ca2a3-27b0-b236-fdf8-3842fbdedd5a', 'cfafe1f9-3be6-e944-3c37-16d7752e0523', 2, 'Ha az állítás igaz n = 1-re (alapeset), és n = k-ra való igazságából következik n = k + 1-re is, akkor minden n természetes számra igaz', true),
('cf533df8-7eb0-c7fc-f2fc-6f56b2245ccc', 'cfafe1f9-3be6-e944-3c37-16d7752e0523', 3, 'Ha az állítás igaz n = 1-re és n = 2-re, akkor minden n természetes számra igaz', false),
('b9b07fd8-8fee-d4ce-3908-c9103ecb1a60', 'cfafe1f9-3be6-e944-3c37-16d7752e0523', 4, 'Ha az állítás igaz n = k-ra, akkor igaz n = k + 1-re is, alapeset nélkül', false),
('ac6d8a93-f1c2-23fb-0ee4-c71ff61c4a52', '50d85bbd-b68a-8e29-e481-3d0d73dd67eb', 1, 'Ha 1 + 2 + … + k = k(k + 1)/2, akkor 1 + 2 + … + k + (k + 1) = k(k + 1)/2 · (k + 1)', false),
('3fc7525a-08aa-0dfb-478b-85b04fa4d7cb', '50d85bbd-b68a-8e29-e481-3d0d73dd67eb', 2, 'Ha 1 + 2 + … + k = k(k + 1)/2, akkor 1 + 2 + … + k + (k + 1) = k(k + 1)/2 + (k + 1) = (k + 1)(k + 2)/2', true),
('f1676cad-8279-45b4-6652-5f5c889bf1eb', '50d85bbd-b68a-8e29-e481-3d0d73dd67eb', 3, 'Ha 1 + 2 + … + k = k(k + 1)/2, akkor 1 + 2 + … + k + (k + 1) = k(k + 1)/2 + k = k(k + 2)/2', false),
('9273c1ff-ab51-fe23-ded0-f5e6fc1b55e2', '50d85bbd-b68a-8e29-e481-3d0d73dd67eb', 4, 'Ha 1 + 2 + … + k = k(k + 1)/2, akkor 1 + 2 + … + k + (k + 1) = k(k + 1)/2 + (k + 1) = (k + 1)(k + 1)/2', false),
('c680da76-1319-d96b-2752-8eb95cba5015', '0b4f2d70-48f6-cdd1-3efe-e7dea05eecba', 1, 'Olyan logikai formula, amely változóinak minden értékére hamis', false),
('852845d0-bd84-b759-556c-b1ecc03fb583', '0b4f2d70-48f6-cdd1-3efe-e7dea05eecba', 2, 'Olyan logikai formula, amelynek értéke megegyezik a tagadásáéval', false),
('4d107937-266e-8065-bcf5-85082407849f', '0b4f2d70-48f6-cdd1-3efe-e7dea05eecba', 3, 'Olyan logikai formula, amely változóinak minden értékére igaz', true),
('8eab618f-5319-f33d-19b5-7efa3c8e0879', '0b4f2d70-48f6-cdd1-3efe-e7dea05eecba', 4, 'Olyan logikai formula, amely változóinak legalább egy értékére igaz', false),
('02c66db2-a2a9-4473-df2c-7125a583a463', 'b3fd4c2d-c211-1728-ab00-b6456ac28259', 1, 'A → ¬A', true),
('e63b23ef-0509-60c0-b7d4-439097cecbc9', 'b3fd4c2d-c211-1728-ab00-b6456ac28259', 2, 'A ∨ ¬A', false),
('01212403-c309-6175-14d9-6dfa898a8460', 'b3fd4c2d-c211-1728-ab00-b6456ac28259', 3, 'A → A', false),
('7ba2026b-8fa4-9533-e237-f565f38dd2b4', 'b3fd4c2d-c211-1728-ab00-b6456ac28259', 4, '¬(A ∧ ¬A)', false),
('14f63108-76b9-da53-7e70-c4a28d975df8', 'f15b56da-64cd-289b-2d18-6a151610a1ef', 1, 'A definíció és a tétel ugyanaz, csak a nevük más', false),
('8c4b1825-06fa-220c-0535-9089391b6737', 'f15b56da-64cd-289b-2d18-6a151610a1ef', 2, 'A tételt nem kell bizonyítani, a definíciót igen', false),
('63a85bca-96af-68d4-7e0f-a164b1a25d76', 'f15b56da-64cd-289b-2d18-6a151610a1ef', 3, 'A definíció elnevezést vezet be, a tételt bizonyítani kell', true),
('65f25476-168b-02cf-9872-e90fff17d2a0', 'f15b56da-64cd-289b-2d18-6a151610a1ef', 4, 'A definíciót bizonyítani kell, a tétel elnevezést vezet be', false),
('e7e0c03c-f627-a26e-4f09-b34a303db80e', '825b05f8-cc4f-3379-fca9-4cebf82192b7', 1, 'Egy fogalom elnevezését', false),
('67a7d638-f6c1-c251-204c-0ea010b92479', '825b05f8-cc4f-3379-fca9-4cebf82192b7', 2, 'Bizonyítás nélkül elfogadott alapállítást', true),
('2d38eb64-6595-b6b0-ae94-c93a1e0082ae', '825b05f8-cc4f-3379-fca9-4cebf82192b7', 3, 'Olyan tételt, amelyet bizonyítani kell', false),
('dcb5c92d-794a-69cc-8d7b-ce35b8b64621', '825b05f8-cc4f-3379-fca9-4cebf82192b7', 4, 'Olyan állítást, amely hamis', false),
('0de53a8b-8783-747b-7ea1-830dd66517c3', '51827e7b-39b8-05fe-421b-3748c0263460', 1, 'Ha egy háromszögben a² + b² = c², akkor a háromszög egyenlő szárú', false),
('90e8a5ee-cd5c-8f73-0d5b-114d8c25d5d5', '51827e7b-39b8-05fe-421b-3748c0263460', 2, 'Ha egy háromszögben a² + b² = c², akkor a háromszög c-vel szemközti szöge derékszög', true),
('9aa1059d-0016-bc3a-fc43-ee808ceb553e', '51827e7b-39b8-05fe-421b-3748c0263460', 3, 'Ha egy háromszög derékszögű, akkor a befogók négyzetösszege az átfogó négyzete', false),
('e258612b-b6f3-7239-7fb6-91b97fb4e9ea', '51827e7b-39b8-05fe-421b-3748c0263460', 4, 'Ha egy háromszögben a² + b² < c², akkor a háromszög derékszögű', false),
('c3ecb78b-3197-0849-9968-6709fcca5990', '859e64a8-22c3-88b2-ed69-05094df9c36a', 1, '∀', false),
('468249d1-0ee1-0374-e770-5c2a88bbe5ba', '859e64a8-22c3-88b2-ed69-05094df9c36a', 2, '∈', false),
('689d339d-89a7-05d9-6b02-418c4b842737', '859e64a8-22c3-88b2-ed69-05094df9c36a', 3, '∧', false),
('6e1d86e9-9856-651f-b50d-90d26e57e337', '859e64a8-22c3-88b2-ed69-05094df9c36a', 4, '∃', true),
('69eee612-9f34-dc28-e440-1bd2614fef67', '796b74b2-9ea2-35c4-5928-5d920fdd59c2', 1, 'Van olyan valós szám, amelynek négyzete negatív', false),
('3a9f649e-c2db-d3d3-3b50-6968fda58d8e', '796b74b2-9ea2-35c4-5928-5d920fdd59c2', 2, 'Minden valós számra igaz, hogy a négyzete nemnegatív', true),
('cded2688-2bef-6e0a-2ada-64cb749b9061', '796b74b2-9ea2-35c4-5928-5d920fdd59c2', 3, 'Van olyan valós szám, amelynek négyzete nemnegatív', false),
('bd3f960f-249c-f1bf-2e46-a55ece9105dd', '796b74b2-9ea2-35c4-5928-5d920fdd59c2', 4, 'Minden valós szám négyzete pozitív', false),
('a755b6e6-47bc-944e-fd70-3eb5ed10e9a8', '08c0cee0-68bb-a487-973b-5f94e3abb9b6', 1, 'A ∩ B ⊆ A ∪ B', true),
('ea36f14e-0f2c-c2ae-5803-6027a1ad551e', '08c0cee0-68bb-a487-973b-5f94e3abb9b6', 2, 'A ∪ B ⊆ A ∩ B', false),
('94143254-1cd8-2030-2ecf-f9156f162fb8', '08c0cee0-68bb-a487-973b-5f94e3abb9b6', 3, 'A ⊆ A ∩ B', false),
('aada98a2-bb47-6521-d064-a487e1840307', '08c0cee0-68bb-a487-973b-5f94e3abb9b6', 4, 'A ∩ B ⊆ A \ B', false),
('30d80a69-6606-4de9-7eda-8e031e94d5a0', '268429fe-887b-c7bf-c9d9-71ddf8236814', 1, '13', false),
('5180d46d-9e94-8137-a344-e1da970c565b', '268429fe-887b-c7bf-c9d9-71ddf8236814', 2, '10', false),
('0f209a40-bc20-8e5b-d46e-8b3faf60568e', '268429fe-887b-c7bf-c9d9-71ddf8236814', 3, '8', true),
('7f0b0528-b24c-0c26-b122-211ba1554b98', '268429fe-887b-c7bf-c9d9-71ddf8236814', 4, '3', false);
insert into public.oral_topics (slug, name, description, sort_order) values ('szamelmelet', 'Számelmélet', 'Oszthatóság, prímszámok, legnagyobb közös osztó, számrendszerek, kongruencia.', 2)
on conflict (slug) do update set name = excluded.name, description = excluded.description, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'a229bd4d-2817-6cfb-1608-881bdbcd8fe1', id, 'fogalom', 'Mit jelent az, hogy az a egész szám osztója a b egész számnak (a | b)?', null, 'Az a | b jelentése: b az a egész számú többszöröse. Például 3 | 12, mert 12 = 3 · 4.', 1 from public.oral_topics where slug = 'szamelmelet'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '2245c2e3-cee7-3551-8157-76e9954c5f96', id, 'fogalom', 'Melyik szám minden egész szám többszöröse, illetve melyik szám osztója minden egész számnak?', null, 'Mivel 0 = a · 0 minden a-ra, a 0 minden egész szám többszöröse. A 0 viszont nem osztója semmilyen nem nulla számnak.', 2 from public.oral_topics where slug = 'szamelmelet'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '79033985-0e03-2a34-8675-103139a1e530', id, 'fogalom', 'Mit nevezünk prímszámnak?', null, 'A 2 az egyetlen páros prím. Az 1 nem prím, mert csak egy pozitív osztója van.', 3 from public.oral_topics where slug = 'szamelmelet'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'fdbcafd7-15d4-ad44-5abd-830d5bf2c5fc', id, 'fogalom', 'Melyik állítás igaz az 1-es számra?', null, 'Az 1-nek egyetlen pozitív osztója van, ezért nem prím. Az összetett szám legalább három osztójú, ezért az 1 nem összetett.', 4 from public.oral_topics where slug = 'szamelmelet'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '3c4049d0-8bdb-34e5-49af-57835a261ac4', id, 'tetel', 'Mit mond ki a számelmélet alaptétele?', null, 'A tétel két részből áll: a felbontás létezik, és a sorrendtől eltekintve egyértelmű.', 5 from public.oral_topics where slug = 'szamelmelet'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'da959cf7-f21a-dfc3-9ac1-fd00bd112a7a', id, 'keplet', 'Ha n = p₁^a₁ · p₂^a₂ · … · pₖ^aₖ a prímtényezős felbontás, hány pozitív osztója van n-nek?', null, 'Egy osztóban minden pᵢ kitevője 0 és aᵢ között lehet, ez aᵢ + 1 lehetőség, a választások függetlenek.', 6 from public.oral_topics where slug = 'szamelmelet'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '95019a24-66cd-c367-6367-53efe94826d2', id, 'keplet', 'Hány pozitív osztója van a 360-nak?', null, '360 = 2³ · 3² · 5, ezért az osztók száma (3 + 1)(2 + 1)(1 + 1) = 24.', 7 from public.oral_topics where slug = 'szamelmelet'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '3294ff49-2f85-7cf0-df76-4cab234e2d2a', id, 'keplet', 'Mennyi a 28 pozitív osztóinak összege?', null, 'A 28 osztói: 1, 2, 4, 7, 14, 28. Ezek összege 56, ami kétszerese 28-nak, ezért a 28 tökéletes szám.', 8 from public.oral_topics where slug = 'szamelmelet'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'f01bfee1-9ddb-fa18-76f0-d65d16fd961c', id, 'fogalom', 'Mit nevezünk tökéletes számnak?', null, 'A 6 = 1 + 2 + 3 és a 28 = 1 + 2 + 4 + 7 + 14 tökéletes szám.', 9 from public.oral_topics where slug = 'szamelmelet'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '7e85271a-289d-fd72-5ede-940e4602376b', id, 'fogalom', 'Mit nevezünk két egész szám legnagyobb közös osztójának?', null, 'A legnagyobb közös osztó jele lnko(a; b) vagy (a; b).', 10 from public.oral_topics where slug = 'szamelmelet'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'dac01f43-8026-3447-17e7-ee7a42692759', id, 'fogalom', 'Mit nevezünk két pozitív egész szám legkisebb közös többszörösének?', null, 'A legkisebb közös többszörös jele lkkt(a; b) vagy [a; b].', 11 from public.oral_topics where slug = 'szamelmelet'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '5e6ed1db-44bc-6480-2698-0be4ac476ad7', id, 'keplet', 'Mi az összefüggés két pozitív egész szám legnagyobb közös osztója, legkisebb közös többszöröse és szorzata között?', null, 'A prímtényezős felbontásban az lnko a kisebb, az lkkt a nagyobb kitevőt veszi, így a kitevők összege a két szám kitevőinek összege.', 12 from public.oral_topics where slug = 'szamelmelet'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '10a111c0-69a4-9c0f-d09c-31035f98e46c', id, 'keplet', 'Mennyi a 84 és a 126 legnagyobb közös osztója, illetve legkisebb közös többszöröse?', null, '84 = 2² · 3 · 7 és 126 = 2 · 3² · 7. Az lnko 2 · 3 · 7 = 42, az lkkt 2² · 3² · 7 = 252, és 42 · 252 = 84 · 126.', 13 from public.oral_topics where slug = 'szamelmelet'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'af11a02f-1eea-62d2-0378-1944dd39ae8f', id, 'fogalom', 'Mikor nevezünk két egész számot relatív prímnek?', null, 'Relatív prím számok nem feltétlenül prímek, például a 8 és a 15 relatív prímek.', 14 from public.oral_topics where slug = 'szamelmelet'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'c58f200e-ef47-e432-2ade-395b3b388ce0', id, 'tetel', 'Mit állít az euklideszi algoritmus alapja?', null, 'Az a = b · q + r felbontásból következik, hogy a és b közös osztói megegyeznek b és r közös osztóival.', 15 from public.oral_topics where slug = 'szamelmelet'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'd2b8648e-78a3-36f9-8378-b587b8be2e68', id, 'keplet', 'Mennyi lnko(1071; 462) az euklideszi algoritmussal?', null, '1071 = 2 · 462 + 147, 462 = 3 · 147 + 21, 147 = 7 · 21. Az utolsó nem nulla maradék 21.', 16 from public.oral_topics where slug = 'szamelmelet'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'bb96a5c9-9361-4e77-7937-12902c15c104', id, 'bizonyitas', 'Miért igaz, hogy a = b · q + r esetén lnko(a; b) = lnko(b; r)?', null, 'A két pár közös osztói ugyanazok, ezért legnagyobb elemük is megegyezik.', 17 from public.oral_topics where slug = 'szamelmelet'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '48d572e7-e570-87e1-241c-0ca3582cb8bc', id, 'tetel', 'Melyik állítás igaz az osztóság tranzitivitására?', null, 'Ha b = a · k és c = b · m, akkor c = a · (k · m), tehát a | c.', 18 from public.oral_topics where slug = 'szamelmelet'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '106a1232-2693-226c-709b-386e9d951328', id, 'tetel', 'Mi igaz akkor, ha a | b és a | c?', null, 'Ha b = a · k és c = a · m, akkor b ± c = a · (k ± m).', 19 from public.oral_topics where slug = 'szamelmelet'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'd345c0ef-87a1-8a58-3a02-d9d9fac523df', id, 'keplet', 'Melyik a 3-mal való oszthatóság szabálya?', null, 'A 10 minden hatványa 1 maradékot ad 3-mal osztva, ezért a szám és a számjegyösszeg azonos maradékot ad.', 20 from public.oral_topics where slug = 'szamelmelet'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'b9132a60-efb5-0279-1a15-960827d4e366', id, 'keplet', 'Melyik a 9-cel való oszthatóság szabálya?', null, 'A 10 minden hatványa 1 maradékot ad 9-cel osztva, ezért a szám 9-es maradéka a számjegyösszeg maradéka.', 21 from public.oral_topics where slug = 'szamelmelet'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'e12693c3-b0f4-c19e-bcf5-5edc33137f9e', id, 'keplet', 'Melyik a 11-gyel való oszthatóság szabálya?', null, 'A 10 ≡ −1 (mod 11), ezért a 10 hatványai váltakozva 1 és −1 maradékot adnak.', 22 from public.oral_topics where slug = 'szamelmelet'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '0a2ea339-f328-499e-62dc-42ba602154e9', id, 'keplet', 'Melyik a 4-gyel való oszthatóság szabálya?', null, 'A 100 osztható 4-gyel, ezért csak az utolsó két számjegy számít.', 23 from public.oral_topics where slug = 'szamelmelet'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '0699c4dc-6066-b61e-ccbc-2ba9dcb70b8f', id, 'keplet', 'Melyik a 8-cal való oszthatóság szabálya?', null, 'A 1000 osztható 8-cal, ezért az utolsó három számjegy dönt.', 24 from public.oral_topics where slug = 'szamelmelet'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '12f35f2b-821a-ad4c-18a8-bded93f3aa31', id, 'keplet', 'Mikor osztható egy szám 6-tal?', null, 'A 6 = 2 · 3 és az 2, 3 relatív prímek, ezért a két oszthatóság együtt szükséges és elégséges.', 25 from public.oral_topics where slug = 'szamelmelet'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '016f76fc-032d-4492-2256-e1d6f985c1fd', id, 'fogalom', 'Mi a maradékos osztás tétele?', null, 'A maradék nemnegatív és kisebb az osztónál, a hányados és a maradék egyértelmű.', 26 from public.oral_topics where slug = 'szamelmelet'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '2be7b8a2-87aa-6b59-777e-10e108e9b8bf', id, 'fogalom', 'Mikor mondjuk, hogy a ≡ b (mod m)?', null, 'Két szám pontosan akkor kongruens m-mel, ha m-mel osztva ugyanazt a maradékot adják.', 27 from public.oral_topics where slug = 'szamelmelet'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '60650c12-9084-9aa9-f016-68cce0015944', id, 'tetel', 'Két páratlan szám összege milyen paritású?', null, '(2k + 1) + (2m + 1) = 2(k + m + 1) páros.', 28 from public.oral_topics where slug = 'szamelmelet'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'b771ceaa-6264-1798-618c-1c5e741f05d1', id, 'bizonyitas', 'Mi bizonyítja, hogy három egymást követő egész szám szorzata osztható 6-tal?', null, 'Mivel a szorzatban van páros tényező és 3-mal osztható tényező is, a szorzat osztható 2-vel és 3-mal. Relatív prím osztók szorzata is osztja.', 29 from public.oral_topics where slug = 'szamelmelet'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '0efc4285-15a6-ce37-82f5-9b8f80d8173f', id, 'tetel', 'Két egymást követő egész szám legnagyobb közös osztója mennyi?', null, 'Ha d | n és d | n + 1, akkor d | (n + 1) − n = 1, tehát d = 1.', 30 from public.oral_topics where slug = 'szamelmelet'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '739b8b06-79b4-5206-ac04-a62ea649b104', id, 'bizonyitas', 'Hogyan bizonyítjuk Euklidész tételét, hogy végtelen sok prímszám van?', null, 'A szorzat + 1 minden pᵢ-vel 1 maradékot ad. Ha prím, új prímet kaptunk, ha összetett, van prímosztója, amely nem lehet egyik pᵢ sem.', 31 from public.oral_topics where slug = 'szamelmelet'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '83b6c14c-afea-f863-65b0-0f614d06edf1', id, 'tetel', 'Mit állít az összetett számok legkisebb prímosztójáról szóló tétel?', null, 'Ha n = a · b és 1 < a ≤ b, akkor a² ≤ n, tehát a ≤ √n, és a legkisebb prímosztó nem nagyobb ennél.', 32 from public.oral_topics where slug = 'szamelmelet'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'f732d1ff-10fa-7d61-c4b5-d338bbc67c6a', id, 'keplet', 'Elég-e a 97 prímségének eldöntéséhez a 2, 3, 5, 7 prímekkel való oszthatóságot vizsgálni?', null, 'Elég a √97 ≈ 9,85-nél nem nagyobb prímeket vizsgálni: 2, 3, 5, 7. A 97 egyikkel sem osztható, tehát prím.', 33 from public.oral_topics where slug = 'szamelmelet'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'da72bfd5-df5a-cc80-bf14-bdf1a1ac3869', id, 'fogalom', 'Mi az Eratoszthenész-féle szita lényege?', null, 'A szita sorban a 2, 3, 5, … prímek többszöröseit húzza ki, az 1-et is.', 34 from public.oral_topics where slug = 'szamelmelet'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '4a2142f9-79a9-0aad-ba10-2aea47d61273', id, 'keplet', 'Hány prímszám van 100-ig?', null, '100-ig a prímek: 2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37, 41, 43, 47, 53, 59, 61, 67, 71, 73, 79, 83, 89, 97, összesen 25.', 35 from public.oral_topics where slug = 'szamelmelet'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '15a4d810-dd73-65be-9230-2e0e9b7eeba0', id, 'tetel', 'Hány páros prímszám van?', null, 'Minden páros szám osztható 2-vel, ezért csak a 2 lehet prím a párosak közül.', 36 from public.oral_topics where slug = 'szamelmelet'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'dd9bada2-3cfa-ba08-bbdf-6f5645eb36f0', id, 'fogalom', 'Mit nevezünk négyzetszámnak?', null, 'Négyzetszám például a 49 = 7².', 37 from public.oral_topics where slug = 'szamelmelet'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'c8969ab1-e740-6cd5-bdbe-38fd312e0f6b', id, 'tetel', 'Melyik tulajdonsága jellemző a négyzetszámokra az osztók számát illetően?', null, 'A négyzetszámban minden prím kitevője páros, így (a + 1) tényezők páratlanok, szorzatuk is páratlan.', 38 from public.oral_topics where slug = 'szamelmelet'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'def859d5-bcfe-709c-7b88-c3857e69254a', id, 'keplet', 'Mi az n! végződő nullái számának képlete?', null, 'A nullák számát az 5 kitevője határozza meg a felbontásban, mert a 2 többször előfordul. Ez Legendre képlete.', 39 from public.oral_topics where slug = 'szamelmelet'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'f33c8a20-ccb4-1ffa-28dc-f52c50cdbc42', id, 'keplet', 'Hány nullára végződik a 100! szám?', null, '⌊100/5⌋ + ⌊100/25⌋ = 20 + 4 = 24.', 40 from public.oral_topics where slug = 'szamelmelet'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '44cbcf59-f1a3-bce6-e32c-89672ca78f0b', id, 'keplet', 'Mi a 45 kettes számrendszerbeli alakja?', null, '45 = 32 + 8 + 4 + 1 = 2⁵ + 2³ + 2² + 2⁰, ezért 101101.', 41 from public.oral_topics where slug = 'szamelmelet'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'df789f7d-ad69-33cb-451a-7826d6477ad0', id, 'keplet', 'Mi a 37 kettes számrendszerbeli alakja?', null, '37 = 32 + 4 + 1 = 2⁵ + 2² + 2⁰, ezért 100101.', 42 from public.oral_topics where slug = 'szamelmelet'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '4d5cdfbb-1524-349d-6f92-0f3501702b7d', id, 'fogalom', 'Mit jelent a bₙ₋₁…b₁b₀ jelsorozat a g alapú számrendszerben?', null, 'A számjegyek helyi értéke az alap hatványa, a legkisebb helyi érték a g⁰ = 1.', 43 from public.oral_topics where slug = 'szamelmelet'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '3dd26634-b57e-70df-86cd-020a3bf7d622', id, 'fogalom', 'Melyik racionális szám tizedes tört alakja véges, ha egyszerűsített p/q alakban írjuk fel?', null, 'Ha q = 2^a · 5^b, akkor a tört 10 hatványa nevezőjű törtté bővíthető.', 44 from public.oral_topics where slug = 'szamelmelet'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'b2322915-460f-0074-b45d-9edfbea131b6', id, 'keplet', 'Melyik tört tizedes alakja végtelen szakaszos?', null, 'A 7 prímtényezője nem 2 vagy 5, a többi nevező csak 2 és 5 prímtényezőt tartalmaz.', 45 from public.oral_topics where slug = 'szamelmelet'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'd2078809-5977-2aec-0565-a0c91be178e6', id, 'tetel', 'Mit állít √p irracionalitásáról a tétel, ha p prímszám?', null, 'Ha √p = a/b lenne, akkor p · b² = a², így p | a, majd p | b, ami ellentmond annak, hogy az a/b tört egyszerűsített alakú.', 46 from public.oral_topics where slug = 'szamelmelet'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '911ff3ae-e945-fb94-1d38-434aafcf0830', id, 'fogalom', 'Mit nevezünk racionális számnak?', null, 'A racionális számok tizedes alakja véges vagy végtelen szakaszos.', 47 from public.oral_topics where slug = 'szamelmelet'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'cd9f287c-5ffd-ddd5-f8d7-2d4f0862eede', id, 'fogalom', 'Hogyan nevezzük azokat a valós számokat, amelyek tizedes tört alakja végtelen és nem szakaszos?', null, 'Az irracionális számok nem írhatók fel két egész szám hányadosaként, például √2 és π.', 48 from public.oral_topics where slug = 'szamelmelet'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '16eece4a-aa22-708b-8a83-df301a9bcbbf', id, 'fogalom', 'Hogyan írható fel a 0,(3) szakaszos tizedes tört közönséges törtként?', null, 'Ha x = 0,333…, akkor 10x − x = 3, így x = 3/9 = 1/3.', 49 from public.oral_topics where slug = 'szamelmelet'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '0290c018-78ca-3bd0-763e-8f81fdd24263', id, 'keplet', 'Mi a 0,2(4) szakaszos tizedes tört közönséges tört alakja?', null, 'x = 0,2444…; 100x − 10x = 24,444… − 2,444… = 22, tehát x = 22/90 = 11/45.', 50 from public.oral_topics where slug = 'szamelmelet'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '7e12ea70-e553-2d1b-987f-0093e5419f69', id, 'fogalom', 'Mely x egész számokra igaz, hogy 17 ≡ x (mod 5)?', null, 'A 17 öttel osztva 2 maradékot ad, ezért az x is 2 maradékot ad 5-tel osztva.', 51 from public.oral_topics where slug = 'szamelmelet'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '1104e55b-eb39-e125-ccce-7e1ad12387c0', id, 'keplet', 'Mennyi a 7²⁰²⁶ utolsó számjegye?', null, 'A 7 hatványainak utolsó számjegye 7, 9, 3, 1 sorrendben ismétlődik. A 2026 = 4 · 506 + 2, ezért a második elem, 9.', 52 from public.oral_topics where slug = 'szamelmelet'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '2eab0591-38fb-a820-2975-81503be493c5', id, 'keplet', 'Milyen maradékot ad 7⁵⁰ 6-tal osztva?', null, '7 ≡ 1 (mod 6), ezért 7⁵⁰ ≡ 1⁵⁰ = 1 (mod 6).', 53 from public.oral_topics where slug = 'szamelmelet'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'ac35edb1-8f30-ea8e-7694-21d6b7d1785f', id, 'fogalom', 'Mi a legnagyobb közös osztója a 0-nak és a 0-tól különböző a számnak?', null, 'Minden szám osztója a 0-nak, és a közös osztók közül a legnagyobb az |a|.', 54 from public.oral_topics where slug = 'szamelmelet'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '1c392deb-488d-31e3-96b3-9fbf612aa38f', id, 'fogalom', 'Mit mondhatunk két páros szám szorzatáról?', null, '(2k)(2m) = 4km, ezért osztható 4-gyel.', 55 from public.oral_topics where slug = 'szamelmelet'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '0583dc58-77e8-14f1-b4dd-9992e6271626', id, 'tetel', 'Mit állíthatunk egy páratlan szám négyzetének 8-cal való osztási maradékáról?', null, '(2k + 1)² = 4k(k + 1) + 1, és k(k + 1) páros, ezért a szám 8-cal osztva 1 maradékot ad.', 56 from public.oral_topics where slug = 'szamelmelet'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '03fba981-3e81-3d9d-1b37-90f8b23edf63', id, 'bizonyitas', 'Hogyan bizonyítjuk, hogy a páratlan szám négyzete 8-cal osztva 1 maradékot ad?', null, 'Két egymást követő szám szorzata páros, ezért 4k(k + 1) osztható 8-cal.', 57 from public.oral_topics where slug = 'szamelmelet'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'aba36b2d-4a42-3804-2535-fdbfd37b2b24', id, 'fogalom', 'Mennyi a d(n) osztószám-függvény értéke, ha n prímszám?', null, 'Egy prímnek két pozitív osztója van: 1 és önmaga.', 58 from public.oral_topics where slug = 'szamelmelet'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'a6b26c23-8f17-325d-2ed1-491f6f906739', id, 'fogalom', 'Mi a legkisebb pozitív összetett szám?', null, 'Az összetett szám legalább három pozitív osztójú. A 2 és a 3 prím, a 4 osztói 1, 2, 4.', 59 from public.oral_topics where slug = 'szamelmelet'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '5f01bf06-1ae9-899c-662b-405cac1df3a6', id, 'keplet', 'Mi az első olyan pozitív egész szám, amely osztható 2, 3, 4, 5, 6, 7, 8, 9 és 10 mindegyikével?', null, 'lkkt(1; 2; …; 10) = 2³ · 3² · 5 · 7 = 2520.', 60 from public.oral_topics where slug = 'szamelmelet'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'd88288b9-ffdd-e922-ecf1-18adfe896131', id, 'keplet', 'Hány pozitív osztója van a 100-nak?', null, '100 = 2² · 5², tehát (2 + 1)(2 + 1) = 9 osztója van.', 61 from public.oral_topics where slug = 'szamelmelet'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '24933beb-b6ab-1c4e-4626-2b9fb479ba82', id, 'keplet', 'Mennyi lnko(48; 180)?', null, '48 = 2⁴ · 3 és 180 = 2² · 3² · 5. A közös részben 2² · 3 = 12.', 62 from public.oral_topics where slug = 'szamelmelet'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'd9af8d1d-06d5-1b6f-531b-dfb879b520a3', id, 'keplet', 'Mennyi lkkt(12; 18; 30)?', null, '12 = 2² · 3, 18 = 2 · 3², 30 = 2 · 3 · 5. A legnagyobb kitevők: 2² · 3² · 5 = 180.', 63 from public.oral_topics where slug = 'szamelmelet'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'c89aef36-64e3-6e3a-8ce0-0862bb144f52', id, 'keplet', 'Egy téglalap oldalai 84 cm és 126 cm. Legfeljebb mekkora oldalú négyzetekkel lehet kirakni hézag és vágás nélkül?', null, 'A négyzet oldala közös osztó, a legnagyobb közös osztó 42.', 64 from public.oral_topics where slug = 'szamelmelet'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'b35e5861-7624-70be-4ff1-bd06dd532fb6', id, 'keplet', 'Két busz 12, illetve 18 percenként indul egy megállóból, és most együtt indultak. Hány perc múlva indulnak legközelebb együtt?', null, 'A közös indulások ideje a 12 és 18 közös többszöröse, a legkisebb 36.', 65 from public.oral_topics where slug = 'szamelmelet'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '8ba9e3a0-d8d2-b5fc-5e38-8af88aa778f9', id, 'keplet', 'Hány olyan pozitív egész szám van 1 és 100 között, amely osztható 3-mal vagy 5-tel?', null, '⌊100/3⌋ + ⌊100/5⌋ − ⌊100/15⌋ = 33 + 20 − 6 = 47.', 66 from public.oral_topics where slug = 'szamelmelet'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'cf03763a-7a3f-147e-de75-6f2b899bf909', id, 'fogalom', 'Mi az n! (n faktoriális) értelmezése pozitív egész n-re?', null, 'A 0! definíció szerint 1.', 67 from public.oral_topics where slug = 'szamelmelet'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'ff383b24-b5d4-1d70-64a3-a7b7b67def81', id, 'tetel', 'Igaz-e, hogy két egymást követő egész szám négyzete közt mindig van négyzetszám?', null, 'Ha n² < m² < (n + 1)², akkor n < m < n + 1, ami egész m-re lehetetlen.', 68 from public.oral_topics where slug = 'szamelmelet'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
delete from public.oral_question_options where question_id in ('a229bd4d-2817-6cfb-1608-881bdbcd8fe1','2245c2e3-cee7-3551-8157-76e9954c5f96','79033985-0e03-2a34-8675-103139a1e530','fdbcafd7-15d4-ad44-5abd-830d5bf2c5fc','3c4049d0-8bdb-34e5-49af-57835a261ac4','da959cf7-f21a-dfc3-9ac1-fd00bd112a7a','95019a24-66cd-c367-6367-53efe94826d2','3294ff49-2f85-7cf0-df76-4cab234e2d2a','f01bfee1-9ddb-fa18-76f0-d65d16fd961c','7e85271a-289d-fd72-5ede-940e4602376b','dac01f43-8026-3447-17e7-ee7a42692759','5e6ed1db-44bc-6480-2698-0be4ac476ad7','10a111c0-69a4-9c0f-d09c-31035f98e46c','af11a02f-1eea-62d2-0378-1944dd39ae8f','c58f200e-ef47-e432-2ade-395b3b388ce0','d2b8648e-78a3-36f9-8378-b587b8be2e68','bb96a5c9-9361-4e77-7937-12902c15c104','48d572e7-e570-87e1-241c-0ca3582cb8bc','106a1232-2693-226c-709b-386e9d951328','d345c0ef-87a1-8a58-3a02-d9d9fac523df','b9132a60-efb5-0279-1a15-960827d4e366','e12693c3-b0f4-c19e-bcf5-5edc33137f9e','0a2ea339-f328-499e-62dc-42ba602154e9','0699c4dc-6066-b61e-ccbc-2ba9dcb70b8f','12f35f2b-821a-ad4c-18a8-bded93f3aa31','016f76fc-032d-4492-2256-e1d6f985c1fd','2be7b8a2-87aa-6b59-777e-10e108e9b8bf','60650c12-9084-9aa9-f016-68cce0015944','b771ceaa-6264-1798-618c-1c5e741f05d1','0efc4285-15a6-ce37-82f5-9b8f80d8173f','739b8b06-79b4-5206-ac04-a62ea649b104','83b6c14c-afea-f863-65b0-0f614d06edf1','f732d1ff-10fa-7d61-c4b5-d338bbc67c6a','da72bfd5-df5a-cc80-bf14-bdf1a1ac3869','4a2142f9-79a9-0aad-ba10-2aea47d61273','15a4d810-dd73-65be-9230-2e0e9b7eeba0','dd9bada2-3cfa-ba08-bbdf-6f5645eb36f0','c8969ab1-e740-6cd5-bdbe-38fd312e0f6b','def859d5-bcfe-709c-7b88-c3857e69254a','f33c8a20-ccb4-1ffa-28dc-f52c50cdbc42','44cbcf59-f1a3-bce6-e32c-89672ca78f0b','df789f7d-ad69-33cb-451a-7826d6477ad0','4d5cdfbb-1524-349d-6f92-0f3501702b7d','3dd26634-b57e-70df-86cd-020a3bf7d622','b2322915-460f-0074-b45d-9edfbea131b6','d2078809-5977-2aec-0565-a0c91be178e6','911ff3ae-e945-fb94-1d38-434aafcf0830','cd9f287c-5ffd-ddd5-f8d7-2d4f0862eede','16eece4a-aa22-708b-8a83-df301a9bcbbf','0290c018-78ca-3bd0-763e-8f81fdd24263','7e12ea70-e553-2d1b-987f-0093e5419f69','1104e55b-eb39-e125-ccce-7e1ad12387c0','2eab0591-38fb-a820-2975-81503be493c5','ac35edb1-8f30-ea8e-7694-21d6b7d1785f','1c392deb-488d-31e3-96b3-9fbf612aa38f','0583dc58-77e8-14f1-b4dd-9992e6271626','03fba981-3e81-3d9d-1b37-90f8b23edf63','aba36b2d-4a42-3804-2535-fdbfd37b2b24','a6b26c23-8f17-325d-2ed1-491f6f906739','5f01bf06-1ae9-899c-662b-405cac1df3a6','d88288b9-ffdd-e922-ecf1-18adfe896131','24933beb-b6ab-1c4e-4626-2b9fb479ba82','d9af8d1d-06d5-1b6f-531b-dfb879b520a3','c89aef36-64e3-6e3a-8ce0-0862bb144f52','b35e5861-7624-70be-4ff1-bd06dd532fb6','8ba9e3a0-d8d2-b5fc-5e38-8af88aa778f9','cf03763a-7a3f-147e-de75-6f2b899bf909','ff383b24-b5d4-1d70-64a3-a7b7b67def81');
insert into public.oral_question_options (id, question_id, position, text, is_correct) values
('fb396ca6-dec9-509d-d2f3-12744237550c', 'a229bd4d-2817-6cfb-1608-881bdbcd8fe1', 1, 'Van olyan c egész szám, amelyre b = a + c', false),
('70545d3f-7546-654a-9d1e-704d0650d007', 'a229bd4d-2817-6cfb-1608-881bdbcd8fe1', 2, 'Van olyan c pozitív egész szám, amelyre a = b + c', false),
('44b27d82-bf4c-eaf7-20d3-932325db58da', 'a229bd4d-2817-6cfb-1608-881bdbcd8fe1', 3, 'Van olyan c egész szám, amelyre b = a · c', true),
('e235a347-cfe0-b361-16cc-e69a5c403174', 'a229bd4d-2817-6cfb-1608-881bdbcd8fe1', 4, 'Van olyan c egész szám, amelyre a = b · c', false),
('e21a766f-5bef-9d1d-200b-eca4464b34ce', '2245c2e3-cee7-3551-8157-76e9954c5f96', 1, 'Az 1 minden egész szám többszöröse, a 0 osztója minden egész számnak', false),
('88fd7251-41ef-2c32-ffe4-645060a5dc8b', '2245c2e3-cee7-3551-8157-76e9954c5f96', 2, 'A 0 minden egész szám osztója, az 1 többszöröse minden egész számnak', false),
('b6f018ce-ba38-d1fc-72a0-429baf84c1a0', '2245c2e3-cee7-3551-8157-76e9954c5f96', 3, 'Az 1 minden egész szám osztója és többszöröse is', false),
('70171b1c-12e3-0c1e-f3f4-9a3150a56a80', '2245c2e3-cee7-3551-8157-76e9954c5f96', 4, 'A 0 minden egész szám többszöröse, az 1 osztója minden egész számnak', true),
('299334ec-291b-2017-0c4c-cd14d6c93009', '79033985-0e03-2a34-8675-103139a1e530', 1, 'Olyan pozitív egész számot, amelynek csak az 1 az osztója', false),
('7ee8c555-6536-5638-8b0f-2b3b44494e14', '79033985-0e03-2a34-8675-103139a1e530', 2, 'Olyan páratlan számot, amely csak önmagával osztható', false),
('3b331902-2b22-79f6-7e20-a8d07e7f24b1', '79033985-0e03-2a34-8675-103139a1e530', 3, 'Olyan 1-nél nagyobb egész számot, amelynek pontosan két pozitív osztója van: az 1 és önmaga', true),
('87bf0338-cce8-cf69-0110-69b367e7a4b5', '79033985-0e03-2a34-8675-103139a1e530', 4, 'Olyan 1-nél nagyobb egész számot, amelynek pontosan három pozitív osztója van', false),
('286067d1-8f0a-bffa-b22e-0959ba1bbddf', 'fdbcafd7-15d4-ad44-5abd-830d5bf2c5fc', 1, 'Összetett szám', false),
('96fb6caf-0a76-779c-e52b-2c1736394a82', 'fdbcafd7-15d4-ad44-5abd-830d5bf2c5fc', 2, 'Prímszám is és összetett szám is', false),
('e74cdab4-d178-87ad-e3ae-6f6a9ddd885d', 'fdbcafd7-15d4-ad44-5abd-830d5bf2c5fc', 3, 'Nem prím és nem összetett szám', true),
('6c3e24d3-7388-f74a-86d4-556425b1a4a1', 'fdbcafd7-15d4-ad44-5abd-830d5bf2c5fc', 4, 'Prímszám', false),
('ebe5a981-c051-573d-6101-78a728ea9055', '3c4049d0-8bdb-34e5-49af-57835a261ac4', 1, 'Minden páros szám felírható két prímszám összegeként', false),
('a0d0628f-37cb-33f8-10d3-877a3baf9659', '3c4049d0-8bdb-34e5-49af-57835a261ac4', 2, 'Minden 1-nél nagyobb egész szám felírható prímszámok szorzataként, de a felbontás nem egyértelmű', false),
('6ad13511-aced-d7d0-6c1d-b037d1eb763e', '3c4049d0-8bdb-34e5-49af-57835a261ac4', 3, 'Minden 1-nél nagyobb egész szám a tényezők sorrendjétől eltekintve egyértelműen felírható prímszámok szorzataként', true),
('5a3ffdc2-759c-bc3b-8c43-66aeffdd11c4', '3c4049d0-8bdb-34e5-49af-57835a261ac4', 4, 'Minden 1-nél nagyobb egész szám felírható két prímszám szorzataként', false),
('3dad97c2-dd04-f4d7-9dae-f6fe8af4eecb', 'da959cf7-f21a-dfc3-9ac1-fd00bd112a7a', 1, '(a₁ − 1)(a₂ − 1)…(aₖ − 1)', false),
('23ae2664-2d9c-a029-2d6a-2f9499e8d9ca', 'da959cf7-f21a-dfc3-9ac1-fd00bd112a7a', 2, '(a₁ + 1)(a₂ + 1)…(aₖ + 1)', true),
('71515748-b544-4745-38cf-1a12f0271a61', 'da959cf7-f21a-dfc3-9ac1-fd00bd112a7a', 3, 'a₁ · a₂ · … · aₖ', false),
('71e9c31f-df09-79d2-353e-c5a5e4a81926', 'da959cf7-f21a-dfc3-9ac1-fd00bd112a7a', 4, 'a₁ + a₂ + … + aₖ + 1', false),
('9cb13d62-caa0-0364-90b0-10da65d29017', '95019a24-66cd-c367-6367-53efe94826d2', 1, '24', true),
('5f90627a-9d24-d888-835e-abf32742794d', '95019a24-66cd-c367-6367-53efe94826d2', 2, '18', false),
('16008f52-2a07-9282-2e5f-3d0224050d3b', '95019a24-66cd-c367-6367-53efe94826d2', 3, '30', false),
('017c5f1a-791e-a648-39cd-4737e025bc4e', '95019a24-66cd-c367-6367-53efe94826d2', 4, '12', false),
('69dd7e52-6b87-6e98-8f5d-562b106cdfcd', '3294ff49-2f85-7cf0-df76-4cab234e2d2a', 1, '56', true),
('1738336d-00ff-cea1-ed8a-a95ae41e4a1e', '3294ff49-2f85-7cf0-df76-4cab234e2d2a', 2, '28', false),
('135b2da5-9af6-5c0e-ca88-b2826f8d7fde', '3294ff49-2f85-7cf0-df76-4cab234e2d2a', 3, '42', false),
('0727f2e1-1272-1008-19a5-5ec52ace04c1', '3294ff49-2f85-7cf0-df76-4cab234e2d2a', 4, '60', false),
('12d226c9-3901-0119-e0f8-c0048a738d0c', 'f01bfee1-9ddb-fa18-76f0-d65d16fd961c', 1, 'Olyan pozitív egész számot, amely egyenlő a nála kisebb pozitív osztóinak összegével', true),
('7b492ed5-b2b5-0b2b-9300-7e24bc10c9c8', 'f01bfee1-9ddb-fa18-76f0-d65d16fd961c', 2, 'Olyan pozitív egész számot, amely egyenlő az összes pozitív osztójának összegével', false),
('59ae5ba6-03fc-f3e7-1311-4d27040bdd79', 'f01bfee1-9ddb-fa18-76f0-d65d16fd961c', 3, 'Olyan pozitív egész számot, amelynek pontosan két osztója van', false),
('97f014ca-74ac-eb87-2a77-9a3bee847ba0', 'f01bfee1-9ddb-fa18-76f0-d65d16fd961c', 4, 'Olyan pozitív egész számot, amely négyzetszám', false),
('e8af616f-eea4-ab63-b1a2-e6c719645fc4', '7e85271a-289d-fd72-5ede-940e4602376b', 1, 'A közös pozitív osztóik közül a legnagyobbat', true),
('f2948a0f-f608-c09a-5f5c-f0ccce82a7a9', '7e85271a-289d-fd72-5ede-940e4602376b', 2, 'A közös többszöröseik közül a legkisebbet', false),
('cbb86f7f-3916-f6f0-ee97-878136f09b51', '7e85271a-289d-fd72-5ede-940e4602376b', 3, 'Az osztóik összegét', false),
('ad9c007a-97f7-65e7-632d-8e0d71948b80', '7e85271a-289d-fd72-5ede-940e4602376b', 4, 'A két szám szorzatának egy osztóját', false),
('a6b946d8-9fe8-1a4c-dcfb-9e622833b7c1', 'dac01f43-8026-3447-17e7-ee7a42692759', 1, 'A közös osztóik közül a legnagyobbat', false),
('56df4ddd-3748-66f0-fc8d-fcf9b0fa4a7e', 'dac01f43-8026-3447-17e7-ee7a42692759', 2, 'A két szám szorzatát', false),
('dd4d8546-1b2c-93c8-b421-035d505004a7', 'dac01f43-8026-3447-17e7-ee7a42692759', 3, 'A két szám összegét', false),
('f09899da-ce50-52c6-d0ec-b7af8eec2021', 'dac01f43-8026-3447-17e7-ee7a42692759', 4, 'A közös pozitív többszöröseik közül a legkisebbet', true),
('0109cf3f-8233-9c53-1099-3235ca9935f4', '5e6ed1db-44bc-6480-2698-0be4ac476ad7', 1, 'lnko(a; b) · lkkt(a; b) = a · b', true),
('176aebd8-e24d-3213-9c2e-c4862bc312bf', '5e6ed1db-44bc-6480-2698-0be4ac476ad7', 2, 'lnko(a; b) + lkkt(a; b) = a + b', false),
('159bb72c-0e2a-4960-2323-9e9db91f667e', '5e6ed1db-44bc-6480-2698-0be4ac476ad7', 3, 'lnko(a; b) · lkkt(a; b) = a + b', false),
('9360fdca-ae44-f339-0d8b-9f9254e94e20', '5e6ed1db-44bc-6480-2698-0be4ac476ad7', 4, 'lkkt(a; b) = lnko(a; b) · a · b', false),
('4756c1f4-20c0-27f4-4094-4f4cb6122579', '10a111c0-69a4-9c0f-d09c-31035f98e46c', 1, 'lnko = 42, lkkt = 504', false),
('b3862125-187e-3c63-8da6-5cb17254e89a', '10a111c0-69a4-9c0f-d09c-31035f98e46c', 2, 'lnko = 21, lkkt = 252', false),
('8e23dcea-4d82-0675-c64f-4f28c9ffc836', '10a111c0-69a4-9c0f-d09c-31035f98e46c', 3, 'lnko = 42, lkkt = 252', true),
('19555f64-211e-3492-641d-f39326fe2753', '10a111c0-69a4-9c0f-d09c-31035f98e46c', 4, 'lnko = 21, lkkt = 504', false),
('5d8bf0fe-58c4-847e-dd74-6b5ecc4add12', 'af11a02f-1eea-62d2-0378-1944dd39ae8f', 1, 'Ha mindkettő prímszám', false),
('4daa7afa-5e11-a42c-c1bd-300551ff1893', 'af11a02f-1eea-62d2-0378-1944dd39ae8f', 2, 'Ha legkisebb közös többszörösük 1', false),
('7d43a036-8f32-2814-558c-ab318b4fa38a', 'af11a02f-1eea-62d2-0378-1944dd39ae8f', 3, 'Ha egyiknek sincs osztója', false),
('ec98979d-a596-690d-e867-12c365278bf4', 'af11a02f-1eea-62d2-0378-1944dd39ae8f', 4, 'Ha legnagyobb közös osztójuk 1', true),
('aa0b8422-d61d-93c4-3dae-7b2c9c196d81', 'c58f200e-ef47-e432-2ade-395b3b388ce0', 1, 'lnko(a; b) = lnko(a + b; r), ahol r az a-nak b-vel való osztási maradéka', false),
('25707ba9-5bd7-6b77-e650-116ee78aeac0', 'c58f200e-ef47-e432-2ade-395b3b388ce0', 2, 'lnko(a; b) = lnko(b; r), ahol r az a-nak b-vel való osztási maradéka', true),
('ae564e14-3475-1a69-17bd-1cc7a46f61b1', 'c58f200e-ef47-e432-2ade-395b3b388ce0', 3, 'lnko(a; b) = lnko(a; r), ahol r az a-nak b-vel való osztási maradéka', false),
('493ec702-cd47-7b49-df2b-d69a6ae036d2', 'c58f200e-ef47-e432-2ade-395b3b388ce0', 4, 'lnko(a; b) = lnko(b; q), ahol q az a-nak b-vel való osztási hányadosa', false),
('5f3ba052-ea66-85ab-53da-760e1aaca186', 'd2b8648e-78a3-36f9-8378-b587b8be2e68', 1, '42', false),
('e972065d-403a-5987-aef0-7519b5dd227b', 'd2b8648e-78a3-36f9-8378-b587b8be2e68', 2, '7', false),
('eb54eb59-5927-5cc4-b61e-8dc82dff7a07', 'd2b8648e-78a3-36f9-8378-b587b8be2e68', 3, '3', false),
('b6d42372-dcf4-fa3a-b151-22412bb2487e', 'd2b8648e-78a3-36f9-8378-b587b8be2e68', 4, '21', true),
('a3c24c50-7888-a018-8993-cb2bc757ade6', 'bb96a5c9-9361-4e77-7937-12902c15c104', 1, 'Mert minden közös osztó d-re d | a és d | b esetén d | r = a − b · q, és ha d | b és d | r, akkor d | a = b · q + r', true),
('5cb7c137-a96c-a9a8-b59a-96af05aafa56', 'bb96a5c9-9361-4e77-7937-12902c15c104', 2, 'Mert minden közös osztó d-re d | a és d | b esetén d | r = a + b · q, és ha d | b és d | r, akkor d | a = b · q − r', false),
('0cdf7ae2-e674-b1f6-1794-823e883bbd0f', 'bb96a5c9-9361-4e77-7937-12902c15c104', 3, 'Mert d | a és d | b esetén d | r = a · b · q, és ha d | b és d | r, akkor d | a', false),
('edbfaaee-1010-31b9-ea70-cee5c684c53e', 'bb96a5c9-9361-4e77-7937-12902c15c104', 4, 'Mert d | a és d | b esetén d | q, ezért d | r', false),
('c019a0a5-b48d-6549-e71c-be77fd007305', '48d572e7-e570-87e1-241c-0ca3582cb8bc', 1, 'Ha a | b és a | c, akkor b | c', false),
('367fc34d-4407-b016-69c2-f613d14471b0', '48d572e7-e570-87e1-241c-0ca3582cb8bc', 2, 'Ha a | c és b | c, akkor a | b', false),
('bd4aadd1-a684-f2f4-6f1a-615861692ea1', '48d572e7-e570-87e1-241c-0ca3582cb8bc', 3, 'Ha a | b és b | c, akkor c | a', false),
('64367fef-279c-bbbc-4258-8ead556d2c70', '48d572e7-e570-87e1-241c-0ca3582cb8bc', 4, 'Ha a | b és b | c, akkor a | c', true),
('29ad42b8-d6c1-eec1-592d-a8c5846808bc', '106a1232-2693-226c-709b-386e9d951328', 1, 'b | c', false),
('5daec71b-890e-4098-6159-229a13fe6e35', '106a1232-2693-226c-709b-386e9d951328', 2, 'a | (b + c), de a b − c nem feltétlenül osztható a-val', false),
('c0f7ee44-9753-6c92-c5c0-4ee396808688', '106a1232-2693-226c-709b-386e9d951328', 3, 'a | (b + c) és a | (b − c)', true),
('06832912-346b-d882-8a6d-e911d20e9a72', '106a1232-2693-226c-709b-386e9d951328', 4, 'a | (b · c), de a b + c nem feltétlenül osztható a-val', false),
('d3774f8a-77ce-d6ad-c51e-bc2b68221cf0', 'd345c0ef-87a1-8a58-3a02-d9d9fac523df', 1, 'A szám osztható 3-mal, ha az utolsó számjegye osztható 3-mal', false),
('5c23e3d0-5c93-edb4-0f4a-458db9fefa1d', 'd345c0ef-87a1-8a58-3a02-d9d9fac523df', 2, 'A szám osztható 3-mal, ha az utolsó két számjegyéből alkotott szám osztható 3-mal', false),
('bf31ddfd-30c3-af53-a937-fbd5fda1a9e0', 'd345c0ef-87a1-8a58-3a02-d9d9fac523df', 3, 'A szám osztható 3-mal, ha a számjegyei váltakozó előjellel vett összege osztható 3-mal', false),
('e050599b-d799-a9b9-a977-9c4e2af2de2c', 'd345c0ef-87a1-8a58-3a02-d9d9fac523df', 4, 'A szám osztható 3-mal, ha a számjegyeinek összege osztható 3-mal', true),
('0813cb19-159c-faea-699e-62394838ebd3', 'b9132a60-efb5-0279-1a15-960827d4e366', 1, 'A szám osztható 9-cel, ha az utolsó számjegye 0 vagy 9', false),
('6d7b96cc-1b4d-fbe9-d9e6-482d651b6309', 'b9132a60-efb5-0279-1a15-960827d4e366', 2, 'A szám osztható 9-cel, ha a számjegyei váltakozó előjellel vett összege osztható 9-cel', false),
('1a0c7634-ad72-812e-4900-fb64d34bc00d', 'b9132a60-efb5-0279-1a15-960827d4e366', 3, 'A szám osztható 9-cel, ha a számjegyeinek összege osztható 9-cel', true),
('c043b5e5-29d2-c7a7-39d4-02d844c95b35', 'b9132a60-efb5-0279-1a15-960827d4e366', 4, 'A szám osztható 9-cel, ha a számjegyeinek összege osztható 3-mal', false),
('7b9fbdf0-bf07-4ed8-6203-e527b65cea0b', 'e12693c3-b0f4-c19e-bcf5-5edc33137f9e', 1, 'A szám osztható 11-gyel, ha az utolsó két számjegyéből alkotott szám osztható 11-gyel', false),
('2f2fd0ec-5214-b3af-9ca0-fbe17348fc01', 'e12693c3-b0f4-c19e-bcf5-5edc33137f9e', 2, 'A szám osztható 11-gyel, ha az utolsó számjegye 1', false),
('04f21a67-9e8f-b00a-225b-edf973423071', 'e12693c3-b0f4-c19e-bcf5-5edc33137f9e', 3, 'A szám osztható 11-gyel, ha számjegyeinek váltakozó előjelű összege osztható 11-gyel', true),
('4c7449ee-81fe-ded1-9633-fe15fdab97fc', 'e12693c3-b0f4-c19e-bcf5-5edc33137f9e', 4, 'A szám osztható 11-gyel, ha számjegyeinek összege osztható 11-gyel', false),
('98e31eee-106d-9f44-34db-280be34da72c', '0a2ea339-f328-499e-62dc-42ba602154e9', 1, 'A szám osztható 4-gyel, ha az utolsó három számjegyéből alkotott szám osztható 4-gyel', false),
('1c12b6a8-a280-6a20-c7ba-b7940d76b49a', '0a2ea339-f328-499e-62dc-42ba602154e9', 2, 'A szám osztható 4-gyel, ha a számjegyeinek összege osztható 4-gyel', false),
('e0e59c14-2382-94f5-517b-efb6c809297c', '0a2ea339-f328-499e-62dc-42ba602154e9', 3, 'A szám osztható 4-gyel, ha az utolsó két számjegyéből alkotott szám osztható 4-gyel', true),
('376d83e6-76be-5967-4c38-20d9f6cb81ff', '0a2ea339-f328-499e-62dc-42ba602154e9', 4, 'A szám osztható 4-gyel, ha az utolsó számjegye osztható 4-gyel', false),
('cf036622-15f4-1f04-bfd2-468cc548939a', '0699c4dc-6066-b61e-ccbc-2ba9dcb70b8f', 1, 'A szám osztható 8-cal, ha az utolsó három számjegyéből alkotott szám osztható 8-cal', true),
('dee17a73-635e-78a2-4431-b208754f22f8', '0699c4dc-6066-b61e-ccbc-2ba9dcb70b8f', 2, 'A szám osztható 8-cal, ha az utolsó két számjegyéből alkotott szám osztható 8-cal', false),
('277a3f2f-1739-b88b-e3e2-b2a05e5104f0', '0699c4dc-6066-b61e-ccbc-2ba9dcb70b8f', 3, 'A szám osztható 8-cal, ha az utolsó számjegye osztható 8-cal', false),
('5f5a919f-2fa0-b47c-eabe-2b81263107a5', '0699c4dc-6066-b61e-ccbc-2ba9dcb70b8f', 4, 'A szám osztható 8-cal, ha a számjegyeinek összege osztható 8-cal', false),
('ea4c57a9-d999-9776-91f9-5a0b2b6ba5f3', '12f35f2b-821a-ad4c-18a8-bded93f3aa31', 1, 'Ha a számjegyeinek összege osztható 6-tal', false),
('35c1c1ab-5622-98a4-3d8e-ca3e120548c1', '12f35f2b-821a-ad4c-18a8-bded93f3aa31', 2, 'Ha páros és osztható 3-mal', true),
('0049831a-2397-bef6-8526-986c8e1887ce', '12f35f2b-821a-ad4c-18a8-bded93f3aa31', 3, 'Ha páros vagy osztható 3-mal', false),
('b0daa420-8a91-578d-6dac-9b83514b1682', '12f35f2b-821a-ad4c-18a8-bded93f3aa31', 4, 'Ha osztható 2-vel és 4-gyel', false),
('5210f331-d1e4-98ad-3ed7-16e6727f0551', '016f76fc-032d-4492-2256-e1d6f985c1fd', 1, 'Minden a és b pozitív egész esetén létezik q és r egész, hogy a = b · q + r és r < 0', false),
('0f340cf0-4bd7-c511-96df-d7f3aaaaf03a', '016f76fc-032d-4492-2256-e1d6f985c1fd', 2, 'Minden a és b pozitív egész esetén a = b · q, ha r = 0, különben nem írható fel', false),
('0aac5400-f102-65f9-3497-40be20dfe5bd', '016f76fc-032d-4492-2256-e1d6f985c1fd', 3, 'Minden a egész és b pozitív egész esetén egyértelműen létezik q és r egész, hogy a = b · q + r és 0 ≤ r < b', true),
('f92e5ffb-dd39-5437-aeaa-ee9fde31e91a', '016f76fc-032d-4492-2256-e1d6f985c1fd', 4, 'Minden a egész és b pozitív egész esetén létezik q és r egész, hogy a = b · q + r és 0 < r ≤ b', false),
('0b24e1c2-9818-9806-2397-b30d44c458a0', '2be7b8a2-87aa-6b59-777e-10e108e9b8bf', 1, 'Ha m | (a − b)', true),
('6fec3c8f-399b-95a7-acc3-6ad0e9be1d39', '2be7b8a2-87aa-6b59-777e-10e108e9b8bf', 2, 'Ha m | (a + b)', false),
('091c8f1a-ff99-054a-94ab-0370765dd4c5', '2be7b8a2-87aa-6b59-777e-10e108e9b8bf', 3, 'Ha a − b = m', false),
('531dc1da-4868-528a-b0f0-4eb5aac0a7ea', '2be7b8a2-87aa-6b59-777e-10e108e9b8bf', 4, 'Ha a · b osztható m-mel', false),
('962cf0ef-b1e2-201b-a3d5-ba93a4c162a2', '60650c12-9084-9aa9-f016-68cce0015944', 1, 'Páros', true),
('89c7885b-e0dc-e95f-8bb9-b2608801cf24', '60650c12-9084-9aa9-f016-68cce0015944', 2, 'Páratlan', false),
('f7efd33b-1568-d64f-e80b-0fbce96c1722', '60650c12-9084-9aa9-f016-68cce0015944', 3, 'Páros vagy páratlan, a számoktól függően', false),
('3c6206ee-3f78-f75d-a414-9f7c2861070e', '60650c12-9084-9aa9-f016-68cce0015944', 4, 'Mindig osztható 4-gyel', false),
('f7bbf5d6-9f97-f128-713f-8fb0a5d623ad', 'b771ceaa-6264-1798-618c-1c5e741f05d1', 1, 'Három egymást követő szám között van páros és van 4-gyel osztható, ezért a szorzat osztható 6-tal', false),
('928ed176-3af3-b7c2-ef6e-32dc23d666ac', 'b771ceaa-6264-1798-618c-1c5e741f05d1', 2, 'Három egymást követő szám összege osztható 6-tal, ezért a szorzat is', false),
('c835ab3a-b273-4931-2feb-455e27a79847', 'b771ceaa-6264-1798-618c-1c5e741f05d1', 3, 'Három egymást követő szám között van 6-tal osztható, ezért a szorzat is', false),
('f72e8b85-1a32-47c4-7f96-c532b65936ac', 'b771ceaa-6264-1798-618c-1c5e741f05d1', 4, 'Három egymást követő szám között van páros, és van 3-mal osztható, a 2 és a 3 relatív prím, ezért a szorzat osztható 6-tal', true),
('096f552a-bcf7-27e6-4e86-ace8e8213b91', '0efc4285-15a6-ce37-82f5-9b8f80d8173f', 1, 'A nagyobb szám', false),
('d908a4ba-5a09-2ff2-98fb-314f3707209f', '0efc4285-15a6-ce37-82f5-9b8f80d8173f', 2, '1', true),
('9962f887-00e1-c388-9826-2ffef26077a8', '0efc4285-15a6-ce37-82f5-9b8f80d8173f', 3, '2', false),
('592f5915-625d-6e1e-d06c-0401ce0fc5b1', '0efc4285-15a6-ce37-82f5-9b8f80d8173f', 4, 'A kisebb szám', false),
('8289c08c-f1db-d878-b7c0-e47e9d8bf611', '739b8b06-79b4-5206-ac04-a62ea649b104', 1, 'Tegyük fel, hogy csak p₁, …, pₙ prímek vannak. A p₁ · … · pₙ − 1 szám minden pᵢ-vel osztható, ezért nincs új prímosztója, ellentmondás', false),
('7800d997-1620-075b-c26f-5ae193bef164', '739b8b06-79b4-5206-ac04-a62ea649b104', 2, 'Tegyük fel, hogy csak p₁, …, pₙ prímek vannak. A p₁ + … + pₙ + 1 szám egyik pᵢ-vel sem osztható, ezért van új prímosztója, ellentmondás', false),
('9fd71809-7422-899c-b68d-4f82d1b01d3c', '739b8b06-79b4-5206-ac04-a62ea649b104', 3, 'Tegyük fel, hogy csak p₁, …, pₙ prímek vannak. A p₁ · … · pₙ szám összetett, ezért van új prímosztója, ellentmondás', false),
('e4e5b9bd-681f-1efc-2098-462915b527d4', '739b8b06-79b4-5206-ac04-a62ea649b104', 4, 'Tegyük fel, hogy csak p₁, …, pₙ prímek vannak. A p₁ · … · pₙ + 1 szám egyik pᵢ-vel sem osztható, ezért van új prímosztója, ellentmondás', true),
('81da0fd6-f1d8-e4e3-7135-8c706c3382f0', '83b6c14c-afea-f863-65b0-0f614d06edf1', 1, 'Ha n összetett szám, akkor van olyan prímosztója, amely nagyobb n/2-nél', false),
('6858c3b3-0246-d26a-9f2b-b5f59e7d6a98', '83b6c14c-afea-f863-65b0-0f614d06edf1', 2, 'Ha n összetett szám, akkor minden prímosztója nagyobb √n-nél', false),
('5beb1802-3534-0afb-e5d4-da7e9e788767', '83b6c14c-afea-f863-65b0-0f614d06edf1', 3, 'Ha n összetett szám, akkor van olyan prímosztója, amely pontosan √n', false),
('3afbad86-5831-2601-5220-7fcfddf9821a', '83b6c14c-afea-f863-65b0-0f614d06edf1', 4, 'Ha n összetett szám, akkor van olyan prímosztója, amely nem nagyobb √n-nél', true),
('58a7baa2-5f96-f2db-2c97-40c1e74538a6', 'f732d1ff-10fa-7d61-c4b5-d338bbc67c6a', 1, 'Igen, mert √97 < 10, és a 97 egyikkel sem osztható', true),
('9010887b-0999-1a59-2b55-fe0bfae03e3e', 'f732d1ff-10fa-7d61-c4b5-d338bbc67c6a', 2, 'Nem, a 11-gyel is meg kell vizsgálni', false),
('4ccef1ee-8d76-9909-692f-557ce6eb47a4', 'f732d1ff-10fa-7d61-c4b5-d338bbc67c6a', 3, 'Igen, de csak a 2 és a 3 szükséges', false),
('4482f170-b459-6feb-75c5-ee8759bcec70', 'f732d1ff-10fa-7d61-c4b5-d338bbc67c6a', 4, 'Nem, minden 97-nél kisebb prímmel meg kell vizsgálni', false),
('2958695f-d238-3386-a177-05b52ef161c4', 'da72bfd5-df5a-cc80-bf14-bdf1a1ac3869', 1, 'Egy adott határig minden harmadik számot kihúzunk', false),
('97ff8723-7c99-5120-79c1-64a5880d4b6e', 'da72bfd5-df5a-cc80-bf14-bdf1a1ac3869', 2, 'Egy adott határig az összetett számokat kihúzzuk a prímek többszöröseinek törlésével, a megmaradt számok a prímek', true),
('9de6fb7d-c558-723b-6448-f6eae046ee0a', 'da72bfd5-df5a-cc80-bf14-bdf1a1ac3869', 3, 'Egy adott határig a prímeket kihúzzuk, a megmaradók az összetett számok', false),
('42528dd6-e415-1a1c-096d-cf5329e9b9a2', 'da72bfd5-df5a-cc80-bf14-bdf1a1ac3869', 4, 'Egy adott határig csak a páratlan számokat tartjuk meg', false),
('ca3ec723-d07c-9418-317c-57369b0bdb57', '4a2142f9-79a9-0aad-ba10-2aea47d61273', 1, '25', true),
('736bdcd0-e4ba-00fa-6d4b-19d7b41adab7', '4a2142f9-79a9-0aad-ba10-2aea47d61273', 2, '24', false),
('4d2d1727-ae96-f772-37a7-e45106ada780', '4a2142f9-79a9-0aad-ba10-2aea47d61273', 3, '26', false),
('a5330fba-7d1d-df87-d97e-9d09d5ff1a77', '4a2142f9-79a9-0aad-ba10-2aea47d61273', 4, '30', false),
('45e8933c-6b23-17d9-d6d3-f01c4a967ed5', '15a4d810-dd73-65be-9230-2e0e9b7eeba0', 1, 'Pontosan egy, a 2', true),
('f1f3b1cf-64ec-8add-903d-4ada4da54887', '15a4d810-dd73-65be-9230-2e0e9b7eeba0', 2, 'Egy sincs', false),
('448ef993-36ba-d201-b485-10fbfbf62adf', '15a4d810-dd73-65be-9230-2e0e9b7eeba0', 3, 'Pontosan kettő, a 2 és a 4', false),
('be9a09f0-8b5b-06a2-e271-120d144c0b41', '15a4d810-dd73-65be-9230-2e0e9b7eeba0', 4, 'Végtelen sok', false),
('3128a6ac-7bac-be74-23cb-deb40483fc2b', 'dd9bada2-3cfa-ba08-bbdf-6f5645eb36f0', 1, 'Egy páros szám négyzetét', false),
('3d87cef2-098f-2275-cd0d-671686878ce4', 'dd9bada2-3cfa-ba08-bbdf-6f5645eb36f0', 2, 'Két egymást követő prím szorzatát', false),
('73516c73-ee89-1cac-c146-aa19f0d7a6a8', 'dd9bada2-3cfa-ba08-bbdf-6f5645eb36f0', 3, 'Egy szám kétszeresét', false),
('7ddc0527-86f7-5d8b-a4e9-b531385bc9b1', 'dd9bada2-3cfa-ba08-bbdf-6f5645eb36f0', 4, 'Egy egész szám négyzetét', true),
('93af7e11-c514-72d1-0613-e412a3b405ed', 'c8969ab1-e740-6cd5-bdbe-38fd312e0f6b', 1, 'Osztóik száma páros', false),
('99646feb-fc4b-4c66-36a2-7454bdca0141', 'c8969ab1-e740-6cd5-bdbe-38fd312e0f6b', 2, 'Osztóik száma mindig 3', false),
('8a822685-a3b3-c73e-358f-be32c25bec91', 'c8969ab1-e740-6cd5-bdbe-38fd312e0f6b', 3, 'Osztóik száma mindig prím', false),
('6ea99258-e6ad-bbc4-2167-83bb3747fad7', 'c8969ab1-e740-6cd5-bdbe-38fd312e0f6b', 4, 'Osztóik száma páratlan', true),
('b760fdaf-cb54-38b9-f0c6-1cec738267e1', 'def859d5-bcfe-709c-7b88-c3857e69254a', 1, '⌊n/10⌋ + ⌊n/100⌋ + …', false),
('1a5c0dc9-409d-8553-15e5-50dc7603e348', 'def859d5-bcfe-709c-7b88-c3857e69254a', 2, '⌊n/5⌋ · ⌊n/25⌋ · …', false),
('90ed6b99-977f-6098-c374-459e75709b71', 'def859d5-bcfe-709c-7b88-c3857e69254a', 3, '⌊n/5⌋ + ⌊n/25⌋ + ⌊n/125⌋ + …', true),
('92e6d5fc-73d1-a261-dcdd-73441fbf7b98', 'def859d5-bcfe-709c-7b88-c3857e69254a', 4, '⌊n/2⌋ + ⌊n/4⌋ + ⌊n/8⌋ + …', false),
('48f2f342-8e43-d4eb-488a-86b7557cf66e', 'f33c8a20-ccb4-1ffa-28dc-f52c50cdbc42', 1, '22', false),
('a14d08c9-67a6-1133-45ee-57348da22b9c', 'f33c8a20-ccb4-1ffa-28dc-f52c50cdbc42', 2, '24', true),
('995f4803-c64d-e5dd-5c2a-491034bcbbd9', 'f33c8a20-ccb4-1ffa-28dc-f52c50cdbc42', 3, '20', false),
('d0bf5ca3-cb4a-227a-7579-b51489c4f981', 'f33c8a20-ccb4-1ffa-28dc-f52c50cdbc42', 4, '25', false),
('d50dc3eb-1ab3-623d-b6d7-1de607416888', '44cbcf59-f1a3-bce6-e32c-89672ca78f0b', 1, '101101', true),
('166b1e74-c9b3-4bc8-6583-7fd91513fd7f', '44cbcf59-f1a3-bce6-e32c-89672ca78f0b', 2, '100101', false),
('6a7a52b4-a949-da0c-5497-d2d0d7804bef', '44cbcf59-f1a3-bce6-e32c-89672ca78f0b', 3, '101011', false),
('8a8e0016-3dd8-c147-530b-e25a384466c0', '44cbcf59-f1a3-bce6-e32c-89672ca78f0b', 4, '110101', false),
('91d9afcc-2448-10c1-f45c-474bafb8c832', 'df789f7d-ad69-33cb-451a-7826d6477ad0', 1, '110001', false),
('823d7a21-9d09-6307-b102-b2dfe334b743', 'df789f7d-ad69-33cb-451a-7826d6477ad0', 2, '100101', true),
('dd922c70-a315-a4fb-dd83-5b74ef52f266', 'df789f7d-ad69-33cb-451a-7826d6477ad0', 3, '101001', false),
('e73eed15-d67e-c1bb-b857-6fbeef6058bb', 'df789f7d-ad69-33cb-451a-7826d6477ad0', 4, '100011', false),
('89fbc9d1-232c-6226-80d5-f2ba53ef7fbb', '4d5cdfbb-1524-349d-6f92-0f3501702b7d', 1, 'bₙ₋₁ · n + … + b₁ · 2 + b₀', false),
('80ccb117-f8f0-5fd3-c324-5af76ee8b07b', '4d5cdfbb-1524-349d-6f92-0f3501702b7d', 2, 'bₙ₋₁ + … + b₁ + b₀', false),
('60cd724b-2d62-a7ed-8e0c-26fdc0c6ce44', '4d5cdfbb-1524-349d-6f92-0f3501702b7d', 3, 'bₙ₋₁ · g + … + b₁ · g + b₀', false),
('3cf58df2-63f2-b61d-ce55-58d2fd569d09', '4d5cdfbb-1524-349d-6f92-0f3501702b7d', 4, 'bₙ₋₁ · gⁿ⁻¹ + … + b₁ · g + b₀', true),
('06ce48b7-1453-9f9b-bb98-429420afc9c0', '3dd26634-b57e-70df-86cd-020a3bf7d622', 1, 'Ha p páros', false),
('70528b3c-e5fb-ccf2-c68c-f942f44d03bb', '3dd26634-b57e-70df-86cd-020a3bf7d622', 2, 'Ha q páros', false),
('4fb1783a-245e-b617-551d-54a4190b3a53', '3dd26634-b57e-70df-86cd-020a3bf7d622', 3, 'Ha q prímtényezői között csak a 2 és az 5 szerepel', true),
('992c18ee-6dbd-426e-1039-95fbe232bce3', '3dd26634-b57e-70df-86cd-020a3bf7d622', 4, 'Ha q prím', false),
('27e2073b-f6c4-bc7a-8f6c-509da57e2580', 'b2322915-460f-0074-b45d-9edfbea131b6', 1, '1/7', true),
('afb8f75f-6007-d0d6-9700-6800767c0d72', 'b2322915-460f-0074-b45d-9edfbea131b6', 2, '3/8', false),
('06a90ee7-ba7b-9849-8582-bf1ae8dab60f', 'b2322915-460f-0074-b45d-9edfbea131b6', 3, '7/20', false),
('db12603a-4572-b980-e9b4-26239a260192', 'b2322915-460f-0074-b45d-9edfbea131b6', 4, '9/25', false),
('88952279-3b18-aad0-32ca-f6a61f2ebf8d', 'd2078809-5977-2aec-0565-a0c91be178e6', 1, 'Minden p prímre √p irracionális', true),
('01bc77b2-1027-6b25-b5bd-81624628ca58', 'd2078809-5977-2aec-0565-a0c91be178e6', 2, 'Csak p = 2 esetén irracionális', false),
('6ad36432-1ea3-18f9-9378-cf947c67e882', 'd2078809-5977-2aec-0565-a0c91be178e6', 3, 'Csak p > 100 esetén irracionális', false),
('d664c54a-f4bd-0f73-c172-cbd8657f560f', 'd2078809-5977-2aec-0565-a0c91be178e6', 4, 'Minden p prímre √p racionális', false),
('f1334858-f99c-6f9a-e759-7d9c1e0f9ca7', '911ff3ae-e945-fb94-1d38-434aafcf0830', 1, 'Olyan számot, amelynek tizedes tört alakja véges', false),
('a46bd2d0-ea90-caf7-094d-224152414b77', '911ff3ae-e945-fb94-1d38-434aafcf0830', 2, 'Olyan számot, amely felírható két prím hányadosaként', false),
('edaed2f0-5d0f-9e9b-3c5f-e25792c536d3', '911ff3ae-e945-fb94-1d38-434aafcf0830', 3, 'Olyan számot, amely egész szám négyzetgyöke', false),
('39f306bb-a513-9ce6-4c44-57972dc20986', '911ff3ae-e945-fb94-1d38-434aafcf0830', 4, 'Olyan számot, amely felírható két egész szám hányadosaként, ahol a nevező nem 0', true),
('4aa3053e-2eed-157d-f394-82affa762730', 'cd9f287c-5ffd-ddd5-f8d7-2d4f0862eede', 1, 'Racionális számok', false),
('f68ea18a-c5c8-a112-cb62-cb38fd8fc94a', 'cd9f287c-5ffd-ddd5-f8d7-2d4f0862eede', 2, 'Egész számok', false),
('b6f6a80e-e1d7-21f3-61fb-6a23a4d09b56', 'cd9f287c-5ffd-ddd5-f8d7-2d4f0862eede', 3, 'Természetes számok', false),
('f62d46b1-ca0f-8a21-3f40-1e1db613e5ea', 'cd9f287c-5ffd-ddd5-f8d7-2d4f0862eede', 4, 'Irracionális számok', true),
('a34b9523-ac6a-2eae-60d5-1dde0d5587bb', '16eece4a-aa22-708b-8a83-df301a9bcbbf', 1, '3/9,9', false),
('17419833-4ceb-c147-3ca2-b9e6ec1e9914', '16eece4a-aa22-708b-8a83-df301a9bcbbf', 2, '33/100', false),
('e716e666-921c-5c08-1aa1-4be2a0eedc3c', '16eece4a-aa22-708b-8a83-df301a9bcbbf', 3, '1/3', true),
('37aa7f92-0835-7c6c-8223-198f67e6ba30', '16eece4a-aa22-708b-8a83-df301a9bcbbf', 4, '3/10', false),
('694cec92-d736-56d0-90c3-55e6dbe2843c', '0290c018-78ca-3bd0-763e-8f81fdd24263', 1, '12/50', false),
('c2c81b16-5136-a354-3573-b25a4c7e735b', '0290c018-78ca-3bd0-763e-8f81fdd24263', 2, '24/99', false),
('7c60b680-8dfa-351d-af0b-fffef004b695', '0290c018-78ca-3bd0-763e-8f81fdd24263', 3, '11/45', true),
('8c25e485-fb20-f5d2-83df-403234e101f4', '0290c018-78ca-3bd0-763e-8f81fdd24263', 4, '22/90', false),
('92c420b5-ac75-0864-d283-30781c4f2a40', '7e12ea70-e553-2d1b-987f-0093e5419f69', 1, 'Pontosan azokra, amelyek 5-tel osztva 17-et adnak', false),
('3383c0d6-96bc-63cd-9f5d-c2b43e5ba46b', '7e12ea70-e553-2d1b-987f-0093e5419f69', 2, 'Pontosan azokra, amelyek 5-tel osztva 2 maradékot adnak, például 2, 7, 12, −3', true),
('598278f0-4911-9758-b2ef-42067b01c4e4', '7e12ea70-e553-2d1b-987f-0093e5419f69', 3, 'Csak az x = 2 számra', false),
('57168f3d-74fb-93f4-ae0e-3ad190d98022', '7e12ea70-e553-2d1b-987f-0093e5419f69', 4, 'Pontosan azokra, amelyek 5-tel osztva 3 maradékot adnak, például 3, 8, 13', false),
('d78a0254-9f65-971a-ba3c-9a1196362586', '1104e55b-eb39-e125-ccce-7e1ad12387c0', 1, '7', false),
('b40b3aaa-8e00-7065-9c3d-d6b327525b0c', '1104e55b-eb39-e125-ccce-7e1ad12387c0', 2, '3', false),
('2c4d7345-22dc-0136-5c35-e8a6f31f6274', '1104e55b-eb39-e125-ccce-7e1ad12387c0', 3, '1', false),
('7a0f00e6-4232-59fc-b8a6-97a2c4013248', '1104e55b-eb39-e125-ccce-7e1ad12387c0', 4, '9', true),
('cb59d325-e0dc-f599-5c41-6a84458885a8', '2eab0591-38fb-a820-2975-81503be493c5', 1, '3', false),
('964e0d60-c6b0-294c-ba28-d631a379b634', '2eab0591-38fb-a820-2975-81503be493c5', 2, '5', false),
('220178c9-dec3-cfba-202f-96fadd5e2c2b', '2eab0591-38fb-a820-2975-81503be493c5', 3, '1', true),
('18f94618-ab11-276f-1b07-846c27da9e0c', '2eab0591-38fb-a820-2975-81503be493c5', 4, '0', false),
('6a4ece15-02e9-7bb2-a9e7-5a5b0af5c1b5', 'ac35edb1-8f30-ea8e-7694-21d6b7d1785f', 1, 'a²', false),
('1d7b1ab2-f078-e02a-e6e3-3415ab4c30f0', 'ac35edb1-8f30-ea8e-7694-21d6b7d1785f', 2, '|a|', true),
('87731cfb-698f-4328-be3f-15a51523b7cf', 'ac35edb1-8f30-ea8e-7694-21d6b7d1785f', 3, '0', false),
('3e43d524-612f-9649-3bf6-6a074ee8a2c5', 'ac35edb1-8f30-ea8e-7694-21d6b7d1785f', 4, '1', false),
('28e8fd59-9515-07a5-ad6d-ab687fb03e5e', '1c392deb-488d-31e3-96b3-9fbf612aa38f', 1, 'Páratlan', false),
('f0b0aaa5-a6b8-b8c4-52c0-43c03d2a3704', '1c392deb-488d-31e3-96b3-9fbf612aa38f', 2, 'Osztható 8-cal', false),
('f8d792a4-6e10-44e7-acc1-84183c84eaeb', '1c392deb-488d-31e3-96b3-9fbf612aa38f', 3, 'Páros, és osztható 4-gyel', true),
('5d17aac9-e32c-09e7-aa7c-7ccca89b707d', '1c392deb-488d-31e3-96b3-9fbf612aa38f', 4, 'Páros, de nem feltétlenül osztható 4-gyel', false),
('d8e3dd41-d760-ac9b-1134-f31600f72756', '0583dc58-77e8-14f1-b4dd-9992e6271626', 1, '0 vagy 1', false),
('edf7086e-6145-0a8a-37c5-cc1d98a4449b', '0583dc58-77e8-14f1-b4dd-9992e6271626', 2, 'Mindig 1', true),
('694c7c8f-e5f0-dd7c-348a-59c487fdd790', '0583dc58-77e8-14f1-b4dd-9992e6271626', 3, 'Mindig 3', false),
('81836ad7-520f-b297-ee7e-ac869b7972a0', '0583dc58-77e8-14f1-b4dd-9992e6271626', 4, 'Mindig 7', false),
('6f84c94d-fe9f-2e9f-afd6-e08375cf0e68', '03fba981-3e81-3d9d-1b37-90f8b23edf63', 1, '(2k + 1)² = 4k² + 4k + 1 = 4k(k + 1) + 1, és k(k + 1) páratlan, ezért 8 | 4k(k + 1)', false),
('28b51880-045d-c690-91d7-81b229fbb8a6', '03fba981-3e81-3d9d-1b37-90f8b23edf63', 2, '(2k + 1)² = 2k² + 2k + 1 = 2k(k + 1) + 1, és k(k + 1) páros, ezért 8 | 2k(k + 1)', false),
('a236857e-a546-4b09-de1d-5eee1f566877', '03fba981-3e81-3d9d-1b37-90f8b23edf63', 3, '(2k + 1)² = 4k² + 4k + 1 = 4k(k + 1) + 1, és k(k + 1) két egymást követő szám szorzata, ezért páros, így 8 | 4k(k + 1)', true),
('4e7ab044-b353-2373-425e-0ba911b0ec4b', '03fba981-3e81-3d9d-1b37-90f8b23edf63', 4, '(2k + 1)² = 4k² + 1 = 4k · k + 1, és k · k páros, ezért 8 | 4k²', false),
('b676bc28-3fd4-3a7e-935e-bb68960ace9e', 'aba36b2d-4a42-3804-2535-fdbfd37b2b24', 1, 'n', false),
('604d1301-702d-031c-495e-5629fb50794f', 'aba36b2d-4a42-3804-2535-fdbfd37b2b24', 2, 'n − 1', false),
('60226e36-23f1-8259-2e20-7cacb3405b29', 'aba36b2d-4a42-3804-2535-fdbfd37b2b24', 3, '2', true),
('51feaaf1-e162-4943-8abd-cd373a758801', 'aba36b2d-4a42-3804-2535-fdbfd37b2b24', 4, '1', false),
('a2aab8ab-c1c1-f741-6dba-16d74ff5f569', 'a6b26c23-8f17-325d-2ed1-491f6f906739', 1, '4', true),
('e1627246-3d3e-48ae-02a0-0a8f658a5497', 'a6b26c23-8f17-325d-2ed1-491f6f906739', 2, '1', false),
('9d0b50d8-dfb1-c559-972f-bfb320acf0f7', 'a6b26c23-8f17-325d-2ed1-491f6f906739', 3, '6', false),
('dc8c377d-a34c-daa1-8dfa-a0b61f16972a', 'a6b26c23-8f17-325d-2ed1-491f6f906739', 4, '9', false),
('7655d325-676c-e46f-4624-899a8c3ec597', '5f01bf06-1ae9-899c-662b-405cac1df3a6', 1, '720', false),
('0876fac9-785a-1253-3a49-371e8c33beb7', '5f01bf06-1ae9-899c-662b-405cac1df3a6', 2, '2520', true),
('6e157d50-0d6e-f433-5f44-0745f90fbb50', '5f01bf06-1ae9-899c-662b-405cac1df3a6', 3, '1260', false),
('881a619b-099f-99bd-f376-418c6d49463a', '5f01bf06-1ae9-899c-662b-405cac1df3a6', 4, '5040', false),
('73cd3138-57ed-5765-fba2-f3fd2728c439', 'd88288b9-ffdd-e922-ecf1-18adfe896131', 1, '8', false),
('76923ad7-7f29-b824-59f1-833c909a7268', 'd88288b9-ffdd-e922-ecf1-18adfe896131', 2, '9', true),
('cde2f249-10e3-4798-e6dc-cfb443bc7e3c', 'd88288b9-ffdd-e922-ecf1-18adfe896131', 3, '10', false),
('b32898b7-6159-d00f-1a3c-666ab72bec3e', 'd88288b9-ffdd-e922-ecf1-18adfe896131', 4, '6', false),
('dcece9a9-8c84-80d3-31c3-bb9a05646b79', '24933beb-b6ab-1c4e-4626-2b9fb479ba82', 1, '24', false),
('29baec96-d63f-57f5-e8de-726e3b1d3f88', '24933beb-b6ab-1c4e-4626-2b9fb479ba82', 2, '36', false),
('3618cc67-7e30-78c5-7e13-0f7f41aa8da4', '24933beb-b6ab-1c4e-4626-2b9fb479ba82', 3, '12', true),
('60347bcd-da63-1394-fe1a-3038460280fe', '24933beb-b6ab-1c4e-4626-2b9fb479ba82', 4, '6', false),
('d11441ec-7de7-75c4-7286-25b9f189ca1d', 'd9af8d1d-06d5-1b6f-531b-dfb879b520a3', 1, '90', false),
('437c78d8-08ee-86c7-c073-8b06e159e039', 'd9af8d1d-06d5-1b6f-531b-dfb879b520a3', 2, '360', false),
('3b244881-b1cf-b649-e551-97d8a80a89cc', 'd9af8d1d-06d5-1b6f-531b-dfb879b520a3', 3, '60', false),
('c96d2ed0-b2d1-a799-1112-8d061be3a1a9', 'd9af8d1d-06d5-1b6f-531b-dfb879b520a3', 4, '180', true),
('e7f19a61-c1ce-1e11-8042-bafc133195af', 'c89aef36-64e3-6e3a-8ce0-0862bb144f52', 1, '36 cm', false),
('e0dc414f-a07b-bb5e-1bb5-b0ccbbb0c01e', 'c89aef36-64e3-6e3a-8ce0-0862bb144f52', 2, '84 cm', false),
('285dba2c-7be9-b6be-9504-7dfd4091ae1d', 'c89aef36-64e3-6e3a-8ce0-0862bb144f52', 3, '42 cm', true),
('5acd3014-f725-9e5b-69a3-cbe8ab752db9', 'c89aef36-64e3-6e3a-8ce0-0862bb144f52', 4, '21 cm', false),
('2acfc2e1-9ac8-36e3-2739-e11c8a82e932', 'b35e5861-7624-70be-4ff1-bd06dd532fb6', 1, '6', false),
('1de4679d-8fb9-cca6-13c3-2e9cd42613e6', 'b35e5861-7624-70be-4ff1-bd06dd532fb6', 2, '72', false),
('66b83f0e-11dc-b9a4-05c5-80610c8d4683', 'b35e5861-7624-70be-4ff1-bd06dd532fb6', 3, '216', false),
('1ca825e9-89b4-bdaa-897b-a0375bca21be', 'b35e5861-7624-70be-4ff1-bd06dd532fb6', 4, '36', true),
('1613298f-4ddb-7fe0-c9b2-79ee82facd6a', '8ba9e3a0-d8d2-b5fc-5e38-8af88aa778f9', 1, '40', false),
('0f735129-5b0f-d7c2-2ca6-5f0bba30470d', '8ba9e3a0-d8d2-b5fc-5e38-8af88aa778f9', 2, '53', false),
('26acc612-d014-d212-dc0a-3c4ab76237dd', '8ba9e3a0-d8d2-b5fc-5e38-8af88aa778f9', 3, '60', false),
('62b0fc14-3bb8-17ce-27c0-1d5f09062dfe', '8ba9e3a0-d8d2-b5fc-5e38-8af88aa778f9', 4, '47', true),
('5d7f29ce-d57b-a59a-dd12-4d63b2ed1efe', 'cf03763a-7a3f-147e-de75-6f2b899bf909', 1, '1 + 2 + … + n', false),
('edad1c27-087c-44be-530b-d27e1ecbd6e6', 'cf03763a-7a3f-147e-de75-6f2b899bf909', 2, 'n · (n + 1)', false),
('346bac86-9607-8624-76d3-9d623b5139f2', 'cf03763a-7a3f-147e-de75-6f2b899bf909', 3, '1 · 2 · … · n', true),
('3ddfebed-c5e8-6f0d-47a4-740e0c98c2d1', 'cf03763a-7a3f-147e-de75-6f2b899bf909', 4, 'n · n · … · n (n darab)', false),
('218aa674-e18b-b435-6f14-b45f2b0746a3', 'ff383b24-b5d4-1d70-64a3-a7b7b67def81', 1, 'Igen, mindig kettő', false),
('06415be9-fa4c-c709-1d0c-be6c7f7a4141', 'ff383b24-b5d4-1d70-64a3-a7b7b67def81', 2, 'Csak páros számok esetén nincs', false),
('397db332-db25-4175-c66b-c5cac9c20eea', 'ff383b24-b5d4-1d70-64a3-a7b7b67def81', 3, 'Nem, szomszédos négyzetszámok között nincs másik négyzetszám', true),
('cd60afda-c592-9c29-17e4-b90284dfb665', 'ff383b24-b5d4-1d70-64a3-a7b7b67def81', 4, 'Igen, mindig pontosan egy', false);
insert into public.oral_topics (slug, name, description, sort_order) values ('hatvany-gyok-logaritmus', 'Hatvány, gyök, logaritmus és azonosságok', 'Hatványozás, gyökvonás, logaritmus, nevezetes azonosságok, középértékek, polinomok.', 3)
on conflict (slug) do update set name = excluded.name, description = excluded.description, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '52f2c932-8938-bbd5-4ee3-95903928de53', id, 'fogalom', 'Mit jelent a⁰, ha a ≠ 0?', null, 'A hatványozás azonosságai miatt aᵐ / aᵐ = a⁰ = 1, ha a ≠ 0. A 0⁰ nincs értelmezve.', 1 from public.oral_topics where slug = 'hatvany-gyok-logaritmus'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '6e5da500-f107-5544-1c12-c4c94dd7cbaa', id, 'fogalom', 'Hogyan értelmezzük a negatív egész kitevőt, ha a ≠ 0 és n pozitív egész?', null, 'A negatív kitevő a reciprokot jelenti, például 2⁻³ = 1/8.', 2 from public.oral_topics where slug = 'hatvany-gyok-logaritmus'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'c3d0e633-8e16-b082-3507-151728718c79', id, 'fogalom', 'Hogyan értelmezzük a racionális kitevőt, ha a > 0, p egész, q pozitív egész?', null, 'Például 8^(2/3) = (∛8)² = 2² = 4.', 3 from public.oral_topics where slug = 'hatvany-gyok-logaritmus'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '549a0e13-8f67-3174-2618-9669f88efa6c', id, 'keplet', 'Mi az aᵐ · aⁿ szorzat, ha a ≠ 0?', null, 'Azonos alapú hatványokat úgy szorzunk, hogy a kitevőket összeadjuk.', 4 from public.oral_topics where slug = 'hatvany-gyok-logaritmus'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'cbfca033-8c93-3ed8-a80b-317a70ffddbe', id, 'keplet', 'Mi az aᵐ / aⁿ hányados, ha a ≠ 0?', null, 'Azonos alapú hatványokat úgy osztunk, hogy a kitevőket kivonjuk. A kivonás sorrendje a számláló és a nevező szerint adódik.', 5 from public.oral_topics where slug = 'hatvany-gyok-logaritmus'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '8546affe-49ac-7060-1124-7adfddd91723', id, 'keplet', 'Mi az (aᵐ)ⁿ hatvány?', null, 'Hatvány hatványozásakor a kitevők szorzódnak.', 6 from public.oral_topics where slug = 'hatvany-gyok-logaritmus'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'e0e126b7-c85a-cc5a-d300-7c14a57c5092', id, 'keplet', 'Melyik igaz az (a · b)ⁿ hatványra?', null, 'A szorzat hatványa a tényezők hatványának szorzata.', 7 from public.oral_topics where slug = 'hatvany-gyok-logaritmus'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '5743a667-08dd-05f4-ee59-ef916fe6295a', id, 'keplet', 'Mennyi a 2¹⁰ / 2⁷ értéke?', null, '2¹⁰ / 2⁷ = 2³ = 8.', 8 from public.oral_topics where slug = 'hatvany-gyok-logaritmus'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '3c626b79-fc3d-40f4-f05f-8b1a08f6e296', id, 'keplet', 'Mennyi a 8^(2/3) értéke?', null, '8^(2/3) = (∛8)² = 2² = 4.', 9 from public.oral_topics where slug = 'hatvany-gyok-logaritmus'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '983df57d-7985-9265-45d9-8fbc8ea04ac7', id, 'keplet', 'Mennyi a 27^(−1/3) értéke?', null, '27^(−1/3) = 1 / ∛27 = 1/3.', 10 from public.oral_topics where slug = 'hatvany-gyok-logaritmus'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'e8ac3ce4-c57d-f1e9-2694-460843b7ed0b', id, 'fogalom', 'Mit jelent az, hogy ⁿ√a, ha a ≥ 0 és n pozitív egész?', null, 'Az n-edik gyök a nemnegatív szám, amelyet n-edik hatványra emelve a-t kapjuk.', 11 from public.oral_topics where slug = 'hatvany-gyok-logaritmus'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'a4eb1cc3-018c-728d-6682-1a645ec832f3', id, 'keplet', 'Mivel egyenlő √(a²) minden valós a-ra?', null, 'A négyzetgyök nemnegatív, ezért például √((−3)²) = 3 = |−3|.', 12 from public.oral_topics where slug = 'hatvany-gyok-logaritmus'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '2e2f6fb9-f4f2-50a4-9b6d-143ca135471e', id, 'keplet', 'Melyik igaz, ha a, b ≥ 0?', null, 'A szorzat gyöke egyenlő a gyökök szorzatával. Összegre és különbségre ez nem igaz.', 13 from public.oral_topics where slug = 'hatvany-gyok-logaritmus'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '813eaee4-2e9c-9d9b-c0d6-ec169eba7147', id, 'keplet', 'Mennyi √50 − √18?', null, '√50 = 5√2 és √18 = 3√2, ezért a különbség 2√2.', 14 from public.oral_topics where slug = 'hatvany-gyok-logaritmus'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '32926ef8-9e8c-9fbe-3783-32b738a3e994', id, 'keplet', 'Gyöktelenítsd az 1 / √a törtet (a > 0).', null, 'Ha a számlálót és a nevezőt is megszorozzuk √a-val, a nevező √a · √a = a lesz.', 15 from public.oral_topics where slug = 'hatvany-gyok-logaritmus'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'aaa52cac-f82c-8d85-e562-a85c0c1bcf9c', id, 'keplet', 'Gyöktelenítsd az 1 / (√5 − √3) törtet.', null, 'A nevezőt a konjugáltjával szorozva (√5 − √3)(√5 + √3) = 5 − 3 = 2.', 16 from public.oral_topics where slug = 'hatvany-gyok-logaritmus'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '050a92a0-a3de-d6d9-0991-792a670b0300', id, 'keplet', 'Mennyi √(7 − 4√3)?', null, '(2 − √3)² = 4 − 4√3 + 3 = 7 − 4√3, és 2 − √3 > 0.', 17 from public.oral_topics where slug = 'hatvany-gyok-logaritmus'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '859feaaf-ec93-85dc-0378-14260854445b', id, 'fogalom', 'Mi az a számok abszolút értéke (|a|) definíciója?', null, 'Az abszolút érték a szám 0-tól való távolsága a számegyenesen.', 18 from public.oral_topics where slug = 'hatvany-gyok-logaritmus'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '1e633aa2-f6e5-6e15-e9c1-035c89ff80fc', id, 'tetel', 'Mit mond ki a háromszög-egyenlőtlenség az abszolút értékre?', null, 'Egyenlőség pontosan akkor áll fenn, ha a és b azonos előjelű (vagy valamelyik 0).', 19 from public.oral_topics where slug = 'hatvany-gyok-logaritmus'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '7fbccab4-66a5-5456-f64b-da73446e8b23', id, 'keplet', 'Mivel egyenlő |a · b|?', null, 'A szorzat abszolút értéke az abszolút értékek szorzata.', 20 from public.oral_topics where slug = 'hatvany-gyok-logaritmus'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '39c86b68-9b35-1751-2b66-97315a19aeea', id, 'fogalom', 'Mi a loga b (a > 0, a ≠ 1, b > 0) definíciója?', null, 'A logaritmus azt a kitevőt adja meg, amelyre az alapot emelve a számot kapjuk.', 21 from public.oral_topics where slug = 'hatvany-gyok-logaritmus'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '8cec5ec9-308f-29bd-d672-27a4c237790c', id, 'fogalom', 'Miért kell, hogy a logaritmus alapja pozitív és 1-től különböző legyen?', null, 'Az 1ˣ = 1 miatt a logaritmus nem lenne egyértelmű, a nem pozitív alap hatványai pedig nem értelmezhetők minden valós kitevőre.', 22 from public.oral_topics where slug = 'hatvany-gyok-logaritmus'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '5e62f0c8-6c96-3112-2672-12ffc813f8ed', id, 'keplet', 'Mennyi log₂ 32?', null, '2⁵ = 32.', 23 from public.oral_topics where slug = 'hatvany-gyok-logaritmus'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'c1b47360-94d2-6cf3-cd41-43c997f44782', id, 'keplet', 'Mennyi log₃ (1/9)?', null, '3⁻² = 1/9.', 24 from public.oral_topics where slug = 'hatvany-gyok-logaritmus'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'f1a6fa88-14e7-fc53-10fa-dac39f8e6a32', id, 'keplet', 'Mennyi lg 0,001?', null, '10⁻³ = 0,001.', 25 from public.oral_topics where slug = 'hatvany-gyok-logaritmus'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '358a2334-8387-b598-8688-e605c0fe46f3', id, 'keplet', 'Mennyi log₄ 8?', null, '4^(3/2) = (√4)³ = 8.', 26 from public.oral_topics where slug = 'hatvany-gyok-logaritmus'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '3b3544c4-1170-852d-3e25-346a9391b9c8', id, 'keplet', 'Mennyi log_(1/2) 8?', null, '(1/2)⁻³ = 8.', 27 from public.oral_topics where slug = 'hatvany-gyok-logaritmus'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '3335d716-11a5-31f3-d4c8-85db9ae65ce2', id, 'keplet', 'Mivel egyenlő log_a 1 és log_a a?', null, 'a⁰ = 1 és a¹ = a.', 28 from public.oral_topics where slug = 'hatvany-gyok-logaritmus'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '6747fd5c-84b1-5949-004c-782913c7fbc4', id, 'keplet', 'Mivel egyenlő a^(log_a b), ha b > 0?', null, 'Definíció szerint log_a b az a kitevő, amelyre a-t emelve b-t kapunk.', 29 from public.oral_topics where slug = 'hatvany-gyok-logaritmus'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '8a57b5a3-9a17-57ac-67fa-9eebfa5483b4', id, 'tetel', 'Mit állít a szorzat logaritmusáról szóló azonosság (x, y > 0)?', null, 'A szorzat logaritmusa a tényezők logaritmusának összege.', 30 from public.oral_topics where slug = 'hatvany-gyok-logaritmus'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '09371322-d5b4-caad-1f9a-543c781bbce5', id, 'tetel', 'Mit állít a hányados logaritmusáról szóló azonosság (x, y > 0)?', null, 'A hányados logaritmusa a számláló és a nevező logaritmusának különbsége.', 31 from public.oral_topics where slug = 'hatvany-gyok-logaritmus'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'ddf66462-d3e0-5ada-a27d-909cc5d4370f', id, 'tetel', 'Mit állít a hatvány logaritmusáról szóló azonosság (x > 0, k valós)?', null, 'A kitevő szorzóként kijön a logaritmus elé.', 32 from public.oral_topics where slug = 'hatvany-gyok-logaritmus'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '8acd9ec8-f12b-b4bf-10b6-8e5039d22ad9', id, 'tetel', 'Mit állít az áttérési képlet (b, c > 0, a, c ≠ 1)?', null, 'Bármely alapra áttérhetünk, a hányados nem függ az új alap választásától.', 33 from public.oral_topics where slug = 'hatvany-gyok-logaritmus'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '4bd3a514-6004-858d-d807-74e81123b2d8', id, 'keplet', 'Mivel egyenlő log_a b · log_b a?', null, 'Az áttérési képlet szerint log_b a = 1 / log_a b.', 34 from public.oral_topics where slug = 'hatvany-gyok-logaritmus'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '782b0e93-7d2a-e62a-4381-f5e93c10436d', id, 'bizonyitas', 'Hogyan bizonyítjuk, hogy log_a (x · y) = log_a x + log_a y?', null, 'A bizonyítás a hatványok azonos alapú szorzási szabályára épül.', 35 from public.oral_topics where slug = 'hatvany-gyok-logaritmus'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'c9c5ebe7-ae8b-778a-b15b-5677262a0f4c', id, 'bizonyitas', 'Hogyan bizonyítjuk a log_a (xᵏ) = k · log_a x azonosságot?', null, 'A hatvány hatványozása a kitevők szorzása, ebből adódik a logaritmus azonossága.', 36 from public.oral_topics where slug = 'hatvany-gyok-logaritmus'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'f88c4767-e7da-fa8d-7730-7053d65d183e', id, 'fogalom', 'Mit jelöl az lg és az ln?', null, 'Az e = 2,71828… az Euler-féle szám, az e alapú logaritmus a természetes logaritmus.', 37 from public.oral_topics where slug = 'hatvany-gyok-logaritmus'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '8f33e678-5295-7655-a02b-d0ffdf2f141c', id, 'keplet', 'Mennyi lg 2 + lg 5?', null, 'lg 2 + lg 5 = lg 10 = 1.', 38 from public.oral_topics where slug = 'hatvany-gyok-logaritmus'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '3bb2f2e1-0f22-51e2-91a1-c7eeaaba5de4', id, 'keplet', 'Mennyi az egyenlet megoldása: 2ˣ = 5?', null, 'A logaritmus definíciója szerint aˣ = b esetén x = log_a b.', 39 from public.oral_topics where slug = 'hatvany-gyok-logaritmus'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '63624897-32ba-4763-f32e-7dd56c3b504e', id, 'keplet', 'Mivel egyenlő (a + b)²?', null, 'A kéttagú összeg négyzete a tagok négyzeteinek és a kétszeres szorzatuknak az összege.', 40 from public.oral_topics where slug = 'hatvany-gyok-logaritmus'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '92a4bde8-3b94-42af-465a-d5e3a12061d2', id, 'keplet', 'Mivel egyenlő (a − b)²?', null, 'A különbség négyzetében a kétszeres szorzat negatív, a négyzetek pozitívak.', 41 from public.oral_topics where slug = 'hatvany-gyok-logaritmus'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '29a5c824-e90b-adb1-76b8-bda4441cd6f0', id, 'keplet', 'Mivel egyenlő a² − b²?', null, 'A négyzetek különbsége a tagok összegének és különbségének szorzata.', 42 from public.oral_topics where slug = 'hatvany-gyok-logaritmus'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '86cf2002-8fcb-e9ba-bb58-ee4829c06934', id, 'keplet', 'Mivel egyenlő (a + b)³?', null, 'A binomiális tétel szerint az együtthatók 1, 3, 3, 1.', 43 from public.oral_topics where slug = 'hatvany-gyok-logaritmus'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '8cda21f2-c3ee-d218-dc10-f108a4f627ef', id, 'keplet', 'Mivel egyenlő a³ + b³?', null, 'Az összeg szorzattá alakításánál a középső tag előjele negatív.', 44 from public.oral_topics where slug = 'hatvany-gyok-logaritmus'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'a4d21562-85f9-76d4-618a-abb7b6f3e8df', id, 'keplet', 'Mivel egyenlő a³ − b³?', null, 'A köbök különbségénél a második tényezőben minden tag pozitív.', 45 from public.oral_topics where slug = 'hatvany-gyok-logaritmus'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'd5f1eb92-0362-01f7-1a95-6b514cb2777a', id, 'keplet', 'Mivel egyenlő (a + b + c)²?', null, 'Három tag összegének négyzete a tagok négyzetének és a páronkénti kétszeres szorzatoknak az összege.', 46 from public.oral_topics where slug = 'hatvany-gyok-logaritmus'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '7951e2fe-192e-3d3f-9fc6-63d375f20c6f', id, 'tetel', 'Mit mond ki a számtani és mértani közép közötti egyenlőtlenség két nemnegatív számra?', null, 'A számtani közép mindig legalább akkora, mint a mértani közép.', 47 from public.oral_topics where slug = 'hatvany-gyok-logaritmus'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '31953505-c67e-e3b4-16e1-30cbe13189e9', id, 'bizonyitas', 'Hogyan bizonyítjuk, hogy (a + b)/2 ≥ √(a · b), ha a, b ≥ 0?', null, 'Egy valós szám négyzete nem negatív. Átrendezve a − 2√(ab) + b ≥ 0, ebből 2-vel osztva adódik az állítás.', 48 from public.oral_topics where slug = 'hatvany-gyok-logaritmus'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '7a45b417-c6ca-d09b-66eb-1a8ed95725de', id, 'fogalom', 'Melyik a helyes sorrend a négy közép között két pozitív szám esetén?', null, 'Egyenlőség pontosan akkor áll, ha a két szám egyenlő.', 49 from public.oral_topics where slug = 'hatvany-gyok-logaritmus'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '8768383c-9acd-dec7-9abc-27eae012cdad', id, 'fogalom', 'Mi a két pozitív szám harmonikus közepe?', null, 'A harmonikus közép a reciprokok számtani közepének reciproka.', 50 from public.oral_topics where slug = 'hatvany-gyok-logaritmus'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'a2c282c6-f3f5-6cb0-06d0-f1e7e1c49cc7', id, 'tetel', 'Mit állít a maradéktétel a P(x) polinomra?', null, 'Ha P(x) = (x − a) · Q(x) + r, akkor x = a helyettesítéssel P(a) = r.', 51 from public.oral_topics where slug = 'hatvany-gyok-logaritmus'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '4064a004-445b-99fa-6cf9-0c66bc635050', id, 'tetel', 'Mit állít a gyöktényező-tétel?', null, 'Ez a maradéktétel következménye, ha a maradék 0.', 52 from public.oral_topics where slug = 'hatvany-gyok-logaritmus'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '1abd9bd9-92c3-1b66-44c6-95e7cbdabe13', id, 'tetel', 'Legfeljebb hány valós gyöke lehet egy n-edfokú, nem nulla polinomnak?', null, 'Minden gyök egy elsőfokú gyöktényezőt ad, a fokszám pedig n.', 53 from public.oral_topics where slug = 'hatvany-gyok-logaritmus'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'aa6f7dcc-3177-b3a0-34ab-4b5471b65453', id, 'keplet', 'Mennyi a maradék, ha x³ − 2x + 5-öt (x − 2)-vel osztjuk?', null, 'A maradéktétel szerint P(2) = 8 − 4 + 5 = 9.', 54 from public.oral_topics where slug = 'hatvany-gyok-logaritmus'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '6bb0c908-2c8d-f8c8-51fe-8c634396f3ba', id, 'keplet', 'Bontsd szorzattá: x² − 5x + 6', null, 'A gyökök 2 és 3, ezért x² − 5x + 6 = (x − 2)(x − 3).', 55 from public.oral_topics where slug = 'hatvany-gyok-logaritmus'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'c21c1914-562b-829d-c918-693f2835921f', id, 'fogalom', 'Hogyan nevezzük az ax² + bx + c kifejezés b² − 4ac értékét?', null, 'A diszkrimináns előjele dönt a valós gyökök számáról.', 56 from public.oral_topics where slug = 'hatvany-gyok-logaritmus'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'e5b20033-5a0f-41b3-1d40-eddd53f7b606', id, 'keplet', 'Hány valós gyöke van az ax² + bx + c = 0 egyenletnek (a ≠ 0), ha a diszkrimináns negatív?', null, 'Negatív diszkrimináns esetén a gyökjel alatt negatív szám áll, ezért nincs valós gyök.', 57 from public.oral_topics where slug = 'hatvany-gyok-logaritmus'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '6ea79c4b-c443-2628-9a63-8804b5fd4dbf', id, 'keplet', 'Írd fel a 3x² + 12x + 7 teljes négyzetes alakját.', null, '3x² + 12x + 7 = 3(x² + 4x) + 7 = 3((x + 2)² − 4) + 7 = 3(x + 2)² − 5.', 58 from public.oral_topics where slug = 'hatvany-gyok-logaritmus'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'cf8b69ee-37f1-52c0-726b-687b1849b94b', id, 'keplet', 'Mennyi 4⁻¹ + 2⁻²?', null, '4⁻¹ = 1/4 és 2⁻² = 1/4, összegük 1/2.', 59 from public.oral_topics where slug = 'hatvany-gyok-logaritmus'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'fece3263-8b74-7c29-4ef9-5a96daf39e62', id, 'keplet', 'Egyszerűsítsd: (x² · x⁻⁵) / x⁻¹, ha x ≠ 0.', null, 'x² · x⁻⁵ = x⁻³, és x⁻³ / x⁻¹ = x⁻³⁺¹ = x⁻².', 60 from public.oral_topics where slug = 'hatvany-gyok-logaritmus'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '12b40ae2-cc98-cbc7-d71b-bb159d908027', id, 'keplet', 'Mennyi 2⁰ + 2¹ + 2² + 2³ + 2⁴?', null, '1 + 2 + 4 + 8 + 16 = 31, ami 2⁵ − 1.', 61 from public.oral_topics where slug = 'hatvany-gyok-logaritmus'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '39f5573b-c365-70a8-0b32-8da457ce3466', id, 'tetel', 'Melyik a páratlan kitevőjű gyökre vonatkozó állítás negatív alapra?', null, 'Páratlan n-re az xⁿ függvény szigorúan monoton és minden valós értéket felvesz, ezért minden valós számnak van egyértelmű n-edik gyöke.', 62 from public.oral_topics where slug = 'hatvany-gyok-logaritmus'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '38d1e593-e67e-58ee-0125-b60b5d1c287b', id, 'keplet', 'Mennyi (−2)⁴ és −2⁴?', null, 'A (−2)⁴ a −2 negyedik hatványa, a −2⁴ a 2⁴ ellentettje.', 63 from public.oral_topics where slug = 'hatvany-gyok-logaritmus'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '45ffa62b-5966-227f-f605-c67a999efe72', id, 'keplet', 'Mennyi √(2⁶)?', null, '√(2⁶) = 2³ = 8.', 64 from public.oral_topics where slug = 'hatvany-gyok-logaritmus'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '996b4794-578e-85ff-7b5a-6728d2592061', id, 'keplet', 'Melyik nagyobb: 2⁵⁰ vagy 3³⁰?', null, '2⁵⁰ = (2⁵)¹⁰ = 32¹⁰ és 3³⁰ = (3³)¹⁰ = 27¹⁰. Mivel 32 > 27, azért 2⁵⁰ > 3³⁰.', 65 from public.oral_topics where slug = 'hatvany-gyok-logaritmus'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
delete from public.oral_question_options where question_id in ('52f2c932-8938-bbd5-4ee3-95903928de53','6e5da500-f107-5544-1c12-c4c94dd7cbaa','c3d0e633-8e16-b082-3507-151728718c79','549a0e13-8f67-3174-2618-9669f88efa6c','cbfca033-8c93-3ed8-a80b-317a70ffddbe','8546affe-49ac-7060-1124-7adfddd91723','e0e126b7-c85a-cc5a-d300-7c14a57c5092','5743a667-08dd-05f4-ee59-ef916fe6295a','3c626b79-fc3d-40f4-f05f-8b1a08f6e296','983df57d-7985-9265-45d9-8fbc8ea04ac7','e8ac3ce4-c57d-f1e9-2694-460843b7ed0b','a4eb1cc3-018c-728d-6682-1a645ec832f3','2e2f6fb9-f4f2-50a4-9b6d-143ca135471e','813eaee4-2e9c-9d9b-c0d6-ec169eba7147','32926ef8-9e8c-9fbe-3783-32b738a3e994','aaa52cac-f82c-8d85-e562-a85c0c1bcf9c','050a92a0-a3de-d6d9-0991-792a670b0300','859feaaf-ec93-85dc-0378-14260854445b','1e633aa2-f6e5-6e15-e9c1-035c89ff80fc','7fbccab4-66a5-5456-f64b-da73446e8b23','39c86b68-9b35-1751-2b66-97315a19aeea','8cec5ec9-308f-29bd-d672-27a4c237790c','5e62f0c8-6c96-3112-2672-12ffc813f8ed','c1b47360-94d2-6cf3-cd41-43c997f44782','f1a6fa88-14e7-fc53-10fa-dac39f8e6a32','358a2334-8387-b598-8688-e605c0fe46f3','3b3544c4-1170-852d-3e25-346a9391b9c8','3335d716-11a5-31f3-d4c8-85db9ae65ce2','6747fd5c-84b1-5949-004c-782913c7fbc4','8a57b5a3-9a17-57ac-67fa-9eebfa5483b4','09371322-d5b4-caad-1f9a-543c781bbce5','ddf66462-d3e0-5ada-a27d-909cc5d4370f','8acd9ec8-f12b-b4bf-10b6-8e5039d22ad9','4bd3a514-6004-858d-d807-74e81123b2d8','782b0e93-7d2a-e62a-4381-f5e93c10436d','c9c5ebe7-ae8b-778a-b15b-5677262a0f4c','f88c4767-e7da-fa8d-7730-7053d65d183e','8f33e678-5295-7655-a02b-d0ffdf2f141c','3bb2f2e1-0f22-51e2-91a1-c7eeaaba5de4','63624897-32ba-4763-f32e-7dd56c3b504e','92a4bde8-3b94-42af-465a-d5e3a12061d2','29a5c824-e90b-adb1-76b8-bda4441cd6f0','86cf2002-8fcb-e9ba-bb58-ee4829c06934','8cda21f2-c3ee-d218-dc10-f108a4f627ef','a4d21562-85f9-76d4-618a-abb7b6f3e8df','d5f1eb92-0362-01f7-1a95-6b514cb2777a','7951e2fe-192e-3d3f-9fc6-63d375f20c6f','31953505-c67e-e3b4-16e1-30cbe13189e9','7a45b417-c6ca-d09b-66eb-1a8ed95725de','8768383c-9acd-dec7-9abc-27eae012cdad','a2c282c6-f3f5-6cb0-06d0-f1e7e1c49cc7','4064a004-445b-99fa-6cf9-0c66bc635050','1abd9bd9-92c3-1b66-44c6-95e7cbdabe13','aa6f7dcc-3177-b3a0-34ab-4b5471b65453','6bb0c908-2c8d-f8c8-51fe-8c634396f3ba','c21c1914-562b-829d-c918-693f2835921f','e5b20033-5a0f-41b3-1d40-eddd53f7b606','6ea79c4b-c443-2628-9a63-8804b5fd4dbf','cf8b69ee-37f1-52c0-726b-687b1849b94b','fece3263-8b74-7c29-4ef9-5a96daf39e62','12b40ae2-cc98-cbc7-d71b-bb159d908027','39f5573b-c365-70a8-0b32-8da457ce3466','38d1e593-e67e-58ee-0125-b60b5d1c287b','45ffa62b-5966-227f-f605-c67a999efe72','996b4794-578e-85ff-7b5a-6728d2592061');
insert into public.oral_question_options (id, question_id, position, text, is_correct) values
('bd05d73f-1b92-6b8f-ecbd-18aefc93a1f8', '52f2c932-8938-bbd5-4ee3-95903928de53', 1, '0', false),
('00e5b706-5083-d785-0383-7a719c1292aa', '52f2c932-8938-bbd5-4ee3-95903928de53', 2, 'a', false),
('52e04c4c-af80-81da-3898-e9a9e1320f35', '52f2c932-8938-bbd5-4ee3-95903928de53', 3, 'nem értelmezett', false),
('f3809ea1-9329-f5a0-73c8-dcd14cb583c6', '52f2c932-8938-bbd5-4ee3-95903928de53', 4, '1', true),
('de8cdd66-2780-752e-6f37-df804253d74b', '6e5da500-f107-5544-1c12-c4c94dd7cbaa', 1, 'a⁻ⁿ = n / a', false),
('199b0ef3-f07d-e0f0-88bd-43f8403cb6c2', '6e5da500-f107-5544-1c12-c4c94dd7cbaa', 2, 'a⁻ⁿ = 1 / aⁿ', true),
('4091d106-abf9-41e9-0ef7-d14205c5ce9e', '6e5da500-f107-5544-1c12-c4c94dd7cbaa', 3, 'a⁻ⁿ = −aⁿ', false),
('da935b97-ffdc-b6e6-ce3c-09b05f2e5f40', '6e5da500-f107-5544-1c12-c4c94dd7cbaa', 4, 'a⁻ⁿ = aⁿ', false),
('c9e39591-828c-facb-9499-8998b9816163', 'c3d0e633-8e16-b082-3507-151728718c79', 1, 'a^(p/q) = a^p / a^q', false),
('9063c03f-76bb-0ccb-acad-8ccba9703cac', 'c3d0e633-8e16-b082-3507-151728718c79', 2, 'a^(p/q) = (q-adik gyök a)ᵖ', true),
('1afdfa57-472d-edcc-a1dc-647601991c62', 'c3d0e633-8e16-b082-3507-151728718c79', 3, 'a^(p/q) = q-adik gyök a · p', false),
('7787671a-c409-3f54-f287-c5c6a6a4f7db', 'c3d0e633-8e16-b082-3507-151728718c79', 4, 'a^(p/q) = (p-edik gyök a)^q', false),
('7aed6085-4261-ce5c-b98b-0d7defaab9c9', '549a0e13-8f67-3174-2618-9669f88efa6c', 1, 'a^(m + n)', true),
('f53dda49-05b6-86e6-b0d3-970768111427', '549a0e13-8f67-3174-2618-9669f88efa6c', 2, 'a^(m · n)', false),
('5a69b4bc-b4a0-2b6a-bca4-fd32968a4483', '549a0e13-8f67-3174-2618-9669f88efa6c', 3, '(2a)^(m + n)', false),
('55f7de3c-940c-d395-4666-e578733b4723', '549a0e13-8f67-3174-2618-9669f88efa6c', 4, 'a^(m − n)', false),
('81ad50aa-751f-5191-c352-1ae1b989d2ee', 'cbfca033-8c93-3ed8-a80b-317a70ffddbe', 1, 'a^(m / n)', false),
('849a2230-2ce9-9371-e6b1-6ed90972e1a2', 'cbfca033-8c93-3ed8-a80b-317a70ffddbe', 2, 'a^(n − m)', false),
('5ce5f582-8e32-909d-457c-599a70fb4868', 'cbfca033-8c93-3ed8-a80b-317a70ffddbe', 3, 'a^(m + n)', false),
('17b05664-0279-149b-5463-f4a4eb9b2047', 'cbfca033-8c93-3ed8-a80b-317a70ffddbe', 4, 'a^(m − n)', true),
('85be8689-23f6-82ec-634a-2f9e4522ecc8', '8546affe-49ac-7060-1124-7adfddd91723', 1, 'aᵐ · n', false),
('bacd0a83-ac87-76df-59a7-b8c9b21b2191', '8546affe-49ac-7060-1124-7adfddd91723', 2, 'a^(m · n)', true),
('b2688b95-5b25-287e-22fa-206abe2b9f53', '8546affe-49ac-7060-1124-7adfddd91723', 3, 'a^(m + n)', false),
('c84ef83a-493e-8fae-86e5-305998c1b16a', '8546affe-49ac-7060-1124-7adfddd91723', 4, 'a^(mⁿ)', false),
('0f2aed05-b8b4-ab73-b9dc-c7562ab35187', 'e0e126b7-c85a-cc5a-d300-7c14a57c5092', 1, 'aⁿ · bⁿ', true),
('dd0690e7-4980-7044-56b2-a74d9ae0b25e', 'e0e126b7-c85a-cc5a-d300-7c14a57c5092', 2, 'aⁿ + bⁿ', false),
('2c79c983-d15a-ef86-934f-e3dedd1a881d', 'e0e126b7-c85a-cc5a-d300-7c14a57c5092', 3, 'a · bⁿ', false),
('e0dbf47d-c9fe-73ff-d64c-c59257180922', 'e0e126b7-c85a-cc5a-d300-7c14a57c5092', 4, '(a + b)ⁿ', false),
('512d2117-a81e-1e01-7f00-d0d3baa47d67', '5743a667-08dd-05f4-ee59-ef916fe6295a', 1, '4', false),
('456525b6-a5f2-270e-ab1d-c99256266de8', '5743a667-08dd-05f4-ee59-ef916fe6295a', 2, '8', true),
('28283580-a9f3-0c2c-70ef-b0f404b32a12', '5743a667-08dd-05f4-ee59-ef916fe6295a', 3, '6', false),
('07e70901-45c4-5c61-d7de-9478fdf7d566', '5743a667-08dd-05f4-ee59-ef916fe6295a', 4, '16', false),
('e802e98b-36b1-2e2d-b45f-25567c5224b3', '3c626b79-fc3d-40f4-f05f-8b1a08f6e296', 1, '6', false),
('2210db64-4f39-bc92-1b24-ab2a3e60d64d', '3c626b79-fc3d-40f4-f05f-8b1a08f6e296', 2, '4', true),
('f98c6bfe-0872-41ab-f646-619aba28e119', '3c626b79-fc3d-40f4-f05f-8b1a08f6e296', 3, '16', false),
('0a5bb3c9-9af3-4087-0faf-73676e7b3c44', '3c626b79-fc3d-40f4-f05f-8b1a08f6e296', 4, '2', false),
('9b4d27be-983a-57aa-60e6-90023207079e', '983df57d-7985-9265-45d9-8fbc8ea04ac7', 1, '3', false),
('883942a4-34ab-2079-b137-29eee4159528', '983df57d-7985-9265-45d9-8fbc8ea04ac7', 2, '−1/3', false),
('0491d8b2-e3c4-950d-d010-cff81f59a9c3', '983df57d-7985-9265-45d9-8fbc8ea04ac7', 3, '1/3', true),
('03ed59ae-5173-d990-2ebb-5e1eaa803ff7', '983df57d-7985-9265-45d9-8fbc8ea04ac7', 4, '−3', false),
('30cd1fe3-1ce7-b5bd-04c4-27c163ab8fef', 'e8ac3ce4-c57d-f1e9-2694-460843b7ed0b', 1, 'Az a szám, amelynek n-szerese a', false),
('0fd7b7a0-aa2b-a4dc-c354-c2137e313543', 'e8ac3ce4-c57d-f1e9-2694-460843b7ed0b', 2, 'Az a szám, amelynek négyzete a', false),
('5d2aa4ec-641b-0068-a3fd-d7c095729b84', 'e8ac3ce4-c57d-f1e9-2694-460843b7ed0b', 3, 'Az a szám, amelyből n-et kivonva a-t kapunk', false),
('23eb91da-a7c6-4fbc-ea13-89031c9f53b8', 'e8ac3ce4-c57d-f1e9-2694-460843b7ed0b', 4, 'Az a nemnegatív szám, amelynek n-edik hatványa a', true),
('74bb9451-f6fc-6ba9-8cfc-74e05f26088f', 'a4eb1cc3-018c-728d-6682-1a645ec832f3', 1, '−a', false),
('9ebf6a2c-7f85-7e44-3711-3634a9aa9cb2', 'a4eb1cc3-018c-728d-6682-1a645ec832f3', 2, 'a²', false),
('fce5d600-017c-345a-30ec-926a5f2251ac', 'a4eb1cc3-018c-728d-6682-1a645ec832f3', 3, '|a|', true),
('5d301430-06fe-a8e9-6654-1261bb23ece4', 'a4eb1cc3-018c-728d-6682-1a645ec832f3', 4, 'a', false),
('5008e99e-8fad-0eaa-f610-2726e3402027', '2e2f6fb9-f4f2-50a4-9b6d-143ca135471e', 1, '√(a − b) = √a − √b', false),
('3d96a3c6-51d1-9aa9-f985-992b8ab55f1d', '2e2f6fb9-f4f2-50a4-9b6d-143ca135471e', 2, '√(a · b) = √a · √b', true),
('88c6f477-634b-34b0-7879-c0a04dc0b013', '2e2f6fb9-f4f2-50a4-9b6d-143ca135471e', 3, '√(a + b) = √a + √b', false),
('3a710477-cdce-ddcc-85f9-4a3c6d1a26fa', '2e2f6fb9-f4f2-50a4-9b6d-143ca135471e', 4, '√(a · b) = a · √b', false),
('ef620146-9cc9-f2bb-79a6-5d5d3a26e0ca', '813eaee4-2e9c-9d9b-c0d6-ec169eba7147', 1, '8', false),
('d1b9efe6-2ca7-ed4d-df10-15a9e59eb113', '813eaee4-2e9c-9d9b-c0d6-ec169eba7147', 2, '2√2', true),
('bb7646d3-c432-3bf9-8f26-b143c740ecf8', '813eaee4-2e9c-9d9b-c0d6-ec169eba7147', 3, '√32', false),
('90c1917d-f84f-8023-4cc4-f2315ea6ed9b', '813eaee4-2e9c-9d9b-c0d6-ec169eba7147', 4, '4√2', false),
('cf6f1af4-a674-3562-0082-6673c394ab43', '32926ef8-9e8c-9fbe-3783-32b738a3e994', 1, '1 / a', false),
('6d1a5ec0-4188-3757-a0d2-4e0a276b2f26', '32926ef8-9e8c-9fbe-3783-32b738a3e994', 2, 'a / √a', false),
('eaae7171-3ffd-257c-9e47-bbff54ef68c7', '32926ef8-9e8c-9fbe-3783-32b738a3e994', 3, '√a', false),
('6e2d2082-4122-4a61-288f-b756fb41acc9', '32926ef8-9e8c-9fbe-3783-32b738a3e994', 4, '√a / a', true),
('79b22e88-a526-1eb9-c25d-85e5ac4874c2', 'aaa52cac-f82c-8d85-e562-a85c0c1bcf9c', 1, '(√5 − √3) / 2', false),
('9c90abbb-ba47-7210-7604-8ae3e5562cf7', 'aaa52cac-f82c-8d85-e562-a85c0c1bcf9c', 2, '√5 + √3', false),
('9b04125e-bed6-27ab-a9e1-856b47a63ac1', 'aaa52cac-f82c-8d85-e562-a85c0c1bcf9c', 3, '(√5 + √3) / 8', false),
('41a87f85-a407-3fe1-4c89-00eac97a49da', 'aaa52cac-f82c-8d85-e562-a85c0c1bcf9c', 4, '(√5 + √3) / 2', true),
('cc93d604-14ef-6abe-b64a-8b6215936058', '050a92a0-a3de-d6d9-0991-792a670b0300', 1, '√3 − 2', false),
('603a30d7-a0eb-9c4b-96ae-1cbeb01ac5a4', '050a92a0-a3de-d6d9-0991-792a670b0300', 2, '7 − 2√3', false),
('232cabee-a203-af2f-60d0-a40584cc1dcb', '050a92a0-a3de-d6d9-0991-792a670b0300', 3, '2 − √3', true),
('4c079422-9d79-1368-10f9-559232ff6858', '050a92a0-a3de-d6d9-0991-792a670b0300', 4, '2 + √3', false),
('2bb09db1-7818-bf6c-ec1c-1141d9615eb3', '859feaaf-ec93-85dc-0378-14260854445b', 1, '|a| = a, ha a ≥ 0, és |a| = −a, ha a < 0', true),
('ad8919f9-12ac-0fb5-8b23-0c73370278c4', '859feaaf-ec93-85dc-0378-14260854445b', 2, '|a| = a, ha a > 0, és |a| = −a, ha a ≤ 0', false),
('40967802-eff2-9232-5ff6-7aa579488e4f', '859feaaf-ec93-85dc-0378-14260854445b', 3, '|a| = a²', false),
('16de65ab-e9a4-894e-2a29-532a215608c6', '859feaaf-ec93-85dc-0378-14260854445b', 4, '|a| = √a', false),
('bc6e3578-e66b-3154-5c97-ea79b9cbe133', '1e633aa2-f6e5-6e15-e9c1-035c89ff80fc', 1, '|a + b| ≥ |a| + |b|', false),
('b662305d-2881-5c23-c52d-ef30a84cf78a', '1e633aa2-f6e5-6e15-e9c1-035c89ff80fc', 2, '|a + b| = |a| + |b|', false),
('522d0fff-3490-6b75-3f18-94faa85ea488', '1e633aa2-f6e5-6e15-e9c1-035c89ff80fc', 3, '|a − b| ≤ |a| − |b|', false),
('caa55037-74e4-e41f-d34f-39d39f20f3b0', '1e633aa2-f6e5-6e15-e9c1-035c89ff80fc', 4, '|a + b| ≤ |a| + |b|', true),
('ba059b70-d19d-77b5-e306-32db276d18b3', '7fbccab4-66a5-5456-f64b-da73446e8b23', 1, '|a| + |b|', false),
('5cb1f8c4-aba2-b880-745c-82773bf9b9b8', '7fbccab4-66a5-5456-f64b-da73446e8b23', 2, 'a · |b|', false),
('a434a6c2-d502-7a2b-8b71-4d38b7bd814b', '7fbccab4-66a5-5456-f64b-da73446e8b23', 3, '|a| − |b|', false),
('ab37ba3c-0659-074c-6d85-da753df647cc', '7fbccab4-66a5-5456-f64b-da73446e8b23', 4, '|a| · |b|', true),
('5bc87e8f-7fcf-e698-58d6-e2af5173174e', '39c86b68-9b35-1751-2b66-97315a19aeea', 1, 'Az az x szám, amelyre xᵃ = b', false),
('59e53746-5954-f8d8-b985-a64ba2bb767f', '39c86b68-9b35-1751-2b66-97315a19aeea', 2, 'Az az x szám, amelyre a · x = b', false),
('095b0e3e-b64b-708b-dfb6-5a4614e76c80', '39c86b68-9b35-1751-2b66-97315a19aeea', 3, 'Az az x szám, amelyre a + x = b', false),
('30f9b8e1-ef2e-23e1-b45f-92b27d7717d8', '39c86b68-9b35-1751-2b66-97315a19aeea', 4, 'Az az x szám, amelyre aˣ = b', true),
('1dd23e27-9887-c6a7-e831-8b495899a107', '8cec5ec9-308f-29bd-d672-27a4c237790c', 1, 'Mert az 1 összes hatványa 1, és a nem pozitív alap hatványa nem értelmezhető minden valós kitevőre', true),
('67009823-1eb7-7930-938f-91e52d980349', '8cec5ec9-308f-29bd-d672-27a4c237790c', 2, 'Mert az 1 hatványa nem pozitív', false),
('84aba4fc-b713-d9da-562f-8538cb4800fb', '8cec5ec9-308f-29bd-d672-27a4c237790c', 3, 'Mert a logaritmus alapja csak páros lehet', false),
('1b6ef604-feb0-3166-ee9d-ff9f48367f14', '8cec5ec9-308f-29bd-d672-27a4c237790c', 4, 'Mert a pozitív alapnak nincs hatványa', false),
('5a30f3de-f049-8977-005b-9c173f780830', '5e62f0c8-6c96-3112-2672-12ffc813f8ed', 1, '5', true),
('b610b1f9-30cc-22ce-4323-759fb75e038e', '5e62f0c8-6c96-3112-2672-12ffc813f8ed', 2, '16', false),
('20159112-f0e3-b18a-42ad-387d7276c3c4', '5e62f0c8-6c96-3112-2672-12ffc813f8ed', 3, '6', false),
('00be56c5-44d8-c305-47bb-8830a572141a', '5e62f0c8-6c96-3112-2672-12ffc813f8ed', 4, '4', false),
('f1fbd2ba-c0b2-7f49-bd5c-e3b08f8241e8', 'c1b47360-94d2-6cf3-cd41-43c997f44782', 1, '−2', true),
('816e666b-e689-86c7-615e-37dbccdb9abc', 'c1b47360-94d2-6cf3-cd41-43c997f44782', 2, '2', false),
('3b407a18-4b3e-c8d3-2679-91ef4120f766', 'c1b47360-94d2-6cf3-cd41-43c997f44782', 3, '−3', false),
('9b0b73e2-b851-27c0-411d-35a312b13d74', 'c1b47360-94d2-6cf3-cd41-43c997f44782', 4, '1/2', false),
('41f88339-5b52-80f0-1c64-986bb4e8501b', 'f1a6fa88-14e7-fc53-10fa-dac39f8e6a32', 1, '3', false),
('c4a82476-f824-6c59-a402-f03a7f54e206', 'f1a6fa88-14e7-fc53-10fa-dac39f8e6a32', 2, '−2', false),
('e0b56024-412c-49d0-d125-1c54d9f06115', 'f1a6fa88-14e7-fc53-10fa-dac39f8e6a32', 3, '−4', false),
('3649d585-623a-a88a-51be-6e81747034de', 'f1a6fa88-14e7-fc53-10fa-dac39f8e6a32', 4, '−3', true),
('41ac5a12-0ae0-ed1c-8b92-d51ca7084f11', '358a2334-8387-b598-8688-e605c0fe46f3', 1, '1/2', false),
('e6b9cbab-eb96-44da-a1bd-06d9eaf5999b', '358a2334-8387-b598-8688-e605c0fe46f3', 2, '3/2', true),
('dee83304-eeab-d8de-35fb-83831880e8f5', '358a2334-8387-b598-8688-e605c0fe46f3', 3, '2', false),
('06d22816-d585-1950-5552-6b35992aef5b', '358a2334-8387-b598-8688-e605c0fe46f3', 4, '2/3', false),
('ddc15fee-e22e-0b0f-ee0d-89f6e4ae53a7', '3b3544c4-1170-852d-3e25-346a9391b9c8', 1, '−3', true),
('58bf6d3b-2ec8-9561-0964-1d1e1a4c0d95', '3b3544c4-1170-852d-3e25-346a9391b9c8', 2, '3', false),
('cb2a95bc-9d17-d40e-041a-e751a2d40835', '3b3544c4-1170-852d-3e25-346a9391b9c8', 3, '−2', false),
('850ca9c8-14d6-45b0-abf7-4391977f2c6d', '3b3544c4-1170-852d-3e25-346a9391b9c8', 4, '1/3', false),
('0eeb1150-4723-be48-4074-1e550252bea3', '3335d716-11a5-31f3-d4c8-85db9ae65ce2', 1, '1 és 1', false),
('8c7f6fa6-204d-bae6-39fe-44fd7cee1eaa', '3335d716-11a5-31f3-d4c8-85db9ae65ce2', 2, '0 és 1', true),
('f90ca615-1766-81f0-ddaf-b40f885a8f42', '3335d716-11a5-31f3-d4c8-85db9ae65ce2', 3, '1 és 0', false),
('417488df-bc71-9591-530f-2670d376aad6', '3335d716-11a5-31f3-d4c8-85db9ae65ce2', 4, '0 és a', false),
('8e0386ac-e46a-7242-963e-48245c39544f', '6747fd5c-84b1-5949-004c-782913c7fbc4', 1, 'log_a b', false),
('08ec9670-0e71-913f-49e9-3641337f83c1', '6747fd5c-84b1-5949-004c-782913c7fbc4', 2, 'a · b', false),
('a564227b-f6bd-e28b-9515-8a29bfe56d74', '6747fd5c-84b1-5949-004c-782913c7fbc4', 3, 'b', true),
('20ca3edb-e556-11d1-d1db-c1525674ab2b', '6747fd5c-84b1-5949-004c-782913c7fbc4', 4, 'a', false),
('4d03bb7c-8838-9d10-1aa0-eca84b2c1abf', '8a57b5a3-9a17-57ac-67fa-9eebfa5483b4', 1, 'log_a (x · y) = log_a x + log_a y', true),
('9a918367-1dde-9149-63e5-9ca6328a6ed4', '8a57b5a3-9a17-57ac-67fa-9eebfa5483b4', 2, 'log_a (x · y) = log_a x · log_a y', false),
('b596a39a-b6ef-a557-706d-611adde58a89', '8a57b5a3-9a17-57ac-67fa-9eebfa5483b4', 3, 'log_a (x + y) = log_a x + log_a y', false),
('812450f3-d3bb-d1f1-90a2-996c67e41a71', '8a57b5a3-9a17-57ac-67fa-9eebfa5483b4', 4, 'log_a (x · y) = log_a x − log_a y', false),
('06beb8b3-341f-9a86-116c-896ae94aff8a', '09371322-d5b4-caad-1f9a-543c781bbce5', 1, 'log_a (x / y) = log_a x / log_a y', false),
('6c86ea78-5b48-1e67-7e58-e5ac2f79c16e', '09371322-d5b4-caad-1f9a-543c781bbce5', 2, 'log_a (x / y) = log_a y − log_a x', false),
('c35ceeb5-d324-9e3a-3b20-0d1601340d48', '09371322-d5b4-caad-1f9a-543c781bbce5', 3, 'log_a (x / y) = log_a x + log_a y', false),
('7daade39-1f07-3a8d-c54e-8f2ca0530c84', '09371322-d5b4-caad-1f9a-543c781bbce5', 4, 'log_a (x / y) = log_a x − log_a y', true),
('70b7fa1c-6bfa-eac5-85d5-537273bfa4a1', 'ddf66462-d3e0-5ada-a27d-909cc5d4370f', 1, 'log_a (xᵏ) = k + log_a x', false),
('997f2083-dd40-d31a-c974-ba30a4c36f46', 'ddf66462-d3e0-5ada-a27d-909cc5d4370f', 2, 'log_a (xᵏ) = log_a x / k', false),
('7d253501-e68f-995d-7b0c-d645897cc346', 'ddf66462-d3e0-5ada-a27d-909cc5d4370f', 3, 'log_a (xᵏ) = k · log_a x', true),
('e9cf8647-de8e-6c9b-b3df-27d9d9a47294', 'ddf66462-d3e0-5ada-a27d-909cc5d4370f', 4, 'log_a (xᵏ) = (log_a x)ᵏ', false),
('e2853bba-4876-9524-bfb5-0d5ff935cac1', '8acd9ec8-f12b-b4bf-10b6-8e5039d22ad9', 1, 'log_a b = log_c a / log_c b', false),
('73382e7a-0c3d-b849-296e-991953317b4c', '8acd9ec8-f12b-b4bf-10b6-8e5039d22ad9', 2, 'log_a b = log_c b · log_c a', false),
('8d503fc2-1da8-f3e2-c021-da585d4ea49a', '8acd9ec8-f12b-b4bf-10b6-8e5039d22ad9', 3, 'log_a b = log_c b − log_c a', false),
('75dd1dd2-8ff1-c025-b829-f59fa5e7cdad', '8acd9ec8-f12b-b4bf-10b6-8e5039d22ad9', 4, 'log_a b = log_c b / log_c a', true),
('3e77877a-4a67-f4b5-7f7f-9b64302c5ad4', '4bd3a514-6004-858d-d807-74e81123b2d8', 1, 'a · b', false),
('6cd88a30-b1ee-605a-c9d0-519c9cfa4464', '4bd3a514-6004-858d-d807-74e81123b2d8', 2, '0', false),
('7c15009b-e836-aeb3-2d5a-ce1ed8d0f9d5', '4bd3a514-6004-858d-d807-74e81123b2d8', 3, 'log_a b', false),
('aade4a02-c436-5f57-e8fb-a90c6fd89479', '4bd3a514-6004-858d-d807-74e81123b2d8', 4, '1', true),
('2e479631-ae9e-e809-84e3-3785f500d1ad', '782b0e93-7d2a-e62a-4381-f5e93c10436d', 1, 'Legyen u = log_a x és v = log_a y, vagyis aᵘ = x és aᵛ = y. Ekkor x · y = aᵘ · aᵛ = a^(u · v), ezért log_a (x · y) = u · v', false),
('20c511f9-44b7-a15b-6d4b-d4b7741d45b9', '782b0e93-7d2a-e62a-4381-f5e93c10436d', 2, 'Legyen u = log_a x és v = log_a y, vagyis aᵘ = x és aᵛ = y. Ekkor x + y = aᵘ + aᵛ = a^(u + v), ezért log_a (x + y) = u + v', false),
('42b7ae8b-e928-cfc0-3370-59d0025b1ed3', '782b0e93-7d2a-e62a-4381-f5e93c10436d', 3, 'Legyen u = log_a x és v = log_a y, vagyis xᵘ = a és yᵛ = a. Ekkor x · y = a^(u + v), ezért log_a (x · y) = u + v', false),
('225ec0bf-e1b8-1596-59a7-0d308ba487af', '782b0e93-7d2a-e62a-4381-f5e93c10436d', 4, 'Legyen u = log_a x és v = log_a y, vagyis aᵘ = x és aᵛ = y. Ekkor x · y = aᵘ · aᵛ = a^(u + v), ezért log_a (x · y) = u + v', true),
('f8dc7324-2f3c-49e5-2621-050109113462', 'c9c5ebe7-ae8b-778a-b15b-5677262a0f4c', 1, 'Legyen u = log_a x, vagyis aᵘ = x. Ekkor xᵏ = aᵘ · aᵏ = a^(u + k), ezért log_a (xᵏ) = k + u', false),
('4837ba58-bc90-fda7-0e7f-2da7b7b932c6', 'c9c5ebe7-ae8b-778a-b15b-5677262a0f4c', 2, 'Legyen u = log_a x, vagyis aᵘ = x. Ekkor xᵏ = (aᵘ)ᵏ = a^(uᵏ), ezért log_a (xᵏ) = uᵏ', false),
('06043f67-b47d-a864-3441-ee561581f633', 'c9c5ebe7-ae8b-778a-b15b-5677262a0f4c', 3, 'Legyen u = log_a x, vagyis aᵘ = x. Ekkor xᵏ = (aᵘ)ᵏ = a^(u · k), ezért log_a (xᵏ) = k · u', true),
('0bf6d2f0-bbfc-bbe6-a836-2fc3afa874cb', 'c9c5ebe7-ae8b-778a-b15b-5677262a0f4c', 4, 'Legyen u = log_a x, vagyis aᵘ = x. Ekkor xᵏ = (aᵘ)ᵏ = a^(u + k), ezért log_a (xᵏ) = k + u', false),
('ae9bfded-94c8-52a1-026c-d5fc9d07faa8', 'f88c4767-e7da-fa8d-7730-7053d65d183e', 1, 'Mindkettő a 10-es alapú logaritmus', false),
('1d882fa1-64c1-6672-c859-c01abef8237f', 'f88c4767-e7da-fa8d-7730-7053d65d183e', 2, 'lg a 10-es alapú, ln az e alapú logaritmus', true),
('251166a7-09ba-f65e-1d81-6aec3dfbe691', 'f88c4767-e7da-fa8d-7730-7053d65d183e', 3, 'lg az e alapú, ln a 10-es alapú logaritmus', false),
('5d2bd96d-0848-07a5-d142-c59a994fd7e1', 'f88c4767-e7da-fa8d-7730-7053d65d183e', 4, 'lg a 2-es alapú, ln a 10-es alapú logaritmus', false),
('7d490471-f452-162f-09b1-2b6f83fbe31e', '8f33e678-5295-7655-a02b-d0ffdf2f141c', 1, '7', false),
('7cff5d51-bcd4-40a3-c67f-ff400af0917e', '8f33e678-5295-7655-a02b-d0ffdf2f141c', 2, 'lg 7', false),
('6101441e-18e0-91c3-f3ea-7dd6b7b88b66', '8f33e678-5295-7655-a02b-d0ffdf2f141c', 3, '10', false),
('0d140402-fdd9-072e-9491-dfa5d7e3a50a', '8f33e678-5295-7655-a02b-d0ffdf2f141c', 4, '1', true),
('b31a99ca-0f8a-7ba9-7242-f5ca40fdd687', '3bb2f2e1-0f22-51e2-91a1-c7eeaaba5de4', 1, 'x = log₂ 5', true),
('6c402346-df61-bc50-1968-40fbe125ae9f', '3bb2f2e1-0f22-51e2-91a1-c7eeaaba5de4', 2, 'x = log₅ 2', false),
('b39c6e1b-4911-3a6c-73de-d6b14cc3ad18', '3bb2f2e1-0f22-51e2-91a1-c7eeaaba5de4', 3, 'x = 5 / 2', false),
('5f25db4e-5e1a-c399-bccd-9d67a45fcb22', '3bb2f2e1-0f22-51e2-91a1-c7eeaaba5de4', 4, 'x = 2 − 5', false),
('e3d039d1-da57-38ee-e2e8-74a26dbfc06e', '63624897-32ba-4763-f32e-7dd56c3b504e', 1, 'a² + ab + b²', false),
('b0e00181-9ba1-8aea-2ab0-7c9883bc6133', '63624897-32ba-4763-f32e-7dd56c3b504e', 2, 'a² − 2ab + b²', false),
('56d6c34a-23e1-36d8-97e3-120b0b469fb2', '63624897-32ba-4763-f32e-7dd56c3b504e', 3, 'a² + 2ab + b²', true),
('566a789e-9710-746a-5fa5-a3c72c77ba55', '63624897-32ba-4763-f32e-7dd56c3b504e', 4, 'a² + b²', false),
('4fb6ccef-b2e2-5427-5e7a-ac431a17fc74', '92a4bde8-3b94-42af-465a-d5e3a12061d2', 1, 'a² + 2ab + b²', false),
('316f3d87-18ad-b834-535c-3d47664d8629', '92a4bde8-3b94-42af-465a-d5e3a12061d2', 2, 'a² − 2ab + b²', true),
('1405b4ac-1842-e2e8-c446-57b0dddc8ca3', '92a4bde8-3b94-42af-465a-d5e3a12061d2', 3, 'a² − b²', false),
('daf70d34-4b5a-f993-5474-2cc0bea82ddd', '92a4bde8-3b94-42af-465a-d5e3a12061d2', 4, 'a² − 2ab − b²', false),
('03351fb0-a180-4ce7-37ad-63a526b6f458', '29a5c824-e90b-adb1-76b8-bda4441cd6f0', 1, '(a + b)(a − b)', true),
('52079f91-56f1-b891-1e64-68fd9b0a6541', '29a5c824-e90b-adb1-76b8-bda4441cd6f0', 2, '(a − b)²', false),
('cf1cc613-5d66-ae23-5e7b-21893e9f8d0b', '29a5c824-e90b-adb1-76b8-bda4441cd6f0', 3, '(a + b)²', false),
('36113b50-f342-69f3-d4d1-955fa4e457f2', '29a5c824-e90b-adb1-76b8-bda4441cd6f0', 4, '(a − b)(a² + ab + b²)', false),
('3f26ec51-c677-cc6d-dce2-9e8aabcf4e1b', '86cf2002-8fcb-e9ba-bb58-ee4829c06934', 1, 'a³ + 3a²b − 3ab² + b³', false),
('1c5b7b12-9bc7-ad96-c8c3-5f5190e0eed9', '86cf2002-8fcb-e9ba-bb58-ee4829c06934', 2, 'a³ + 3a²b + 3ab² + b³', true),
('cee90ada-50c4-e7b1-c070-2a20f23d8b68', '86cf2002-8fcb-e9ba-bb58-ee4829c06934', 3, 'a³ + b³', false),
('7d2a8d8c-ae52-0e3d-a546-3840a8cf9669', '86cf2002-8fcb-e9ba-bb58-ee4829c06934', 4, 'a³ + 3ab + b³', false),
('efb1b650-da65-9997-3b16-9c021d9fb7c5', '8cda21f2-c3ee-d218-dc10-f108a4f627ef', 1, '(a − b)(a² + ab + b²)', false),
('97387c3f-9356-7d7f-9035-bb50525e1876', '8cda21f2-c3ee-d218-dc10-f108a4f627ef', 2, '(a + b)³', false),
('9b7b3b0e-d232-4b6a-a497-d47665fcb0fb', '8cda21f2-c3ee-d218-dc10-f108a4f627ef', 3, '(a + b)(a² − ab + b²)', true),
('ec4a0005-b140-f629-c7d6-533e539bc77e', '8cda21f2-c3ee-d218-dc10-f108a4f627ef', 4, '(a + b)(a² + ab + b²)', false),
('0965d03d-47e6-61f3-bdb0-89b4ee8a913c', 'a4d21562-85f9-76d4-618a-abb7b6f3e8df', 1, '(a − b)(a² − ab + b²)', false),
('236f9e6a-a8f2-af80-b362-27ce28eac491', 'a4d21562-85f9-76d4-618a-abb7b6f3e8df', 2, '(a + b)(a² − ab + b²)', false),
('4afe5943-4d50-5cd3-7ed0-5f8c59da0b2a', 'a4d21562-85f9-76d4-618a-abb7b6f3e8df', 3, '(a − b)³', false),
('3264ad5d-9e96-970c-f7e2-ce47ec632d4f', 'a4d21562-85f9-76d4-618a-abb7b6f3e8df', 4, '(a − b)(a² + ab + b²)', true),
('2601a8fa-91be-2e44-46af-82764349bb68', 'd5f1eb92-0362-01f7-1a95-6b514cb2777a', 1, 'a² + b² + c² + 2abc', false),
('51c8ecc5-c98f-06d8-5e78-fb11714f91f0', 'd5f1eb92-0362-01f7-1a95-6b514cb2777a', 2, 'a² + b² + c² + 2ab + 2bc + 2ac', true),
('63b4ebb0-96de-4b41-6726-38ec3d208340', 'd5f1eb92-0362-01f7-1a95-6b514cb2777a', 3, 'a² + b² + c² + ab + bc + ac', false),
('5d0f6e3c-8acf-4986-b622-da538c1da654', 'd5f1eb92-0362-01f7-1a95-6b514cb2777a', 4, 'a² + b² + c²', false),
('b0009694-7344-def5-a486-fa8217e97a0f', '7951e2fe-192e-3d3f-9fc6-63d375f20c6f', 1, '(a + b)/2 ≤ √(a · b), egyenlőség pontosan akkor, ha a = b', false),
('14284c35-b091-2fa9-bea2-a4b67f8e4f21', '7951e2fe-192e-3d3f-9fc6-63d375f20c6f', 2, '(a + b)/2 ≥ √(a · b), egyenlőség pontosan akkor, ha a = 0', false),
('17b0dfd6-e685-956e-95fd-ebde389d31ec', '7951e2fe-192e-3d3f-9fc6-63d375f20c6f', 3, '(a + b)/2 = √(a · b) minden nemnegatív a, b esetén', false),
('ebf5a669-e867-583e-136d-9f0f700672f5', '7951e2fe-192e-3d3f-9fc6-63d375f20c6f', 4, '(a + b)/2 ≥ √(a · b), egyenlőség pontosan akkor, ha a = b', true),
('db5ec4f2-43f4-dd5a-29a7-2dc6c0ad10e7', '31953505-c67e-e3b4-16e1-30cbe13189e9', 1, '(√a + √b)² ≥ 0 egyenlőtlenségből: a + 2√(ab) + b ≥ 0, ezért (a + b)/2 ≥ −√(ab)', false),
('905d5000-01fa-b8c4-8363-c102933131af', '31953505-c67e-e3b4-16e1-30cbe13189e9', 2, '(a − b)² ≥ 0 egyenlőtlenségből: a² − 2ab + b² ≥ 0, ezért a + b ≥ 2√(ab)', false),
('19ea8545-315d-ab41-b452-78df9573f5a7', '31953505-c67e-e3b4-16e1-30cbe13189e9', 3, '(√a − √b)² ≥ 0 egyenlőtlenségből: a − 2√(ab) + b ≥ 0, ezért (a + b)/2 ≤ √(ab)', false),
('346c00ac-dff3-3dad-2996-c782cf561f76', '31953505-c67e-e3b4-16e1-30cbe13189e9', 4, '(√a − √b)² ≥ 0 egyenlőtlenségből: a − 2√(ab) + b ≥ 0, ezért (a + b)/2 ≥ √(ab)', true),
('2c9efdcf-013d-67e0-9d96-e20c1f9ca620', '7a45b417-c6ca-d09b-66eb-1a8ed95725de', 1, 'Harmonikus ≥ mértani ≥ számtani ≥ négyzetes', false),
('3d010d6e-d593-8eb9-898c-63b4b1aa1525', '7a45b417-c6ca-d09b-66eb-1a8ed95725de', 2, 'Mértani ≤ harmonikus ≤ számtani ≤ négyzetes', false),
('6a1da7c6-2fc4-7c1b-de37-64c53b533b58', '7a45b417-c6ca-d09b-66eb-1a8ed95725de', 3, 'Harmonikus ≤ számtani ≤ mértani ≤ négyzetes', false),
('d79a39ba-1ece-e6ba-8984-3b1084f86bcc', '7a45b417-c6ca-d09b-66eb-1a8ed95725de', 4, 'Harmonikus ≤ mértani ≤ számtani ≤ négyzetes', true),
('5762ef3c-a01a-a199-a5d1-a091bbfa6b38', '8768383c-9acd-dec7-9abc-27eae012cdad', 1, '(a + b) / 2', false),
('943bc91d-632a-3f23-854e-d2282c1c058d', '8768383c-9acd-dec7-9abc-27eae012cdad', 2, '2ab / (a + b)', true),
('8415529d-0527-a093-aab3-afbcf462fdfc', '8768383c-9acd-dec7-9abc-27eae012cdad', 3, '(a + b) / 2ab', false),
('66db7720-d333-dfb7-6110-eb35c1cbd6f1', '8768383c-9acd-dec7-9abc-27eae012cdad', 4, '√(ab)', false),
('b6bd3ebd-0da9-19b0-8d8a-7cfd3eb784e6', 'a2c282c6-f3f5-6cb0-06d0-f1e7e1c49cc7', 1, 'A P(x) polinom (x − a)-val való osztási maradéka P(a)', true),
('8f491d19-d52e-19cc-fbd8-e83ab958c4ba', 'a2c282c6-f3f5-6cb0-06d0-f1e7e1c49cc7', 2, 'A P(x) polinom (x − a)-val való osztási maradéka P(−a)', false),
('4f85cb8b-2f1e-becf-be29-e852533b13d2', 'a2c282c6-f3f5-6cb0-06d0-f1e7e1c49cc7', 3, 'A P(x) polinom (x − a)-val való osztási maradéka mindig 0', false),
('73a53684-219d-5056-fdcd-b8a4dbaaf2b5', 'a2c282c6-f3f5-6cb0-06d0-f1e7e1c49cc7', 4, 'A P(x) polinom (x − a)-val való osztási maradéka a P(x) együtthatóinak összege', false),
('3835c94e-f022-7a92-3d4f-8d88c897be38', '4064a004-445b-99fa-6cf9-0c66bc635050', 1, 'P(a) = 0 pontosan akkor, ha P(x) osztható (x + a)-val', false),
('90ecf3e2-3005-1bc0-1579-6ed9a618f0c8', '4064a004-445b-99fa-6cf9-0c66bc635050', 2, 'P(a) = 1 pontosan akkor, ha P(x) osztható (x − a)-val', false),
('54d2cadd-81a9-8306-6d59-494acb94fcb2', '4064a004-445b-99fa-6cf9-0c66bc635050', 3, 'P(a) = 0 pontosan akkor, ha P(x) osztható a-val', false),
('5adab97b-80fa-ece6-f812-2754b8a6eb21', '4064a004-445b-99fa-6cf9-0c66bc635050', 4, 'P(a) = 0 pontosan akkor, ha P(x) osztható (x − a)-val', true),
('2d2814d2-3e00-9e16-2fe7-867a0ccbb13a', '1abd9bd9-92c3-1b66-44c6-95e7cbdabe13', 1, 'n', true),
('113a5388-233a-e210-ff2c-5b96f3d02185', '1abd9bd9-92c3-1b66-44c6-95e7cbdabe13', 2, 'n + 1', false),
('c723eb6c-0d25-f019-5baa-4e62ee7561ef', '1abd9bd9-92c3-1b66-44c6-95e7cbdabe13', 3, 'n − 1', false),
('0814560e-e24b-ab25-4059-37ce6ea73253', '1abd9bd9-92c3-1b66-44c6-95e7cbdabe13', 4, '2n', false),
('814ac032-b591-c261-acc5-77a649a4064c', 'aa6f7dcc-3177-b3a0-34ab-4b5471b65453', 1, '1', false),
('6098592e-e0e5-2ad2-8b8c-e6636891811b', 'aa6f7dcc-3177-b3a0-34ab-4b5471b65453', 2, '7', false),
('e66ba8b7-1691-dab9-f80b-98ea4ecb5b4c', 'aa6f7dcc-3177-b3a0-34ab-4b5471b65453', 3, '9', true),
('6145ab66-3d8f-8a74-4696-de5d452b4995', 'aa6f7dcc-3177-b3a0-34ab-4b5471b65453', 4, '5', false),
('384df3f0-9403-3fe6-a93a-0e58ca2661ea', '6bb0c908-2c8d-f8c8-51fe-8c634396f3ba', 1, '(x − 2)(x − 3)', true),
('ccd3a3b1-1664-7216-cfc6-613c8d8af7a6', '6bb0c908-2c8d-f8c8-51fe-8c634396f3ba', 2, '(x + 2)(x + 3)', false),
('76e984eb-c1b5-7fc4-4e0a-afa76ef9c082', '6bb0c908-2c8d-f8c8-51fe-8c634396f3ba', 3, '(x − 1)(x − 6)', false),
('07245dce-aa18-317e-38c8-5a3540387957', '6bb0c908-2c8d-f8c8-51fe-8c634396f3ba', 4, '(x − 2)(x + 3)', false),
('1c70f2a5-9894-4ede-04fa-25270d5552fb', 'c21c1914-562b-829d-c918-693f2835921f', 1, 'Vieta-szám', false),
('ec1a0238-31a8-97da-657a-727dcfbf9216', 'c21c1914-562b-829d-c918-693f2835921f', 2, 'Abszolút érték', false),
('a92f2ad3-dc57-b81f-3283-680c2550d191', 'c21c1914-562b-829d-c918-693f2835921f', 3, 'Diszkrimináns', true),
('09d688db-e8af-164a-f9e9-21a73e6fc4b1', 'c21c1914-562b-829d-c918-693f2835921f', 4, 'Gyökjel', false),
('8c28c0e0-90b8-5f72-1aa1-f9a51540a3e1', 'e5b20033-5a0f-41b3-1d40-eddd53f7b606', 1, 'Végtelen sok', false),
('e9e1bda4-1a91-5dd4-d1e1-5af87e713044', 'e5b20033-5a0f-41b3-1d40-eddd53f7b606', 2, 'Nincs', true),
('9ce65f7c-6052-a1a0-5fa9-f4d00f693dfc', 'e5b20033-5a0f-41b3-1d40-eddd53f7b606', 3, 'Egy', false),
('8b52a2b2-da39-6b99-dffb-287426364396', 'e5b20033-5a0f-41b3-1d40-eddd53f7b606', 4, 'Kettő', false),
('cbca53f9-a17f-c063-b44d-508e0bb7626a', '6ea79c4b-c443-2628-9a63-8804b5fd4dbf', 1, '(x + 2)² − 5', false),
('4a8a6da5-8be4-420c-d1c1-49bdfaedae82', '6ea79c4b-c443-2628-9a63-8804b5fd4dbf', 2, '3(x + 2)² − 5', true),
('cd568821-204a-30b1-8f7a-179337d911ab', '6ea79c4b-c443-2628-9a63-8804b5fd4dbf', 3, '3(x + 4)² − 41', false),
('8d1a2dff-903e-b2eb-d124-2361fe0e3341', '6ea79c4b-c443-2628-9a63-8804b5fd4dbf', 4, '3(x + 2)² + 5', false),
('b5d7b821-bec7-79a2-eb18-e179b7c9adf5', 'cf8b69ee-37f1-52c0-726b-687b1849b94b', 1, '1', false),
('bcbec95b-57ee-aea7-c868-f97d01d40513', 'cf8b69ee-37f1-52c0-726b-687b1849b94b', 2, '2', false),
('7f3bad66-ce51-073d-37d0-d8d2bbeb8298', 'cf8b69ee-37f1-52c0-726b-687b1849b94b', 3, '1/2', true),
('6be862e7-5ea6-655c-b9b2-a9da57bf55d3', 'cf8b69ee-37f1-52c0-726b-687b1849b94b', 4, '1/8', false),
('96f8bd45-c90c-abdd-8ed7-e303ae58f906', 'fece3263-8b74-7c29-4ef9-5a96daf39e62', 1, 'x⁻⁷', false),
('04d62c72-2580-51f7-6052-5602ae292b6b', 'fece3263-8b74-7c29-4ef9-5a96daf39e62', 2, 'x⁻²', true),
('a5bd1636-246d-9907-1d85-6a6127ce4907', 'fece3263-8b74-7c29-4ef9-5a96daf39e62', 3, 'x⁻⁴', false),
('65bd1656-7522-715c-4bba-a473374e8957', 'fece3263-8b74-7c29-4ef9-5a96daf39e62', 4, 'x²', false),
('27d20a7e-8a39-9d27-6ae7-4d8d8da49e7b', '12b40ae2-cc98-cbc7-d71b-bb159d908027', 1, '15', false),
('aea13ee0-6f31-6305-6f37-c378f9c22b81', '12b40ae2-cc98-cbc7-d71b-bb159d908027', 2, '31', true),
('af95328e-b094-e2cd-3244-a6dbd88d75de', '12b40ae2-cc98-cbc7-d71b-bb159d908027', 3, '32', false),
('0840d45a-b62b-6e5a-3e2b-250736adff39', '12b40ae2-cc98-cbc7-d71b-bb159d908027', 4, '30', false),
('5f9a785c-7078-2384-3e2b-7d0b77da9a96', '39f5573b-c365-70a8-0b32-8da457ce3466', 1, 'Nem értelmezhető, mert a gyök alatt nem állhat negatív szám', false),
('9e29bf37-5898-1ae5-e190-fc7758aa5c15', '39f5573b-c365-70a8-0b32-8da457ce3466', 2, 'Értelmezhető, de az eredmény mindig pozitív', false),
('f73b3d5c-bcc3-b76d-3c12-1e40f3e51225', '39f5573b-c365-70a8-0b32-8da457ce3466', 3, 'Csak négyzetgyökre értelmezhető', false),
('b8802742-2dab-1703-afec-296b2aa82ede', '39f5573b-c365-70a8-0b32-8da457ce3466', 4, 'Értelmezhető, például ∛(−8) = −2', true),
('cae5e26e-966f-3b6b-e2e4-de885bbdd52e', '38d1e593-e67e-58ee-0125-b60b5d1c287b', 1, '16 és 16', false),
('60c61ab5-acbc-cdef-3352-1bd8cfef650e', '38d1e593-e67e-58ee-0125-b60b5d1c287b', 2, '−16 és −16', false),
('4ea56821-ea46-7194-ec10-4d26f8674893', '38d1e593-e67e-58ee-0125-b60b5d1c287b', 3, '−16 és 16', false),
('20511b87-2b19-6ce3-d1f1-3463b70fea22', '38d1e593-e67e-58ee-0125-b60b5d1c287b', 4, '16 és −16', true),
('c4580118-3390-8fd5-fa68-0fd4f0ea8f26', '45ffa62b-5966-227f-f605-c67a999efe72', 1, '64', false),
('3897071b-081c-9c9a-6629-5a4508800d6a', '45ffa62b-5966-227f-f605-c67a999efe72', 2, '3', false),
('93000cd8-1c93-f4a3-b969-79067d4c6a47', '45ffa62b-5966-227f-f605-c67a999efe72', 3, '8', true),
('7343a3b9-6276-a759-7185-b3bc290c18b5', '45ffa62b-5966-227f-f605-c67a999efe72', 4, '6', false),
('4ffa61e2-5f3c-ccbf-664a-c2122bc3819b', '996b4794-578e-85ff-7b5a-6728d2592061', 1, '2⁵⁰', true),
('9ea13c9f-c7ae-64d2-2b8d-b892f915aa8d', '996b4794-578e-85ff-7b5a-6728d2592061', 2, '3³⁰', false),
('2c075ea6-5e8f-9665-c7a5-479280224dc3', '996b4794-578e-85ff-7b5a-6728d2592061', 3, 'Egyenlők', false),
('1c7eeabf-c715-9c9b-aff1-502a5f6735eb', '996b4794-578e-85ff-7b5a-6728d2592061', 4, 'Nem összehasonlítható', false);
insert into public.oral_topics (slug, name, description, sort_order) values ('egyenletek-egyenlotlensegek', 'Egyenletek, egyenlőtlenségek, egyenletrendszerek', 'Ekvivalens átalakítások, másodfokú, gyökös, abszolútértékes, exponenciális és logaritmusos egyenletek, egyenletrendszerek.', 4)
on conflict (slug) do update set name = excluded.name, description = excluded.description, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '318df73d-3fc0-393f-e06f-31d9ced48921', id, 'fogalom', 'Mit nevezünk egy egyenlet gyökének (megoldásának)?', null, 'Az egyenlet megoldása az alaphalmaz azon elemeinek halmaza, amelyekre az egyenlőség igaz.', 1 from public.oral_topics where slug = 'egyenletek-egyenlotlensegek'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '6b50f3d7-ec6f-4a52-cb97-52b827650545', id, 'fogalom', 'Mikor ekvivalens két egyenlet?', null, 'Az ekvivalens egyenletek megoldáshalmaza azonos. Az átalakításnál ekvivalens lépésekre törekszünk.', 2 from public.oral_topics where slug = 'egyenletek-egyenlotlensegek'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'eac8c245-cc54-60f4-2c58-e751fa1de502', id, 'fogalom', 'Mikor nevezünk egy átalakítást következményátalakításnak?', null, 'Következményátalakításnál hamis gyök keletkezhet, ezért a kapott gyököket ellenőrizni kell.', 3 from public.oral_topics where slug = 'egyenletek-egyenlotlensegek'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'a54b0d78-e8fe-741c-ff80-4e5ef883efb9', id, 'fogalom', 'Melyik átalakítás nem ekvivalens, ezért ellenőrzés kell?', null, 'A négyzetre emelés következményátalakítás: például x = 2 négyzetre emelve x² = 4, aminek x = −2 is megoldása.', 4 from public.oral_topics where slug = 'egyenletek-egyenlotlensegek'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'efc00119-183c-d678-8888-6f37caa397bf', id, 'keplet', 'Hány megoldása van az ax = b egyenletnek a valós számok halmazán, ha a = 0 és b ≠ 0?', null, 'A 0 · x = b egyenlet bal oldala mindig 0, ami b ≠ 0 miatt nem lehet egyenlő a jobb oldallal.', 5 from public.oral_topics where slug = 'egyenletek-egyenlotlensegek'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '66295d23-8c24-5d21-3600-f7b3ac572df7', id, 'keplet', 'Hány megoldása van az ax = b egyenletnek a valós számok halmazán, ha a = 0 és b = 0?', null, 'A 0 · x = 0 egyenlet minden valós x-re igaz.', 6 from public.oral_topics where slug = 'egyenletek-egyenlotlensegek'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '719da2e0-1d1b-7659-5e13-742e4b6f924c', id, 'keplet', 'Mi az ax² + bx + c = 0 (a ≠ 0, b² − 4ac ≥ 0) másodfokú egyenlet megoldóképlete?', null, 'A teljes négyzetté alakításból adódik. A diszkrimináns b² − 4ac, a nevező 2a, és a számlálóban −b áll.', 7 from public.oral_topics where slug = 'egyenletek-egyenlotlensegek'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '21802b28-d7e8-7f75-a362-8ce85ffa2c92', id, 'bizonyitas', 'Hogyan vezethető le a másodfokú egyenlet megoldóképlete?', null, 'Az a-val osztott egyenlet x² + (b/a)x + c/a = 0. A teljes négyzet x² + 2 · (b/(2a)) · x + (b/(2a))², ezért mindkét oldalhoz hozzá kell adni (b/(2a))² − c/a-t.', 8 from public.oral_topics where slug = 'egyenletek-egyenlotlensegek'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '81cc40b4-1bd8-5443-16c0-bc64e8add732', id, 'keplet', 'Mit mondanak ki a Viète-formulák az ax² + bx + c = 0 (a ≠ 0) egyenlet x₁ és x₂ gyökeire?', null, 'Az a(x − x₁)(x − x₂) alakot kifejtve az x együtthatója −a(x₁ + x₂), a konstans tag a · x₁x₂. Ezt kell összevetni b-vel és c-vel.', 9 from public.oral_topics where slug = 'egyenletek-egyenlotlensegek'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '8c83ccad-108b-ba0b-f79c-0772cf9709fc', id, 'bizonyitas', 'Hogyan bizonyítjuk a Viète-formulákat?', null, 'Az együtthatók összevetéséből −a(x₁ + x₂) = b és a · x₁x₂ = c adódik.', 10 from public.oral_topics where slug = 'egyenletek-egyenlotlensegek'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '102915b8-b4d0-7d8f-4987-88813af4a8d8', id, 'keplet', 'Egy másodfokú egyenlet diszkriminánsa 0. Hány valós gyöke van?', null, 'D = 0 esetén a megoldóképletben a ± tag eltűnik, így x = −b/(2a).', 11 from public.oral_topics where slug = 'egyenletek-egyenlotlensegek'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '27cbafe2-01f2-0f8a-272e-29dfea4ef829', id, 'keplet', 'Mi az x² − 7x + 10 = 0 egyenlet gyökeinek összege és szorzata?', null, 'A Viète-formulák szerint x₁ + x₂ = 7 és x₁ · x₂ = 10, a gyökök 2 és 5.', 12 from public.oral_topics where slug = 'egyenletek-egyenlotlensegek'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'b825985e-51d7-e562-f158-695c82b6ff85', id, 'keplet', 'Mely m értékekre van az x² + mx + 9 = 0 egyenletnek két különböző valós gyöke?', null, 'D = m² − 36 > 0, ami m < −6 vagy m > 6 esetén teljesül.', 13 from public.oral_topics where slug = 'egyenletek-egyenlotlensegek'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '1a1ea444-d866-d403-6b6e-c43816936926', id, 'keplet', 'Mi a megoldáshalmaza az x² − 5x + 6 ≥ 0 egyenlőtlenségnek?', null, 'A gyökök 2 és 3, a parabola felfelé nyílik, ezért a gyökökön kívül (és a gyökökben) nemnegatív.', 14 from public.oral_topics where slug = 'egyenletek-egyenlotlensegek'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '2545534d-b963-a897-8ca5-34cf31b75404', id, 'keplet', 'Mi a megoldáshalmaza az x² − 5x + 6 < 0 egyenlőtlenségnek?', null, 'A felfelé nyíló parabola a két gyök között negatív.', 15 from public.oral_topics where slug = 'egyenletek-egyenlotlensegek'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'ebd48392-ef88-cd19-035f-d4c96bacced3', id, 'keplet', 'Mi a megoldása a −2x > 6 egyenlőtlenségnek?', null, 'Negatív számmal osztva az egyenlőtlenség iránya megfordul.', 16 from public.oral_topics where slug = 'egyenletek-egyenlotlensegek'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '0bd2d852-24c7-31eb-52b1-10c75d17b755', id, 'fogalom', 'Mi történik az egyenlőtlenség irányával, ha mindkét oldalt negatív számmal szorozzuk?', null, 'Negatív számmal szorozva a rendezés sorrendje megfordul, például 2 < 3, de −2 > −3.', 17 from public.oral_topics where slug = 'egyenletek-egyenlotlensegek'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '451e64a2-c800-99b3-275b-263ac88056a6', id, 'keplet', 'Mi a megoldáshalmaza az (x − 1)/(x + 2) > 0 egyenlőtlenségnek?', null, 'A hányados pozitív, ha a számláló és a nevező azonos előjelű: mindkettő pozitív (x > 1) vagy mindkettő negatív (x < −2).', 18 from public.oral_topics where slug = 'egyenletek-egyenlotlensegek'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'b55f8237-f5ed-5457-c74a-096f1083a690', id, 'fogalom', 'Mit kell mindig megvizsgálni egy törtes egyenlet megoldásakor?', null, 'A nevező nulla értéke nem megengedett, az ilyen gyök kiesik.', 19 from public.oral_topics where slug = 'egyenletek-egyenlotlensegek'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '05fdd754-89f9-5e1b-35a5-a0498777e4a1', id, 'fogalom', 'Mi az értelmezési tartománya a √(x − 2) kifejezésnek a valós számokon?', null, 'A négyzetgyök alatt nemnegatív szám állhat.', 20 from public.oral_topics where slug = 'egyenletek-egyenlotlensegek'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '9e297771-f296-49db-ef18-93e4b200a38c', id, 'fogalom', 'Milyen feltételnek kell teljesülnie a log_a (f(x)) kifejezés értelmezéséhez?', null, 'A logaritmus argumentuma pozitív kell legyen.', 21 from public.oral_topics where slug = 'egyenletek-egyenlotlensegek'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'a7b54745-25ae-5cdd-3db3-09ac1d77a931', id, 'keplet', 'Oldd meg a valós számokon: √(x + 6) = x.', null, 'Négyzetre emelés után x² − x − 6 = 0, gyökei 3 és −2. Az x = −2 hamis gyök, mert √4 = 2 ≠ −2.', 22 from public.oral_topics where slug = 'egyenletek-egyenlotlensegek'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '6d923fa7-94d8-837b-4194-c8d034b48e26', id, 'keplet', 'Oldd meg a valós számokon: |2x − 3| = 5.', null, '2x − 3 = 5, azaz x = 4, vagy 2x − 3 = −5, azaz x = −1.', 23 from public.oral_topics where slug = 'egyenletek-egyenlotlensegek'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '6fbbd180-7fb0-d547-dfa1-affa2cdeac68', id, 'keplet', 'Mi a megoldáshalmaza az |x| < a egyenlőtlenségnek, ha a > 0?', null, 'Az |x| < a azt jelenti, hogy x 0-tól mért távolsága kisebb, mint a.', 24 from public.oral_topics where slug = 'egyenletek-egyenlotlensegek'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '8c0bb9d6-65a7-a7e2-6c77-f6949ff2974b', id, 'keplet', 'Mi a megoldáshalmaza az |x| > a egyenlőtlenségnek, ha a > 0?', null, 'Az |x| > a azt jelenti, hogy x távolsága 0-tól nagyobb, mint a.', 25 from public.oral_topics where slug = 'egyenletek-egyenlotlensegek'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'b96cfecd-e3fb-f2b8-1ff0-9b6b6ffb68f9', id, 'keplet', 'Oldd meg a valós számokon: 2^(x + 1) = 32.', null, '32 = 2⁵, ezért x + 1 = 5, x = 4.', 26 from public.oral_topics where slug = 'egyenletek-egyenlotlensegek'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '0dab6d52-adab-c5f7-4f5e-400fe0a81224', id, 'keplet', 'Oldd meg a valós számokon: 9ˣ − 4 · 3ˣ + 3 = 0.', null, 'Legyen y = 3ˣ > 0. Ekkor y² − 4y + 3 = 0, y = 1 vagy y = 3, vagyis x = 0 vagy x = 1.', 27 from public.oral_topics where slug = 'egyenletek-egyenlotlensegek'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'a1145790-4f82-ccf4-e365-fb86010c3cc3', id, 'keplet', 'Oldd meg a valós számokon: log₂ (x − 1) = 3.', null, 'A logaritmus definíciója szerint x − 1 = 2³ = 8.', 28 from public.oral_topics where slug = 'egyenletek-egyenlotlensegek'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'd908ec1b-e405-08dc-86d3-875e7e993bf7', id, 'keplet', 'Oldd meg a valós számokon: log₂ x + log₂ (x − 2) = 3.', null, 'A feltétel x > 2. Az egyenlet log₂ (x(x − 2)) = 3, így x² − 2x − 8 = 0, gyökei 4 és −2. Csak a 4 felel meg a feltételnek.', 29 from public.oral_topics where slug = 'egyenletek-egyenlotlensegek'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'c8395f32-0448-c56e-64f8-fc42c26b891e', id, 'keplet', 'Mi az egyenlőtlenség iránya log_a x < log_a y esetén, ha 0 < a < 1 és x, y > 0?', null, 'Ha 0 < a < 1, a logaritmusfüggvény szigorúan csökkenő, ezért az egyenlőtlenség iránya megfordul.', 30 from public.oral_topics where slug = 'egyenletek-egyenlotlensegek'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '51802155-100e-c631-3502-92adeebfe686', id, 'keplet', 'Hány megoldása van a következő egyenletrendszernek: x + y = 4 és 2x + 2y = 8?', null, 'A második egyenlet az első kétszerese, ezért minden olyan (x; y) megoldás, amelyre x + y = 4.', 31 from public.oral_topics where slug = 'egyenletek-egyenlotlensegek'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'ba4be7a2-cb19-c40a-5bc5-e2df2a84d230', id, 'keplet', 'Hány megoldása van a következő egyenletrendszernek: x + y = 4 és x + y = 5?', null, 'Egyszerre nem lehet x + y értéke 4 és 5.', 32 from public.oral_topics where slug = 'egyenletek-egyenlotlensegek'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'f2c02c1e-d00e-b1a1-f55c-36f8806b6c83', id, 'keplet', 'Oldd meg: x + y = 5 és x · y = 6.', null, 'Az x és y az t² − 5t + 6 = 0 egyenlet gyökei, azaz 2 és 3.', 33 from public.oral_topics where slug = 'egyenletek-egyenlotlensegek'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'd6336f83-5579-9b71-41a8-c4702df3a73d', id, 'keplet', 'Oldd meg a valós számokon: x⁴ − 5x² + 4 = 0.', null, 'Legyen y = x². Ekkor y² − 5y + 4 = 0, y = 1 vagy y = 4, így x = ±1 vagy x = ±2.', 34 from public.oral_topics where slug = 'egyenletek-egyenlotlensegek'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '9f5c419c-1b64-52f8-f41d-ba7b55fd61c5', id, 'fogalom', 'Mit jelent az egyenlet alaphalmaza?', null, 'Ugyanazt az egyenletet különböző alaphalmazokon különbözően oldhatjuk meg, például egész vagy valós számok között.', 35 from public.oral_topics where slug = 'egyenletek-egyenlotlensegek'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'f59efe99-f5de-e378-cad2-fc0e87d6501b', id, 'fogalom', 'Mikor mondjuk, hogy egy egyenlőtlenségrendszer megoldáshalmaza az egyenlőtlenségek megoldáshalmazainak metszete?', null, 'Az „és” kapcsolat a megoldáshalmazok metszetét jelenti.', 36 from public.oral_topics where slug = 'egyenletek-egyenlotlensegek'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'b71f3360-f74c-d550-04df-bfbf1677204e', id, 'keplet', 'Mi a megoldása az 1/x < 1 egyenlőtlenségnek a valós számokon?', null, 'x > 0 esetén 1 < x. x < 0 esetén a bal oldal negatív, tehát mindig kisebb 1-nél. Így x < 0 vagy x > 1.', 37 from public.oral_topics where slug = 'egyenletek-egyenlotlensegek'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '261acd2e-bd9d-e4f2-c0d8-eace132c4c4f', id, 'keplet', 'Oldd meg a valós számokon: (x − 3)(x + 1) = 0.', null, 'Egy szorzat akkor 0, ha valamelyik tényezője 0.', 38 from public.oral_topics where slug = 'egyenletek-egyenlotlensegek'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'd84ffa6e-6086-cf60-b062-de370faf882e', id, 'fogalom', 'Mit nevezünk paraméteres egyenletnek?', null, 'A paraméter értékétől függően az egyenletnek lehet nulla, egy, két vagy akárhány megoldása.', 39 from public.oral_topics where slug = 'egyenletek-egyenlotlensegek'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'bf2bb0c6-c5d5-7d93-1228-4625d077a21d', id, 'keplet', 'Mikor ekvivalens a kétoldali négyzetre emelés?', null, 'Nemnegatív a és b esetén a = b ⇔ a² = b².', 40 from public.oral_topics where slug = 'egyenletek-egyenlotlensegek'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'c3141bd3-7b86-a948-3c4f-7412390aaaa4', id, 'keplet', 'Oldd meg a valós számokon: x² = 5x.', null, 'x² − 5x = 0, x(x − 5) = 0. Osztással az x = 0 gyök elveszne.', 41 from public.oral_topics where slug = 'egyenletek-egyenlotlensegek'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '3a285f09-242b-e3f1-c217-329545402df0', id, 'fogalom', 'Mi a gyökvesztés oka lehet egy egyenlet átalakításakor?', null, 'Ha x-szel osztunk, az x = 0 megoldás elveszhet.', 42 from public.oral_topics where slug = 'egyenletek-egyenlotlensegek'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '75e71525-9d07-9e7c-fe4b-47040b5e9c0f', id, 'keplet', 'Hány megoldása van az x² + 1 = 0 egyenletnek a valós számokon?', null, 'x² ≥ 0, ezért x² + 1 ≥ 1 > 0 minden valós x-re.', 43 from public.oral_topics where slug = 'egyenletek-egyenlotlensegek'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '38552a63-e258-25cd-cce1-5103c0bf38da', id, 'keplet', 'Mi a megoldása az x/(x − 2) = 2/(x − 2) egyenletnek a valós számokon?', null, 'A feltétel x ≠ 2. A nevezőkkel szorozva x = 2 adódik, ami nem megengedett, így nincs megoldás.', 44 from public.oral_topics where slug = 'egyenletek-egyenlotlensegek'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'fa2eb835-d49b-3a8b-50f9-3ad1aef89874', id, 'keplet', 'Mi a megoldása a 2^x > 8 egyenlőtlenségnek?', null, 'A 2ˣ szigorúan növekvő, és 2³ = 8.', 45 from public.oral_topics where slug = 'egyenletek-egyenlotlensegek'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '0d8dcf2c-f418-52e1-1754-470272c0346e', id, 'keplet', 'Mi a megoldása a (1/2)ˣ > 4 egyenlőtlenségnek?', null, '(1/2)ˣ = 2⁻ˣ > 2², tehát −x > 2, azaz x < −2.', 46 from public.oral_topics where slug = 'egyenletek-egyenlotlensegek'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '475b8eba-c973-59cb-a596-ec542e685637', id, 'keplet', 'Mi a megoldása a log₃ x > 2 egyenlőtlenségnek?', null, 'A 3-as alapú logaritmusfüggvény növekvő, és log₃ 9 = 2.', 47 from public.oral_topics where slug = 'egyenletek-egyenlotlensegek'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '69e4e90e-5c9c-8a70-d1f7-c86f9ba725be', id, 'keplet', 'Oldd meg: x + y = 7 és x − y = 1.', null, 'A két egyenlet összegéből 2x = 8, x = 4, és y = 3.', 48 from public.oral_topics where slug = 'egyenletek-egyenlotlensegek'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'b5a05729-398b-716b-59bb-903e8979bb26', id, 'keplet', 'Oldd meg: 2x + 3y = 12 és x − y = 1.', null, 'y = x − 1-et behelyettesítve 5x − 3 = 12, x = 3 és y = 2.', 49 from public.oral_topics where slug = 'egyenletek-egyenlotlensegek'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'da05a6e3-827a-4b80-934d-74dc710ce61d', id, 'tetel', 'Mi az a(x − x₁)(x − x₂) alak neve és mikor írható fel?', null, 'A gyöktényezős alak a másodfokú függvény zérushelyeit mutatja meg.', 50 from public.oral_topics where slug = 'egyenletek-egyenlotlensegek'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'ca9e760b-c91e-093c-208b-644f712035f9', id, 'tetel', 'Mit állít az algebra alaptétele a polinomok gyökeiről?', null, 'A tétel a komplex számok körében érvényes, valósban nem mindig van valós gyök (például x² + 1).', 51 from public.oral_topics where slug = 'egyenletek-egyenlotlensegek'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '61800d61-5331-9945-56e6-e77dd9ca53e3', id, 'tetel', 'Mit állít a racionális gyökökre vonatkozó tétel egész együtthatós aₙxⁿ + … + a₀ polinomra?', null, 'Így a lehetséges racionális gyökök listája véges.', 52 from public.oral_topics where slug = 'egyenletek-egyenlotlensegek'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '9b921066-7667-2239-72c5-90b98218c519', id, 'keplet', 'Mi a lehetséges racionális gyökök listája a 2x³ − 3x² − 3x + 2 polinomnál?', null, 'p osztója a 2-nek (±1, ±2), q osztója a 2-nek (1, 2), ezért p/q ∈ {±1, ±2, ±1/2}.', 53 from public.oral_topics where slug = 'egyenletek-egyenlotlensegek'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '029abe85-313f-c98a-5138-c52115f84aa4', id, 'keplet', 'Mi a megoldása az x³ − x = 0 egyenletnek a valós számokon?', null, 'x(x − 1)(x + 1) = 0.', 54 from public.oral_topics where slug = 'egyenletek-egyenlotlensegek'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '665345df-9ca7-88eb-3708-12d71b1fde5c', id, 'keplet', 'Mennyi az x² − 6x + 9 = 0 egyenlet gyökeinek száma?', null, 'x² − 6x + 9 = (x − 3)², ezért x = 3 kettős gyök.', 55 from public.oral_topics where slug = 'egyenletek-egyenlotlensegek'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '63e5a042-287c-66ef-7b2f-1c170e8cbec0', id, 'keplet', 'Mi az x² + 4x + 5 = 0 egyenlet megoldáshalmaza a valós számokon?', null, 'D = 16 − 20 = −4 < 0, ezért nincs valós gyök.', 56 from public.oral_topics where slug = 'egyenletek-egyenlotlensegek'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'f4194fe9-6fe4-b9f2-86c3-0e8959ad3389', id, 'fogalom', 'Mi a különbség az azonosság és az egyenlet között?', null, 'Például (a + b)² = a² + 2ab + b² azonosság, mert minden a, b-re igaz.', 57 from public.oral_topics where slug = 'egyenletek-egyenlotlensegek'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '98c6db91-06c6-f9fc-557b-edae6a0ebb2d', id, 'bizonyitas', 'Hogyan bizonyítható, hogy az x² − 2 = 0 egyenletnek nincs racionális gyöke?', null, 'Indirekt bizonyítás: a feltételezett törtről kiderül, hogy nem lehet egyszerűsített.', 58 from public.oral_topics where slug = 'egyenletek-egyenlotlensegek'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '02405bd5-8ae9-1be4-a51c-d815ee022554', id, 'bizonyitas', 'Hogyan bizonyítható az |a + b| ≤ |a| + |b| háromszög-egyenlőtlenség?', null, 'A kapott kettős egyenlőtlenség az abszolút értéket korlátozza.', 59 from public.oral_topics where slug = 'egyenletek-egyenlotlensegek'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '862b01aa-76fc-490c-c30a-c10cf03e2859', id, 'bizonyitas', 'Hogyan bizonyítható, hogy ha a > 0 és b > 0, akkor a² + b² ≥ 2ab?', null, 'Az egyenlőség akkor áll, ha a = b.', 60 from public.oral_topics where slug = 'egyenletek-egyenlotlensegek'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
delete from public.oral_question_options where question_id in ('318df73d-3fc0-393f-e06f-31d9ced48921','6b50f3d7-ec6f-4a52-cb97-52b827650545','eac8c245-cc54-60f4-2c58-e751fa1de502','a54b0d78-e8fe-741c-ff80-4e5ef883efb9','efc00119-183c-d678-8888-6f37caa397bf','66295d23-8c24-5d21-3600-f7b3ac572df7','719da2e0-1d1b-7659-5e13-742e4b6f924c','21802b28-d7e8-7f75-a362-8ce85ffa2c92','81cc40b4-1bd8-5443-16c0-bc64e8add732','8c83ccad-108b-ba0b-f79c-0772cf9709fc','102915b8-b4d0-7d8f-4987-88813af4a8d8','27cbafe2-01f2-0f8a-272e-29dfea4ef829','b825985e-51d7-e562-f158-695c82b6ff85','1a1ea444-d866-d403-6b6e-c43816936926','2545534d-b963-a897-8ca5-34cf31b75404','ebd48392-ef88-cd19-035f-d4c96bacced3','0bd2d852-24c7-31eb-52b1-10c75d17b755','451e64a2-c800-99b3-275b-263ac88056a6','b55f8237-f5ed-5457-c74a-096f1083a690','05fdd754-89f9-5e1b-35a5-a0498777e4a1','9e297771-f296-49db-ef18-93e4b200a38c','a7b54745-25ae-5cdd-3db3-09ac1d77a931','6d923fa7-94d8-837b-4194-c8d034b48e26','6fbbd180-7fb0-d547-dfa1-affa2cdeac68','8c0bb9d6-65a7-a7e2-6c77-f6949ff2974b','b96cfecd-e3fb-f2b8-1ff0-9b6b6ffb68f9','0dab6d52-adab-c5f7-4f5e-400fe0a81224','a1145790-4f82-ccf4-e365-fb86010c3cc3','d908ec1b-e405-08dc-86d3-875e7e993bf7','c8395f32-0448-c56e-64f8-fc42c26b891e','51802155-100e-c631-3502-92adeebfe686','ba4be7a2-cb19-c40a-5bc5-e2df2a84d230','f2c02c1e-d00e-b1a1-f55c-36f8806b6c83','d6336f83-5579-9b71-41a8-c4702df3a73d','9f5c419c-1b64-52f8-f41d-ba7b55fd61c5','f59efe99-f5de-e378-cad2-fc0e87d6501b','b71f3360-f74c-d550-04df-bfbf1677204e','261acd2e-bd9d-e4f2-c0d8-eace132c4c4f','d84ffa6e-6086-cf60-b062-de370faf882e','bf2bb0c6-c5d5-7d93-1228-4625d077a21d','c3141bd3-7b86-a948-3c4f-7412390aaaa4','3a285f09-242b-e3f1-c217-329545402df0','75e71525-9d07-9e7c-fe4b-47040b5e9c0f','38552a63-e258-25cd-cce1-5103c0bf38da','fa2eb835-d49b-3a8b-50f9-3ad1aef89874','0d8dcf2c-f418-52e1-1754-470272c0346e','475b8eba-c973-59cb-a596-ec542e685637','69e4e90e-5c9c-8a70-d1f7-c86f9ba725be','b5a05729-398b-716b-59bb-903e8979bb26','da05a6e3-827a-4b80-934d-74dc710ce61d','ca9e760b-c91e-093c-208b-644f712035f9','61800d61-5331-9945-56e6-e77dd9ca53e3','9b921066-7667-2239-72c5-90b98218c519','029abe85-313f-c98a-5138-c52115f84aa4','665345df-9ca7-88eb-3708-12d71b1fde5c','63e5a042-287c-66ef-7b2f-1c170e8cbec0','f4194fe9-6fe4-b9f2-86c3-0e8959ad3389','98c6db91-06c6-f9fc-557b-edae6a0ebb2d','02405bd5-8ae9-1be4-a51c-d815ee022554','862b01aa-76fc-490c-c30a-c10cf03e2859');
insert into public.oral_question_options (id, question_id, position, text, is_correct) values
('09648254-6be8-f3dc-b9e8-a4061e8e98c3', '318df73d-3fc0-393f-e06f-31d9ced48921', 1, 'Az alaphalmaz bármely elemét', false),
('fa4cc02a-20b4-de4b-608f-8057535d040a', '318df73d-3fc0-393f-e06f-31d9ced48921', 2, 'Az alaphalmaz azon elemét, amelyet az ismeretlen helyére írva igaz egyenlőséget kapunk', true),
('d128d2e7-b83b-e9f8-fd39-f6e15c7833d3', '318df73d-3fc0-393f-e06f-31d9ced48921', 3, 'Az egyenlet bal oldalának értékét', false),
('a8beecf4-a8b9-3160-4b60-128a981c78c1', '318df73d-3fc0-393f-e06f-31d9ced48921', 4, 'Az egyenlet jobb oldalának értékét', false),
('130092b5-1028-3cd8-bd81-ad925ccc394c', '6b50f3d7-ec6f-4a52-cb97-52b827650545', 1, 'Ha az egyik megoldáshalmaza része a másikénak', false),
('5b861a15-1356-2510-cc61-87f466806d5c', '6b50f3d7-ec6f-4a52-cb97-52b827650545', 2, 'Ha ugyanazon az alaphalmazon megoldáshalmazuk megegyezik', true),
('203bfc4e-205b-ecd3-9ee0-0700e184f760', '6b50f3d7-ec6f-4a52-cb97-52b827650545', 3, 'Ha mindkettőnek pontosan egy megoldása van', false),
('13931510-e9dd-bf86-4310-2cf7e709be02', '6b50f3d7-ec6f-4a52-cb97-52b827650545', 4, 'Ha ugyanannyi tagjuk van', false),
('17914892-ae40-32b2-10a7-9f49156ea59b', 'eac8c245-cc54-60f4-2c58-e751fa1de502', 1, 'Ha az új egyenlet megoldáshalmaza az eredetivel megegyezik', false),
('cc7514f0-c221-84ed-87fa-10a92fc9361a', 'eac8c245-cc54-60f4-2c58-e751fa1de502', 2, 'Ha az új egyenletnek nincs megoldása', false),
('15faa27d-0da0-2600-7bb7-95489afeb683', 'eac8c245-cc54-60f4-2c58-e751fa1de502', 3, 'Ha az új egyenlet megoldáshalmaza tartalmazza az eredeti megoldáshalmazát, de nagyobb is lehet', true),
('cc83baaf-e2c3-99b7-2d5f-b77eab87d985', 'eac8c245-cc54-60f4-2c58-e751fa1de502', 4, 'Ha az új egyenlet megoldáshalmaza része az eredetinek, de kisebb is lehet', false),
('a2b0c293-62ec-c0a4-4bee-d94bb65c8986', 'a54b0d78-e8fe-741c-ff80-4e5ef883efb9', 1, 'Az egyenlet két oldalának felcserélése', false),
('3a12ea4b-30c9-4362-541c-8dc735b0ab5f', 'a54b0d78-e8fe-741c-ff80-4e5ef883efb9', 2, 'Mindkét oldal négyzetre emelése', true),
('5e3e32cd-b26c-fd86-a7d3-9d6d10ec245d', 'a54b0d78-e8fe-741c-ff80-4e5ef883efb9', 3, 'Mindkét oldalhoz ugyanazt a számot hozzáadni', false),
('f1a3b581-7c88-17e5-3380-1772f60abd19', 'a54b0d78-e8fe-741c-ff80-4e5ef883efb9', 4, 'Mindkét oldalt nullától különböző számmal szorozni', false),
('ea00daec-973c-2e7f-3904-34336ef639c8', 'efc00119-183c-d678-8888-6f37caa397bf', 1, 'Egy megoldás', false),
('74bf549a-6981-99fd-45e6-8bbe35d8b898', 'efc00119-183c-d678-8888-6f37caa397bf', 2, 'Két megoldás', false),
('199f0555-a357-3bc0-190b-6b29a3aaa82a', 'efc00119-183c-d678-8888-6f37caa397bf', 3, 'Végtelen sok megoldás', false),
('2134a0bd-f944-f694-4c45-478ed6240734', 'efc00119-183c-d678-8888-6f37caa397bf', 4, 'Nincs megoldás', true),
('138c18c4-76c2-f33a-fea0-6108dd5f52ed', '66295d23-8c24-5d21-3600-f7b3ac572df7', 1, 'Végtelen sok', true),
('81291cf1-0bc6-fbd8-968f-c91e79b6cac4', '66295d23-8c24-5d21-3600-f7b3ac572df7', 2, 'Nincs megoldás', false),
('990fa65d-d31d-8666-2925-356102999fc4', '66295d23-8c24-5d21-3600-f7b3ac572df7', 3, 'Egy megoldás', false),
('adbccb2b-27fa-4774-bd9b-6ef70b728769', '66295d23-8c24-5d21-3600-f7b3ac572df7', 4, 'Két megoldás', false),
('93513878-478f-dbd3-16d6-cb191fbd4327', '719da2e0-1d1b-7659-5e13-742e4b6f924c', 1, 'x₁,₂ = (−b ± √(b² − 4ac)) / a', false),
('3964bfb7-bdba-801e-d563-afdd1344b952', '719da2e0-1d1b-7659-5e13-742e4b6f924c', 2, 'x₁,₂ = (−b ± √(b² − 4ac)) / (2a)', true),
('2a616a36-b039-89e4-ada2-a915d66367e1', '719da2e0-1d1b-7659-5e13-742e4b6f924c', 3, 'x₁,₂ = (−b ± √(b² + 4ac)) / (2a)', false),
('8c325bcf-9803-8fe2-cf89-c1041f2821b3', '719da2e0-1d1b-7659-5e13-742e4b6f924c', 4, 'x₁,₂ = (b ± √(b² − 4ac)) / (2a)', false),
('9e6d6878-9a55-68a9-a68c-16bdcaf77abd', '21802b28-d7e8-7f75-a362-8ce85ffa2c92', 1, 'Az ax² + bx + c = 0 egyenletet a-val osztva, majd teljes négyzetté alakítva (x + b/(2a))² = (b² − 4ac)/(4a²), amiből gyökvonással x = (−b ± √(b² − 4ac))/(2a)', true),
('10b49694-7f24-8926-e963-a17b6d14628d', '21802b28-d7e8-7f75-a362-8ce85ffa2c92', 2, 'Az ax² + bx + c = 0 egyenletet a-val osztva, majd teljes négyzetté alakítva (x + b/a)² = (b² − 4ac)/(4a²), amiből gyökvonással x = (−b ± √(b² − 4ac))/(2a)', false),
('d85d399a-7186-8152-29cf-02a1e1cd51ab', '21802b28-d7e8-7f75-a362-8ce85ffa2c92', 3, 'Az ax² + bx + c = 0 egyenletet a-val szorozva, majd teljes négyzetté alakítva (x + b/(2a))² = (b² + 4ac)/(4a²), amiből gyökvonással x = (−b ± √(b² + 4ac))/(2a)', false),
('abfb5598-10a2-0af6-0598-26ca1e413a86', '21802b28-d7e8-7f75-a362-8ce85ffa2c92', 4, 'Az ax² + bx + c = 0 egyenletben x-et kiemelve x(ax + b) = −c, amiből x = −c/(ax + b)', false),
('4b0a0fbc-3d78-b33c-aa5c-fc98b2722747', '81cc40b4-1bd8-5443-16c0-bc64e8add732', 1, 'x₁ + x₂ = b/a és x₁ · x₂ = c/a', false),
('32d4cea4-de28-a647-c0d7-af1fa3bcae2b', '81cc40b4-1bd8-5443-16c0-bc64e8add732', 2, 'x₁ + x₂ = −b/a és x₁ · x₂ = −c/a', false),
('fa3ff0cc-ab50-4c02-8d90-6b91ce55ee51', '81cc40b4-1bd8-5443-16c0-bc64e8add732', 3, 'x₁ + x₂ = −b/(2a) és x₁ · x₂ = c/a', false),
('26946271-1c85-2f3d-0145-8e1e95e41ad5', '81cc40b4-1bd8-5443-16c0-bc64e8add732', 4, 'x₁ + x₂ = −b/a és x₁ · x₂ = c/a', true),
('c0b4792f-999d-52d9-8e84-b3a0ef2e8f16', '8c83ccad-108b-ba0b-f79c-0772cf9709fc', 1, 'Az ax² + bx + c = a(x − x₁)(x − x₂) = ax² − a(x₁ + x₂)x + a · x₁x₂ azonosság együtthatóit összehasonlítjuk', true),
('6ea22132-a639-15da-3168-ae01c24b613d', '8c83ccad-108b-ba0b-f79c-0772cf9709fc', 2, 'Az ax² + bx + c = a(x + x₁)(x + x₂) = ax² + a(x₁ + x₂)x + a · x₁x₂ azonosság együtthatóit összehasonlítjuk', false),
('c026295c-d541-fbc6-82ac-1f95f5387692', '8c83ccad-108b-ba0b-f79c-0772cf9709fc', 3, 'Az ax² + bx + c = (x − x₁)(x − x₂) azonosság együtthatóit összehasonlítjuk', false),
('b6e39ea9-4ea5-fc84-fc22-8f8c1de6ea7a', '8c83ccad-108b-ba0b-f79c-0772cf9709fc', 4, 'A megoldóképletből kivonjuk a két gyököt, és az eredményt a-val szorozzuk', false),
('79a4464c-8656-2968-4503-e7f7d95e73a6', '102915b8-b4d0-7d8f-4987-88813af4a8d8', 1, 'Kettő különböző', false),
('e3155144-8e96-38d2-08b5-254ca6b758fc', '102915b8-b4d0-7d8f-4987-88813af4a8d8', 2, 'Nincs', false),
('b2194319-37a1-8ecd-1795-92d4388e3eab', '102915b8-b4d0-7d8f-4987-88813af4a8d8', 3, 'Végtelen sok', false),
('5ccb7c9b-1337-b0ac-c2f1-4671849302c9', '102915b8-b4d0-7d8f-4987-88813af4a8d8', 4, 'Egy (kettős gyök)', true),
('733aa71b-69db-8d1d-50c7-43ccd6b0b8fb', '27cbafe2-01f2-0f8a-272e-29dfea4ef829', 1, '−7 és 10', false),
('586e9126-7b20-7499-4795-e799263d0574', '27cbafe2-01f2-0f8a-272e-29dfea4ef829', 2, '7 és −10', false),
('81f7a40f-118f-6836-acdb-a8b8bf8b6c92', '27cbafe2-01f2-0f8a-272e-29dfea4ef829', 3, '−7 és −10', false),
('c909ae65-7917-b732-b856-0059b85f570e', '27cbafe2-01f2-0f8a-272e-29dfea4ef829', 4, '7 és 10', true),
('06e006bc-2ed3-99f6-865d-efd7c67f5b36', 'b825985e-51d7-e562-f158-695c82b6ff85', 1, '−6 < m < 6', false),
('b34f4dea-f073-d69e-0c8a-1c59fb7e1092', 'b825985e-51d7-e562-f158-695c82b6ff85', 2, 'm ≥ 6', false),
('405b0cae-6447-7152-7154-b1b12b4cfd00', 'b825985e-51d7-e562-f158-695c82b6ff85', 3, 'm = ±6', false),
('87fe9ca7-5a00-2453-3d4f-e1e0ea07e830', 'b825985e-51d7-e562-f158-695c82b6ff85', 4, 'm < −6 vagy m > 6', true),
('d9fdf348-3ee3-0489-bab4-1cfec18fde39', '1a1ea444-d866-d403-6b6e-c43816936926', 1, 'x ≤ 2 vagy x ≥ 3', true),
('53909780-a5e8-9c2b-2d9b-0cf64cd094eb', '1a1ea444-d866-d403-6b6e-c43816936926', 2, '2 ≤ x ≤ 3', false),
('70257b63-df51-6cc5-c81e-92901a1fa426', '1a1ea444-d866-d403-6b6e-c43816936926', 3, 'x ≥ 3', false),
('708654d6-7f90-7e7e-e09a-1dfb88f5258f', '1a1ea444-d866-d403-6b6e-c43816936926', 4, 'x ≤ 2', false),
('e4f9c7a5-4dba-9427-c5bb-0c32496f5c1f', '2545534d-b963-a897-8ca5-34cf31b75404', 1, '2 < x < 3', true),
('72ff9fbf-ec14-da6c-5eed-e4947f585788', '2545534d-b963-a897-8ca5-34cf31b75404', 2, 'x < 2 vagy x > 3', false),
('a7233153-54dc-cf4b-128c-8a6c0ae81288', '2545534d-b963-a897-8ca5-34cf31b75404', 3, 'x ≤ 2', false),
('efb29570-a8d0-d8ee-dc66-06aa1ab97bca', '2545534d-b963-a897-8ca5-34cf31b75404', 4, 'x ≥ 3', false),
('1ae219f4-02ad-2a7e-e9ab-90922c1335eb', 'ebd48392-ef88-cd19-035f-d4c96bacced3', 1, 'x < 3', false),
('9833547f-d1df-746b-e289-d8e30e107518', 'ebd48392-ef88-cd19-035f-d4c96bacced3', 2, 'x > 3', false),
('9185302f-624a-07f1-8bc0-3f07813549d3', 'ebd48392-ef88-cd19-035f-d4c96bacced3', 3, 'x < −3', true),
('5d076663-803f-4080-5a36-40e09e6a0c67', 'ebd48392-ef88-cd19-035f-d4c96bacced3', 4, 'x > −3', false),
('30e26cc5-7adf-d430-33c4-c58f6055f3db', '0bd2d852-24c7-31eb-52b1-10c75d17b755', 1, 'Egyenlőtlenségből egyenlet lesz', false),
('9ad877c8-8fda-c56d-3997-c22af4ce2f3c', '0bd2d852-24c7-31eb-52b1-10c75d17b755', 2, 'Az egyenlőtlenség ellentmondásossá válik', false),
('b496630e-0971-dfab-f1d4-b0be06ccd1e3', '0bd2d852-24c7-31eb-52b1-10c75d17b755', 3, 'Megfordul', true),
('0fd1b732-47d4-384f-9b6e-4df5e219be2c', '0bd2d852-24c7-31eb-52b1-10c75d17b755', 4, 'Nem változik', false),
('b8211c2d-eb40-c5f2-9da6-c17bbc0a93b8', '451e64a2-c800-99b3-275b-263ac88056a6', 1, 'x < 1, x ≠ −2', false),
('fda469e8-7742-9b37-3901-5b277dcc57f3', '451e64a2-c800-99b3-275b-263ac88056a6', 2, 'x < −2 vagy x > 1', true),
('1da97d30-6e3c-0e69-fd11-1069f6f1a838', '451e64a2-c800-99b3-275b-263ac88056a6', 3, '−2 < x < 1', false),
('db707e65-fc1e-6a78-947e-f4935c96b48b', '451e64a2-c800-99b3-275b-263ac88056a6', 4, 'x > 1', false),
('6f089bb8-7e21-9769-3486-1a090afd2194', 'b55f8237-f5ed-5457-c74a-096f1083a690', 1, 'Hogy a számláló páros-e', false),
('3ad90124-d6d6-5bd0-2da0-df34f9447379', 'b55f8237-f5ed-5457-c74a-096f1083a690', 2, 'Hogy a nevező pozitív-e', false),
('4270b7de-b6d0-8cf2-c261-c06fbffa22c4', 'b55f8237-f5ed-5457-c74a-096f1083a690', 3, 'Hogy a megoldás egész szám-e', false),
('e7937661-2604-8b87-33cb-caa9832c3fe5', 'b55f8237-f5ed-5457-c74a-096f1083a690', 4, 'Hogy a nevező egyik gyöknél sem nulla', true),
('acaa3dd6-c41f-a52a-d119-8409e69ac5f1', '05fdd754-89f9-5e1b-35a5-a0498777e4a1', 1, 'x > 2', false),
('6c358e0e-65c0-8211-a0ef-0836da98ad44', '05fdd754-89f9-5e1b-35a5-a0498777e4a1', 2, 'x ≤ 2', false),
('cad090fb-b4d4-4dee-4fab-141cad2081fd', '05fdd754-89f9-5e1b-35a5-a0498777e4a1', 3, 'Minden valós szám', false),
('a167bd92-9234-cedd-7461-e58282575c3b', '05fdd754-89f9-5e1b-35a5-a0498777e4a1', 4, 'x ≥ 2', true),
('6c66261f-50a7-6775-815c-e7e7661cd183', '9e297771-f296-49db-ef18-93e4b200a38c', 1, 'f(x) < 0', false),
('5937247d-e8b1-fd34-e369-ac7fcce18bb5', '9e297771-f296-49db-ef18-93e4b200a38c', 2, 'f(x) ≠ 0', false),
('cfc77be6-84ce-7d87-9093-3bf9c39e6c69', '9e297771-f296-49db-ef18-93e4b200a38c', 3, 'f(x) > 0', true),
('72b471c2-d945-2c6d-9032-b71154dd358b', '9e297771-f296-49db-ef18-93e4b200a38c', 4, 'f(x) ≥ 0', false),
('343a5ec6-1b89-9a04-074c-559b8b91bdfd', 'a7b54745-25ae-5cdd-3db3-09ac1d77a931', 1, 'x = −2', false),
('ae1c3660-00f9-4cc3-ad57-49d64f13d484', 'a7b54745-25ae-5cdd-3db3-09ac1d77a931', 2, 'x = 3 és x = −2', false),
('0fc3ef78-4c92-41ab-d1e3-9408b384bfca', 'a7b54745-25ae-5cdd-3db3-09ac1d77a931', 3, 'Nincs megoldás', false),
('63b626a1-69ee-275e-0e5f-242b5b508fed', 'a7b54745-25ae-5cdd-3db3-09ac1d77a931', 4, 'x = 3', true),
('5d472b88-1be1-46d8-76de-9a0b3b879023', '6d923fa7-94d8-837b-4194-c8d034b48e26', 1, 'x = 4', false),
('40806066-ba5f-1705-72e8-7a69e123c4af', '6d923fa7-94d8-837b-4194-c8d034b48e26', 2, 'x = 1 vagy x = −4', false),
('a5e15d5c-54c8-0dca-d19e-fdb687cedfdf', '6d923fa7-94d8-837b-4194-c8d034b48e26', 3, 'x = −1', false),
('f3015734-0369-f8b1-ee0b-83bf8720ce97', '6d923fa7-94d8-837b-4194-c8d034b48e26', 4, 'x = 4 vagy x = −1', true),
('4f09c93e-2f8c-d507-cbd0-73daf80a218c', '6fbbd180-7fb0-d547-dfa1-affa2cdeac68', 1, '−a < x < a', true),
('0dc2ff89-cf78-f847-87f5-67f2ba7c01e3', '6fbbd180-7fb0-d547-dfa1-affa2cdeac68', 2, 'x < −a vagy x > a', false),
('16913a1e-6164-2755-a66c-eca1e5130460', '6fbbd180-7fb0-d547-dfa1-affa2cdeac68', 3, 'x < a', false),
('37ed8a1e-a0ce-dce2-3fc7-66393698c376', '6fbbd180-7fb0-d547-dfa1-affa2cdeac68', 4, 'x > −a', false),
('d91dc4ab-bc4e-ad95-9b73-3261e99eafaf', '8c0bb9d6-65a7-a7e2-6c77-f6949ff2974b', 1, 'x < −a vagy x > a', true),
('0065cd49-4024-fa37-2cfd-d167fe9e037f', '8c0bb9d6-65a7-a7e2-6c77-f6949ff2974b', 2, '−a < x < a', false),
('0920a8c2-d965-629e-5551-528db7083a0d', '8c0bb9d6-65a7-a7e2-6c77-f6949ff2974b', 3, 'x > a', false),
('f770316e-7cb2-1274-5bfa-4f565c5bfbe9', '8c0bb9d6-65a7-a7e2-6c77-f6949ff2974b', 4, 'x < −a', false),
('84934688-cb06-974a-17a5-7b2a3982a031', 'b96cfecd-e3fb-f2b8-1ff0-9b6b6ffb68f9', 1, 'x = 3', false),
('7dd78038-6155-e82a-84cd-90607a6a0515', 'b96cfecd-e3fb-f2b8-1ff0-9b6b6ffb68f9', 2, 'x = 16', false),
('c335c452-441c-1f15-3f26-9aa0a6d0110f', 'b96cfecd-e3fb-f2b8-1ff0-9b6b6ffb68f9', 3, 'x = 4', true),
('f90a60f1-095b-25eb-c9f8-b98d9d6fda3b', 'b96cfecd-e3fb-f2b8-1ff0-9b6b6ffb68f9', 4, 'x = 5', false),
('c59af784-e7a7-e3fb-1bd2-13aa0e0178d3', '0dab6d52-adab-c5f7-4f5e-400fe0a81224', 1, 'x = 0 vagy x = 1', true),
('0629f4e6-a028-1e71-1d26-c78ce6699320', '0dab6d52-adab-c5f7-4f5e-400fe0a81224', 2, 'x = 1 vagy x = 3', false),
('27242c92-ee88-693b-6555-bcc477fb3034', '0dab6d52-adab-c5f7-4f5e-400fe0a81224', 3, 'x = 0', false),
('d098c427-acb9-936a-cc60-3a6c72d0e64c', '0dab6d52-adab-c5f7-4f5e-400fe0a81224', 4, 'x = 1', false),
('c2924cca-d719-f496-4711-5a78e0a9dd76', 'a1145790-4f82-ccf4-e365-fb86010c3cc3', 1, 'x = 9', true),
('d21fd2f2-f7a2-1fd2-3d41-051022619e6e', 'a1145790-4f82-ccf4-e365-fb86010c3cc3', 2, 'x = 7', false),
('4d1c75b1-e0d6-7b86-2692-6005ad9e1ca5', 'a1145790-4f82-ccf4-e365-fb86010c3cc3', 3, 'x = 8', false),
('07f78f48-4231-21ac-2465-87beba60aba4', 'a1145790-4f82-ccf4-e365-fb86010c3cc3', 4, 'x = 4', false),
('036ded69-9186-ef3d-44f2-6ccc6c1cf7f6', 'd908ec1b-e405-08dc-86d3-875e7e993bf7', 1, 'x = 4 és x = −2', false),
('382a8596-4fe2-ec6e-b50f-b23536a0893f', 'd908ec1b-e405-08dc-86d3-875e7e993bf7', 2, 'x = 8', false),
('6e671e82-1458-fe01-956e-db653fbabf22', 'd908ec1b-e405-08dc-86d3-875e7e993bf7', 3, 'x = 4', true),
('33f67c62-46b3-87db-13e2-4ee8769dcb00', 'd908ec1b-e405-08dc-86d3-875e7e993bf7', 4, 'x = −2', false),
('dd73144d-6adf-9a28-4748-9dfc9d0a1ba0', 'c8395f32-0448-c56e-64f8-fc42c26b891e', 1, 'x < y', false),
('eeb65d49-4dd3-64f9-37f0-c01a203c3c4d', 'c8395f32-0448-c56e-64f8-fc42c26b891e', 2, 'x = y', false),
('94ff14b2-bc53-8bb8-215a-76a2f277be67', 'c8395f32-0448-c56e-64f8-fc42c26b891e', 3, 'Nem következtethetünk', false),
('1be1d3bb-fd98-2f3e-361c-072ac2bef655', 'c8395f32-0448-c56e-64f8-fc42c26b891e', 4, 'x > y', true),
('d52a9022-60f9-fb8a-194b-2f2c61c928a1', '51802155-100e-c631-3502-92adeebfe686', 1, 'Nincs', false),
('26efbb7a-c535-05d3-d905-7c712cc60c13', '51802155-100e-c631-3502-92adeebfe686', 2, 'Végtelen sok', true),
('4ff51e37-be08-1a6c-d15f-2e3b89357d03', '51802155-100e-c631-3502-92adeebfe686', 3, 'Egy', false),
('c8af30bb-9ff1-c115-391c-3a27e1b8c24a', '51802155-100e-c631-3502-92adeebfe686', 4, 'Kettő', false),
('5ba0c4ea-9009-d0be-f3ef-9cc09bbadbba', 'ba4be7a2-cb19-c40a-5bc5-e2df2a84d230', 1, 'Kettő', false),
('b3c5fa16-08a9-a306-ef2d-0747dd85913c', 'ba4be7a2-cb19-c40a-5bc5-e2df2a84d230', 2, 'Nincs', true),
('456b4c5e-4345-411a-2c2a-5a9979b9eb9c', 'ba4be7a2-cb19-c40a-5bc5-e2df2a84d230', 3, 'Egy', false),
('70487674-85af-6cac-8b70-ba9c2ce1401a', 'ba4be7a2-cb19-c40a-5bc5-e2df2a84d230', 4, 'Végtelen sok', false),
('d7933028-a6d8-60fc-6a81-c5c58dfade82', 'f2c02c1e-d00e-b1a1-f55c-36f8806b6c83', 1, '(2; 3) és (3; 2)', true),
('d1265b33-b8e4-763a-f10b-1b03f4dce415', 'f2c02c1e-d00e-b1a1-f55c-36f8806b6c83', 2, '(2; 3)', false),
('6bb53c18-7193-cb92-4cb1-abddf3332622', 'f2c02c1e-d00e-b1a1-f55c-36f8806b6c83', 3, '(1; 6) és (6; 1)', false),
('ee21b33c-ffb2-71b9-f09a-78569568e577', 'f2c02c1e-d00e-b1a1-f55c-36f8806b6c83', 4, '(−2; −3) és (−3; −2)', false),
('05c1d6a0-173e-5193-9847-8fa49d49336d', 'd6336f83-5579-9b71-41a8-c4702df3a73d', 1, 'x = ±2', false),
('7e7b88b4-a13c-642f-2bef-f87ff5212ccd', 'd6336f83-5579-9b71-41a8-c4702df3a73d', 2, 'x = ±1 vagy x = ±2', true),
('ddc44537-6e96-40d2-d04b-457aa84ee837', 'd6336f83-5579-9b71-41a8-c4702df3a73d', 3, 'x = 1 vagy x = 4', false),
('c2b6ed3d-66d5-0cf7-47e9-b620ef061cfa', 'd6336f83-5579-9b71-41a8-c4702df3a73d', 4, 'x = ±1', false),
('3f6b348d-559f-70cd-b5e1-4b6dd6690b69', '9f5c419c-1b64-52f8-f41d-ba7b55fd61c5', 1, 'Azon számok halmaza, amelyek között a megoldást keressük', true),
('11ab07b1-493f-c75f-facb-462b3c015e8a', '9f5c419c-1b64-52f8-f41d-ba7b55fd61c5', 2, 'Az egyenlet megoldásainak halmaza', false),
('5619e373-7525-5b30-b80c-7742a266059e', '9f5c419c-1b64-52f8-f41d-ba7b55fd61c5', 3, 'Az egyenlet értelmezési tartományának komplementere', false),
('221bd8b8-b17e-441a-a539-40ffb9a36d0f', '9f5c419c-1b64-52f8-f41d-ba7b55fd61c5', 4, 'A bal oldal értékkészlete', false),
('fe4dc61f-25de-c00d-e605-21d154c91350', 'f59efe99-f5de-e378-cad2-fc0e87d6501b', 1, 'Ha legalább az egyik teljesül', false),
('23f4dad6-e2ef-4902-456b-6900c156d6eb', 'f59efe99-f5de-e378-cad2-fc0e87d6501b', 2, 'Ha pontosan az egyik teljesül', false),
('6766f335-992b-6594-21bd-9fae430e9e1b', 'f59efe99-f5de-e378-cad2-fc0e87d6501b', 3, 'Ha az utolsó teljesül', false),
('683b5c36-4cb0-1070-9a3c-d6ba41250c6d', 'f59efe99-f5de-e378-cad2-fc0e87d6501b', 4, 'Ha minden egyenlőtlenségnek egyszerre kell teljesülnie', true),
('28a22e1b-a0a0-d38d-14f3-08f6b556e7b3', 'b71f3360-f74c-d550-04df-bfbf1677204e', 1, 'x < 0 vagy x > 1', true),
('1d5ce463-17d8-ff7c-e0b9-7f28fe9ccbe2', 'b71f3360-f74c-d550-04df-bfbf1677204e', 2, 'x > 1', false),
('3c61c56c-a9cf-3728-681e-a04e4a44e7b5', 'b71f3360-f74c-d550-04df-bfbf1677204e', 3, '0 < x < 1', false),
('635f50f2-44a7-6c6d-8d74-315ed897c2ab', 'b71f3360-f74c-d550-04df-bfbf1677204e', 4, 'x < 1', false),
('73dd7617-aa15-fd84-0a3c-f6315a632adb', '261acd2e-bd9d-e4f2-c0d8-eace132c4c4f', 1, 'x = 3 és x = −1 egyszerre', false),
('60135228-7702-c377-f2c0-171b01ec9099', '261acd2e-bd9d-e4f2-c0d8-eace132c4c4f', 2, 'x = −3 vagy x = 1', false),
('1b279d2e-ec50-f61d-bda7-82b4f0b49c3c', '261acd2e-bd9d-e4f2-c0d8-eace132c4c4f', 3, 'x = 2', false),
('455d03c8-b1e1-dce1-b00b-7b2f677886cb', '261acd2e-bd9d-e4f2-c0d8-eace132c4c4f', 4, 'x = 3 vagy x = −1', true),
('23c1d059-0a5f-e40b-06c4-612b5b5f8fd0', 'd84ffa6e-6086-cf60-b062-de370faf882e', 1, 'Olyan egyenletet, amelynek minden valós szám megoldása', false),
('3ca679d1-0df7-9361-74ed-b902c508f7fc', 'd84ffa6e-6086-cf60-b062-de370faf882e', 2, 'Olyan egyenletet, amelyben az ismeretlenen kívül más betű is szerepel, amelynek értékétől függ a megoldás', true),
('ea002da9-20c8-9d04-3e4a-88dd75d3ecea', 'd84ffa6e-6086-cf60-b062-de370faf882e', 3, 'Olyan egyenletet, amelynek nincs megoldása', false),
('8f561e6c-f6f5-ded5-0939-c9db1247ce8c', 'd84ffa6e-6086-cf60-b062-de370faf882e', 4, 'Olyan egyenletet, amelyben nincs ismeretlen', false),
('4ba96316-865f-ea42-656d-31e8c50263a5', 'bf2bb0c6-c5d5-7d93-1228-4625d077a21d', 1, 'Mindig ekvivalens', false),
('3366d03a-27fa-3a68-0fc8-0f3748234462', 'bf2bb0c6-c5d5-7d93-1228-4625d077a21d', 2, 'Ha mindkét oldal nemnegatív', true),
('5c144a8d-5797-38cd-f7f4-2c1c9082a757', 'bf2bb0c6-c5d5-7d93-1228-4625d077a21d', 3, 'Ha mindkét oldal egész szám', false),
('6b137cea-9e05-e62d-7a89-9aebbe629403', 'bf2bb0c6-c5d5-7d93-1228-4625d077a21d', 4, 'Ha mindkét oldal pozitív és egész', false),
('230a9941-849b-2b8f-3b18-67922329d535', 'c3141bd3-7b86-a948-3c4f-7412390aaaa4', 1, 'x = 0 vagy x = 5', true),
('88a4e4b1-16ca-36e9-497e-8d3cd2286576', 'c3141bd3-7b86-a948-3c4f-7412390aaaa4', 2, 'x = 5', false),
('e8b1da50-2637-6970-c9d5-c187f3ccfb6f', 'c3141bd3-7b86-a948-3c4f-7412390aaaa4', 3, 'x = 0', false),
('54e07c23-6179-ea1a-1f5f-72da78708c87', 'c3141bd3-7b86-a948-3c4f-7412390aaaa4', 4, 'x = ±5', false),
('b64f1083-885a-b53a-0a15-07f8611e3193', '3a285f09-242b-e3f1-c217-329545402df0', 1, 'Az ismeretlent tartalmazó kifejezéssel való osztás, amely 0 is lehet', true),
('ddc7e596-92b2-5da2-c474-0652ecf4a9c4', '3a285f09-242b-e3f1-c217-329545402df0', 2, 'Két oldal összeadása', false),
('fa0f487e-a0be-ab4b-7b78-c7c37504ac6c', '3a285f09-242b-e3f1-c217-329545402df0', 3, 'Hasonló tagok összevonása', false),
('e9b47a71-d560-a246-134b-8a882579a079', '3a285f09-242b-e3f1-c217-329545402df0', 4, 'Tagok átvitele az egyenlet másik oldalára', false),
('08e13bf3-2476-b7b9-9f09-deb3e4401587', '75e71525-9d07-9e7c-fe4b-47040b5e9c0f', 1, 'Kettő', false),
('669c8abe-9c9d-eb25-1ef3-eb0eb74046c1', '75e71525-9d07-9e7c-fe4b-47040b5e9c0f', 2, 'Végtelen sok', false),
('ac0fcd3e-a280-b060-6a38-4e2d8f85ccee', '75e71525-9d07-9e7c-fe4b-47040b5e9c0f', 3, 'Nincs', true),
('74a43f8e-f06b-a68a-35d2-4c4cee4bcab2', '75e71525-9d07-9e7c-fe4b-47040b5e9c0f', 4, 'Egy', false),
('ee376b27-ef95-d959-e0d7-7a51a2544298', '38552a63-e258-25cd-cce1-5103c0bf38da', 1, 'Nincs megoldás', true),
('c21b699c-fe8c-6dec-a2b9-ff3e6e9b22a9', '38552a63-e258-25cd-cce1-5103c0bf38da', 2, 'x = 2', false),
('3dfba7b3-5927-1cdd-b367-0fb27dea39ac', '38552a63-e258-25cd-cce1-5103c0bf38da', 3, 'x = 0', false),
('ccc518ae-c138-949f-8c4f-293728abfde6', '38552a63-e258-25cd-cce1-5103c0bf38da', 4, 'Minden valós szám', false),
('c6cd4cf1-f1ac-90cf-4b07-fb96206fd2e7', 'fa2eb835-d49b-3a8b-50f9-3ad1aef89874', 1, 'x > 3', true),
('c2e480bb-3d85-1ec1-ec6b-12b2cca5bc2e', 'fa2eb835-d49b-3a8b-50f9-3ad1aef89874', 2, 'x < 3', false),
('38feec34-5e39-863a-6536-9b38edaf0b21', 'fa2eb835-d49b-3a8b-50f9-3ad1aef89874', 3, 'x > 8', false),
('78f4783f-4bfb-aae0-878b-6f05730e0287', 'fa2eb835-d49b-3a8b-50f9-3ad1aef89874', 4, 'x > 4', false),
('757503ab-8ba5-bdba-d29d-ed5309367e6e', '0d8dcf2c-f418-52e1-1754-470272c0346e', 1, 'x < −2', true),
('5068f4d1-e351-bf70-1946-5ce11c981e6c', '0d8dcf2c-f418-52e1-1754-470272c0346e', 2, 'x > −2', false),
('318bf163-fe54-5219-194e-800e4bbf6a76', '0d8dcf2c-f418-52e1-1754-470272c0346e', 3, 'x > 2', false),
('5144fe48-edb3-2158-e4fe-99c3b06ce83f', '0d8dcf2c-f418-52e1-1754-470272c0346e', 4, 'x < 2', false),
('d387b822-1d23-9246-89a1-d37b19bcf5ca', '475b8eba-c973-59cb-a596-ec542e685637', 1, 'x > 6', false),
('a45e4eec-687a-f4b6-1f4b-2d74f12b69be', '475b8eba-c973-59cb-a596-ec542e685637', 2, 'x > 3', false),
('d94184df-1da2-05f7-eea5-5b846db22bad', '475b8eba-c973-59cb-a596-ec542e685637', 3, 'x > 9', true),
('7e470d41-188d-42e8-d3c8-fd140edd82bb', '475b8eba-c973-59cb-a596-ec542e685637', 4, '0 < x < 9', false),
('190fbce9-be65-83c9-f854-dcbde92a6b03', '69e4e90e-5c9c-8a70-d1f7-c86f9ba725be', 1, '(4; 3)', true),
('e42ace05-cac9-b2e9-467a-f814fffd0a7b', '69e4e90e-5c9c-8a70-d1f7-c86f9ba725be', 2, '(3; 4)', false),
('f89db82b-7a51-2d8a-590e-e470384ed3f2', '69e4e90e-5c9c-8a70-d1f7-c86f9ba725be', 3, '(8; 6)', false),
('c362b852-c19b-8e5c-b9be-c2c6ee8b55e0', '69e4e90e-5c9c-8a70-d1f7-c86f9ba725be', 4, '(5; 2)', false),
('fdef218d-1bdc-d5a2-061b-98b69e77cc99', 'b5a05729-398b-716b-59bb-903e8979bb26', 1, '(1; 0)', false),
('5529f729-251a-673d-3e96-acbd5fca9789', 'b5a05729-398b-716b-59bb-903e8979bb26', 2, '(3; 2)', true),
('d13d60de-7b0c-4fe3-159b-19d59dcdc66b', 'b5a05729-398b-716b-59bb-903e8979bb26', 3, '(2; 3)', false),
('a17a80a2-5280-c03c-9b9a-20efef59daba', 'b5a05729-398b-716b-59bb-903e8979bb26', 4, '(6; 5)', false),
('f98cd537-ac64-c1a4-30ae-341585b72858', 'da05a6e3-827a-4b80-934d-74dc710ce61d', 1, 'Gyöktényezős alak, ha az egyenletnek vannak valós gyökei', true),
('7a99ff82-636b-4e03-0155-4b4d39922286', 'da05a6e3-827a-4b80-934d-74dc710ce61d', 2, 'Teljes négyzetes alak, ha a diszkrimináns 0', false),
('c2d19665-3b97-4b6b-8dbe-19edd3ad394c', 'da05a6e3-827a-4b80-934d-74dc710ce61d', 3, 'Standard alak, ha a diszkrimináns negatív', false),
('f043fb65-7662-84b5-0394-dcbaf1f7e794', 'da05a6e3-827a-4b80-934d-74dc710ce61d', 4, 'Kifejtett alak, ha a = 1', false),
('5dc66624-b114-b6b1-34f4-3e3d33a62808', 'ca9e760b-c91e-093c-208b-644f712035f9', 1, 'Minden n-edfokú polinomnak n valós gyöke van', false),
('7ddf6fa7-50da-8a67-3aac-bbe318ecd00d', 'ca9e760b-c91e-093c-208b-644f712035f9', 2, 'Minden polinomnak van egész gyöke', false),
('f4159d2f-2733-3611-1295-fef9d7c20bf7', 'ca9e760b-c91e-093c-208b-644f712035f9', 3, 'Minden páratlan fokú polinomnak három gyöke van', false),
('9d3c709f-d55f-7711-65e8-4c75b13397dc', 'ca9e760b-c91e-093c-208b-644f712035f9', 4, 'Minden n-edfokú, komplex együtthatós polinomnak (multiplicitással számolva) n komplex gyöke van', true),
('d081fb1d-05a2-1351-b70b-bc67cae87d2e', '61800d61-5331-9945-56e6-e77dd9ca53e3', 1, 'Ha p/q gyök, akkor p = a₀ és q = aₙ', false),
('feac5914-9c1d-3d45-0e26-d4b2256f6a15', '61800d61-5331-9945-56e6-e77dd9ca53e3', 2, 'Minden gyök egész szám', false),
('e3f17fab-8205-d4dd-9e9b-861bddb46f2c', '61800d61-5331-9945-56e6-e77dd9ca53e3', 3, 'Ha p/q (egyszerűsített alakú) gyök, akkor p | a₀ és q | aₙ', true),
('ef437434-0141-bd14-62f8-4b2746076dbf', '61800d61-5331-9945-56e6-e77dd9ca53e3', 4, 'Ha p/q (egyszerűsített alakú) gyök, akkor p | aₙ és q | a₀', false),
('b2b0b860-f8a8-48b5-5a30-28121cc302d2', '9b921066-7667-2239-72c5-90b98218c519', 1, '±1/2, ±1/3', false),
('dd501713-ca92-567f-f4c9-95fce908eee2', '9b921066-7667-2239-72c5-90b98218c519', 2, '±1, ±2, ±1/2', true),
('7a7df4a3-b520-2c60-9b3e-3b48445043fa', '9b921066-7667-2239-72c5-90b98218c519', 3, '±1, ±3', false),
('98091240-c0fb-18f8-ecbb-027fac2d534f', '9b921066-7667-2239-72c5-90b98218c519', 4, '±1, ±2, ±3, ±6', false),
('fa50c9ba-72ba-7fbb-463a-2bc0e4c3a89a', '029abe85-313f-c98a-5138-c52115f84aa4', 1, 'x = 0, x = 1 vagy x = −1', true),
('74771dde-4540-22b9-6965-dd6f2d4a0139', '029abe85-313f-c98a-5138-c52115f84aa4', 2, 'x = 1 vagy x = −1', false),
('765fdcc8-6476-35cd-48a4-41369b4e7cde', '029abe85-313f-c98a-5138-c52115f84aa4', 3, 'x = 0', false),
('38c45bb8-b108-7d58-2791-bd0b099fe099', '029abe85-313f-c98a-5138-c52115f84aa4', 4, 'x = 1', false),
('5d97dd7f-8704-3bc8-2e2b-90656c075751', '665345df-9ca7-88eb-3708-12d71b1fde5c', 1, 'Egy (kettős) gyök, x = 3', true),
('ba17357c-8b77-b407-6db0-be40e14f1ee6', '665345df-9ca7-88eb-3708-12d71b1fde5c', 2, 'Két különböző gyök', false),
('0984db1a-f62e-9867-3a2e-f8a3f3034842', '665345df-9ca7-88eb-3708-12d71b1fde5c', 3, 'Nincs valós gyök', false),
('351f7ff4-4014-4b72-d0fe-9bc0d4c7e29d', '665345df-9ca7-88eb-3708-12d71b1fde5c', 4, 'Három gyök', false),
('5a8611d2-1a55-2aee-fc58-f472d0bb8c09', '63e5a042-287c-66ef-7b2f-1c170e8cbec0', 1, 'Üres halmaz', true),
('dfd3a983-2732-ab6e-c8f9-73c632efecf0', '63e5a042-287c-66ef-7b2f-1c170e8cbec0', 2, '{−2}', false),
('c630b4ed-c455-dba5-d601-34fa01609869', '63e5a042-287c-66ef-7b2f-1c170e8cbec0', 3, '{−1; −5}', false),
('603de891-e85d-b422-5b6b-d1f6554da99b', '63e5a042-287c-66ef-7b2f-1c170e8cbec0', 4, '{−2 + i; −2 − i}', false),
('891bfebd-a56e-7cad-e9b6-84c92f65e02d', 'f4194fe9-6fe4-b9f2-86c3-0e8959ad3389', 1, 'Az azonosság mindig hamis', false),
('2b206322-9913-79fa-474b-a0c49bd4a4a0', 'f4194fe9-6fe4-b9f2-86c3-0e8959ad3389', 2, 'Az egyenletnek nincs megoldása, az azonosságnak van', false),
('80b77224-a4a4-f7a6-62b3-bd6df8944e9f', 'f4194fe9-6fe4-b9f2-86c3-0e8959ad3389', 3, 'Nincs különbség', false),
('93fa2354-2a10-b296-d159-926de2e72f25', 'f4194fe9-6fe4-b9f2-86c3-0e8959ad3389', 4, 'Az azonosság az értelmezési tartomány minden elemére igaz, az egyenlet csak bizonyos értékekre', true),
('36630a98-8cec-5dab-4493-d28a4b519400', '98c6db91-06c6-f9fc-557b-edae6a0ebb2d', 1, 'A diszkrimináns negatív, ezért nincs valós gyök', false),
('476b6d08-9e9f-fc7c-4952-9073e4100b57', '98c6db91-06c6-f9fc-557b-edae6a0ebb2d', 2, 'Az egyenlet fokszáma páros, ezért nincs racionális gyök', false),
('6d83ee03-d7df-deee-037a-9f0947478ec8', '98c6db91-06c6-f9fc-557b-edae6a0ebb2d', 3, 'Ha p/q (törtalak, egyszerűsítve) gyök, akkor p² = 2q², így p páros, p = 2r, majd q² = 2r², tehát q is páros, ami ellentmond az egyszerűsítettségnek', true),
('c3a357bd-0bc2-bf40-65be-48f1ca90b0b4', '98c6db91-06c6-f9fc-557b-edae6a0ebb2d', 4, 'Ha p/q gyök, akkor p = 2 és q = 1', false),
('b368548c-3339-8df6-1dd6-2a2fee511c0c', '02405bd5-8ae9-1be4-a51c-d815ee022554', 1, 'Mindkét oldalt négyzetre emelve |a + b|² = a² + b²', false),
('7fd9d09d-b151-343a-1229-3e02007f4b9a', '02405bd5-8ae9-1be4-a51c-d815ee022554', 2, 'Az a és b mindig azonos előjelű', false),
('817810c3-b205-336a-3ec0-402b20fc80d0', '02405bd5-8ae9-1be4-a51c-d815ee022554', 3, '−|a| ≤ a ≤ |a| és −|b| ≤ b ≤ |b| összeadásával −(|a| + |b|) ≤ a + b ≤ |a| + |b|', true),
('7c33906e-a656-2b43-8f24-828af9286e7a', '02405bd5-8ae9-1be4-a51c-d815ee022554', 4, '|a + b| = |a| · |b|', false),
('60785dca-b47f-a6ca-8dd0-edde425f39d4', '862b01aa-76fc-490c-c30a-c10cf03e2859', 1, '(a − b)² ≥ 0, kifejtve a² − 2ab + b² ≥ 0', true),
('6e41a8f1-4fcb-8cfb-0f5e-39176af02450', '862b01aa-76fc-490c-c30a-c10cf03e2859', 2, '(a + b)² ≥ 0, kifejtve a² + 2ab + b² ≥ 0, ezért a² + b² ≥ 2ab', false),
('c6a0f01a-7183-f406-df99-f235d2b8dac6', '862b01aa-76fc-490c-c30a-c10cf03e2859', 3, 'a² ≥ 0 és b² ≥ 0 összeadásával', false),
('66ccb537-2263-7413-eb9a-7b8a43949a8a', '862b01aa-76fc-490c-c30a-c10cf03e2859', 4, 'a > b feltételezésével, mindkét oldal a-val osztva', false);
insert into public.oral_topics (slug, name, description, sort_order) values ('fuggvenyek', 'Függvények', 'A függvény fogalma, tulajdonságai, transzformációk, elemi függvények, inverz és összetett függvény.', 5)
on conflict (slug) do update set name = excluded.name, description = excluded.description, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '9207b594-ceb7-1548-260c-042995f2f44c', id, 'fogalom', 'Mi a függvény definíciója?', null, 'A függvény egyértelmű hozzárendelés: egy x-hez nem tartozhat két különböző y érték.', 1 from public.oral_topics where slug = 'fuggvenyek'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '5e32ff53-96e0-e1a3-742f-f757115465de', id, 'fogalom', 'Mit nevezünk egy függvény értékkészletének?', null, 'Az értelmezési tartomány az x-ek halmaza, az értékkészlet a ténylegesen felvett y-ok halmaza.', 2 from public.oral_topics where slug = 'fuggvenyek'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '8cb75391-19cb-d458-3f25-94de42233caf', id, 'fogalom', 'Mit nevezünk a függvény zérushelyének?', null, 'A zérushelyeknél a grafikon metszi vagy érinti az x tengelyt.', 3 from public.oral_topics where slug = 'fuggvenyek'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '956b0324-e649-7cb3-c22c-11dd467b7bb5', id, 'fogalom', 'Mikor nevezünk egy függvényt szigorúan monoton növekvőnek egy intervallumon?', null, 'A ≤ esetén gyengén (nem csökkenő) monoton növekvőről beszélünk.', 4 from public.oral_topics where slug = 'fuggvenyek'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '2914c643-f03f-ac6d-865f-9a497ac405f2', id, 'fogalom', 'Mikor páros egy függvény?', null, 'A páros függvény grafikonja az y tengelyre szimmetrikus, például f(x) = x².', 5 from public.oral_topics where slug = 'fuggvenyek'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '95cb3486-a1a1-5922-e1da-b5522011222c', id, 'fogalom', 'Mikor páratlan egy függvény?', null, 'A páratlan függvény grafikonja az origóra szimmetrikus, például f(x) = x³.', 6 from public.oral_topics where slug = 'fuggvenyek'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'd6ab5197-20dc-173a-0906-c2a0a924db40', id, 'fogalom', 'Mit jelent, hogy egy f függvény periodikus p periódussal?', null, 'A periodikus függvény p hosszúságú szakaszonként ismétlődik.', 7 from public.oral_topics where slug = 'fuggvenyek'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '177b92da-c381-9482-b36c-bd4b1fae70f3', id, 'fogalom', 'Mit nevezünk egy függvény inverzének?', null, 'Az inverz létezéséhez f-nek kölcsönösen egyértelműnek (szigorúan monotonnak) kell lenni.', 8 from public.oral_topics where slug = 'fuggvenyek'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'c582370c-6079-3c6e-176e-6c1c4babe658', id, 'tetel', 'Milyen függvénynek van inverze?', null, 'Ha két különböző x-hez ugyanaz az y tartozna, az inverz nem lenne egyértelmű hozzárendelés.', 9 from public.oral_topics where slug = 'fuggvenyek'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'e42cc135-36bb-044d-1981-0102e41a96ad', id, 'keplet', 'Hogyan áll elő f⁻¹ grafikonja f grafikonjából?', null, 'A (a; b) pont tükörképe az y = x egyenesre (b; a).', 10 from public.oral_topics where slug = 'fuggvenyek'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '38f60280-65ca-c6ce-4b78-8ddc2c23654e', id, 'keplet', 'Mi az f(x) = 2x + 3 inverze?', null, 'y = 2x + 3 ⇒ x = (y − 3)/2, majd x és y felcserélése.', 11 from public.oral_topics where slug = 'fuggvenyek'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '0bf28384-284f-a180-31d0-43c44927f2bf', id, 'keplet', 'Mi az f(x) = x² − 4x + 1 függvény minimumhelye és minimuma?', null, 'f(x) = (x − 2)² − 3, ezért x = 2-nél a minimum −3.', 12 from public.oral_topics where slug = 'fuggvenyek'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'd83a1cd1-75c3-49cf-f83b-bc8f7669aa08', id, 'keplet', 'Mi az f(x) = ax² + bx + c (a ≠ 0) parabola tengelyének egyenlete?', null, 'A csúcs x koordinátája a gyökök számtani közepe, vagyis −b/(2a).', 13 from public.oral_topics where slug = 'fuggvenyek'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '7d1adc7f-b983-45f5-649e-e6e50666b918', id, 'keplet', 'Mi az ax² + bx + c (a ≠ 0) parabola csúcsának y koordinátája?', null, 'Behelyettesítve x = −b/(2a)-t: c − b²/(4a) adódik.', 14 from public.oral_topics where slug = 'fuggvenyek'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '262d572a-85da-34ed-8e93-ee808b984eda', id, 'keplet', 'Mikor nyílik a parabola lefelé az y = ax² + bx + c függvény esetén?', null, 'Az a előjele határozza meg a nyílás irányát.', 15 from public.oral_topics where slug = 'fuggvenyek'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '26a27a16-64f5-2c97-ba79-eb51866272b3', id, 'keplet', 'Mi az f(x) = |x| függvény értékkészlete?', null, 'Az abszolút érték nemnegatív, és a 0-t felveszi x = 0-nál.', 16 from public.oral_topics where slug = 'fuggvenyek'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '3cb2379f-b109-3b33-beba-41f45bae53bf', id, 'keplet', 'Mi az f(x) = 1/x függvény értelmezési tartománya és értékkészlete?', null, 'A 0-nak nincs reciproka, és az 1/x soha nem veszi fel a 0 értéket.', 17 from public.oral_topics where slug = 'fuggvenyek'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '453b994c-283a-49b7-b545-24d50cc9027b', id, 'keplet', 'Mi az f(x) = √x függvény értelmezési tartománya és értékkészlete?', null, 'A √x csak x ≥ 0-ra értelmezett, és értéke nemnegatív.', 18 from public.oral_topics where slug = 'fuggvenyek'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '2543e068-7ee4-5a1a-25a9-880da0fe1e2a', id, 'keplet', 'Hogyan kapjuk az f(x − a) grafikonját az f(x) grafikonjából (a > 0)?', null, 'Az f(x − a) függvényben az x helyett x − a kerül, ezért a grafikon jobbra mozog.', 19 from public.oral_topics where slug = 'fuggvenyek'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '4e6a45a4-b791-dd9d-d0eb-903301210461', id, 'keplet', 'Hogyan kapjuk az f(x) + b grafikonját az f(x) grafikonjából (b > 0)?', null, 'Az f(x) + b minden függvényértéket b-vel növel.', 20 from public.oral_topics where slug = 'fuggvenyek'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '50b19042-3ad2-69eb-dc71-b8a90f86f660', id, 'keplet', 'Hogyan kapjuk a −f(x) grafikonját az f(x) grafikonjából?', null, 'Minden y érték ellentettjére változik, a pont az x tengely túloldalára kerül.', 21 from public.oral_topics where slug = 'fuggvenyek'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '4fd3730b-ae4e-1341-6f3e-a9f7865f93ec', id, 'keplet', 'Hogyan kapjuk az f(−x) grafikonját az f(x) grafikonjából?', null, 'Az (x; y) pont helyett a (−x; y) pont szerepel.', 22 from public.oral_topics where slug = 'fuggvenyek'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '0b9af547-59a2-d709-5c42-ef316d2820a6', id, 'keplet', 'Hogyan kapjuk a 2 · f(x) grafikonját az f(x) grafikonjából?', null, 'Minden függvényérték kétszeresére nő, az x tengelyen a zérushelyek nem változnak.', 23 from public.oral_topics where slug = 'fuggvenyek'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '5c71fc73-8f53-afea-d823-39fb9d7e90e9', id, 'keplet', 'Hogyan kapjuk az |f(x)| grafikonját az f(x) grafikonjából?', null, 'Az abszolút érték a negatív értékeket ellentettjükre cseréli, így az x tengely alatti részek felfelé tükröződnek.', 24 from public.oral_topics where slug = 'fuggvenyek'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '6907461a-98b2-874c-a4d5-6d67e5444d6b', id, 'fogalom', 'Mi az exponenciális függvény általános alakja?', null, 'Az exponenciális függvény változója a kitevőben szerepel.', 25 from public.oral_topics where slug = 'fuggvenyek'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '011834b2-e07a-1706-744d-7b29359a3d23', id, 'keplet', 'Mi az f(x) = aˣ (a > 0, a ≠ 1) függvény értékkészlete?', null, 'aˣ > 0 minden valós x-re.', 26 from public.oral_topics where slug = 'fuggvenyek'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'd8df5387-457f-bddf-0944-92a70a93128d', id, 'keplet', 'Mikor szigorúan monoton csökkenő az aˣ függvény?', null, 'Ha 0 < a < 1, akkor növekvő x esetén aˣ csökken.', 27 from public.oral_topics where slug = 'fuggvenyek'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '42f0d2f0-0680-04d0-2246-e399646f4bda', id, 'keplet', 'Melyik ponton megy át minden f(x) = aˣ (a > 0, a ≠ 1) exponenciális függvény grafikonja?', null, 'a⁰ = 1.', 28 from public.oral_topics where slug = 'fuggvenyek'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'd0367d52-a15a-a1ab-31b1-e9d51804a066', id, 'fogalom', 'Mi a logaritmusfüggvény és az exponenciális függvény kapcsolata?', null, 'Az aˣ és a log_a x ugyanazon alap esetén inverz függvénypárt alkotnak.', 29 from public.oral_topics where slug = 'fuggvenyek'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '4ab1a239-b48e-fdc6-5153-aa21959002c1', id, 'keplet', 'Mi az f(x) = log_a x (a > 1) függvény értelmezési tartománya és értékkészlete?', null, 'A logaritmus argumentuma pozitív, értéke bármi lehet.', 30 from public.oral_topics where slug = 'fuggvenyek'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '79edba8b-c7f2-5d3c-4990-652f8d2c0e9c', id, 'keplet', 'Melyik ponton megy át minden f(x) = log_a x függvény grafikonja?', null, 'log_a 1 = 0 minden érvényes alapra.', 31 from public.oral_topics where slug = 'fuggvenyek'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '275b9ef0-afb4-823f-306e-1771b9ab4e8b', id, 'fogalom', 'Mi a trigonometrikus függvények közül az y = sin x és az y = cos x legkisebb pozitív periódusa?', null, 'A szinusz és a koszinusz is 2π szerint periodikus.', 32 from public.oral_topics where slug = 'fuggvenyek'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'e44c0a12-1438-77dd-8018-bda0faf2e2e0', id, 'keplet', 'Mi az y = tg x függvény legkisebb pozitív periódusa?', null, 'tg(x + π) = tg x.', 33 from public.oral_topics where slug = 'fuggvenyek'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '0eed26e4-4f28-a0c4-1beb-877224a7a85d', id, 'keplet', 'Mi az y = sin x függvény értékkészlete?', null, 'A szinusz korlátos, értékeit a [−1; 1] intervallumban veszi fel.', 34 from public.oral_topics where slug = 'fuggvenyek'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '5b0b62ad-e93a-ff94-672b-aaee250543e9', id, 'keplet', 'Mi az y = tg x függvény értékkészlete?', null, 'A tangens függvény nincs korlátozva alulról és felülről sem.', 35 from public.oral_topics where slug = 'fuggvenyek'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'a3f6b093-eea4-7dad-18ad-e7955764b4fe', id, 'keplet', 'Mi az y = a · sin(bx) (a, b > 0) függvény periódusa és amplitúdója?', null, 'A bx argumentum 2π-t 2π/b alatt fut be, az a a függőleges nyújtás.', 36 from public.oral_topics where slug = 'fuggvenyek'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'c2e23d40-23a3-3d60-0d1b-810a38186220', id, 'keplet', 'Páros vagy páratlan az y = cos x függvény?', null, 'cos(−x) = cos x.', 37 from public.oral_topics where slug = 'fuggvenyek'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '313027ed-93f5-6201-7d78-d660e2e3d2eb', id, 'keplet', 'Páros vagy páratlan az y = sin x függvény?', null, 'sin(−x) = −sin x.', 38 from public.oral_topics where slug = 'fuggvenyek'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '65d351f3-793e-6871-ae93-9f0dd848fe39', id, 'keplet', 'Mi az f(x) = x³ függvény monotonitása?', null, 'Ha x₁ < x₂, akkor x₁³ < x₂³, minden valós számra.', 39 from public.oral_topics where slug = 'fuggvenyek'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '9774d921-3319-fdc8-e4ea-8b2ef7502a07', id, 'fogalom', 'Mi az összetett függvény (f∘g)(x) jelentése?', null, 'Először g-t alkalmazzuk, utána f-et.', 40 from public.oral_topics where slug = 'fuggvenyek'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'eb75b170-a6f3-6e3a-d359-7973f1c53f30', id, 'keplet', 'Ha f(x) = 2x + 1 és g(x) = x², mi az f(g(x))?', null, 'f(g(x)) = 2 · g(x) + 1 = 2x² + 1.', 41 from public.oral_topics where slug = 'fuggvenyek'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '97e7b17a-905f-10e1-067e-8dc68c1e1ed5', id, 'keplet', 'Ha f(x) = 2x + 1 és g(x) = x², mi a g(f(x))?', null, 'g(f(x)) = (f(x))² = (2x + 1)².', 42 from public.oral_topics where slug = 'fuggvenyek'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '59f48597-7957-1a40-3880-8aa4bf143eaf', id, 'fogalom', 'Mi a függvény helyi (lokális) maximuma?', null, 'A lokális maximum csak a környezetre vonatkozik, az abszolút maximum az egész értelmezési tartományra.', 43 from public.oral_topics where slug = 'fuggvenyek'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'c80e6655-d0e3-0628-b6b7-8a91177a8b26', id, 'fogalom', 'Mit jelent az, hogy egy függvény korlátos?', null, 'Korlátos például a sin x, mert −1 ≤ sin x ≤ 1.', 44 from public.oral_topics where slug = 'fuggvenyek'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '81056b03-5d6e-397b-052f-0ca110b43aba', id, 'tetel', 'Mit mond ki a Bolzano-tétel?', null, 'A tétel azt garantálja, hogy előjelváltás esetén van zérushely.', 45 from public.oral_topics where slug = 'fuggvenyek'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '9f63dd01-7e16-5c8e-a282-e4326c78224d', id, 'tetel', 'Mit mond ki a Weierstrass-tétel?', null, 'A zártság és a folytonosság is lényeges: (0; 1)-en az f(x) = x nem veszi fel a maximumát.', 46 from public.oral_topics where slug = 'fuggvenyek'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'cb01a392-82f7-013b-d3e0-2894b4ca968e', id, 'bizonyitas', 'Hogyan bizonyítható, hogy páros függvény deriváltja páratlan?', null, 'A láncszabályból −f′(−x) = f′(x) adódik.', 47 from public.oral_topics where slug = 'fuggvenyek'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '8ccda4b3-6c8c-12fd-b168-1d2dc0717b0f', id, 'bizonyitas', 'Hogyan bizonyítható, hogy a szigorúan monoton függvény kölcsönösen egyértelmű?', null, 'Az injektivitás pont ezt jelenti.', 48 from public.oral_topics where slug = 'fuggvenyek'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '383857bb-8046-4634-36f3-0dab31c5a142', id, 'bizonyitas', 'Hogyan bizonyítható, hogy az f(x) = 2x + 3 szigorúan monoton növekvő?', null, 'A különbség előjele adja a monotonitást.', 49 from public.oral_topics where slug = 'fuggvenyek'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '4c67280e-4739-9c6e-5aae-b3811f411bf8', id, 'tetel', 'Mit mond ki a szélsőérték-vizsgálat a másodfokú függvényre (a > 0)?', null, 'A teljes négyzetes alakból a(x + b/(2a))² + c − b²/(4a) látható.', 50 from public.oral_topics where slug = 'fuggvenyek'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '08947885-0fb0-2239-5ea7-59325555d851', id, 'bizonyitas', 'Hogyan bizonyítható az ax² + bx + c minimumhelye teljes négyzetté alakítással?', null, 'A négyzetes tag minimuma 0.', 51 from public.oral_topics where slug = 'fuggvenyek'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '3d91581f-9ab8-dda7-cc8d-7cd9372f7387', id, 'bizonyitas', 'Hogyan bizonyítható, hogy az aˣ függvény szigorúan monoton növekvő, ha a > 1?', null, 'A hányados 1-nél nagyobb, tehát aˣ² > aˣ¹.', 52 from public.oral_topics where slug = 'fuggvenyek'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
delete from public.oral_question_options where question_id in ('9207b594-ceb7-1548-260c-042995f2f44c','5e32ff53-96e0-e1a3-742f-f757115465de','8cb75391-19cb-d458-3f25-94de42233caf','956b0324-e649-7cb3-c22c-11dd467b7bb5','2914c643-f03f-ac6d-865f-9a497ac405f2','95cb3486-a1a1-5922-e1da-b5522011222c','d6ab5197-20dc-173a-0906-c2a0a924db40','177b92da-c381-9482-b36c-bd4b1fae70f3','c582370c-6079-3c6e-176e-6c1c4babe658','e42cc135-36bb-044d-1981-0102e41a96ad','38f60280-65ca-c6ce-4b78-8ddc2c23654e','0bf28384-284f-a180-31d0-43c44927f2bf','d83a1cd1-75c3-49cf-f83b-bc8f7669aa08','7d1adc7f-b983-45f5-649e-e6e50666b918','262d572a-85da-34ed-8e93-ee808b984eda','26a27a16-64f5-2c97-ba79-eb51866272b3','3cb2379f-b109-3b33-beba-41f45bae53bf','453b994c-283a-49b7-b545-24d50cc9027b','2543e068-7ee4-5a1a-25a9-880da0fe1e2a','4e6a45a4-b791-dd9d-d0eb-903301210461','50b19042-3ad2-69eb-dc71-b8a90f86f660','4fd3730b-ae4e-1341-6f3e-a9f7865f93ec','0b9af547-59a2-d709-5c42-ef316d2820a6','5c71fc73-8f53-afea-d823-39fb9d7e90e9','6907461a-98b2-874c-a4d5-6d67e5444d6b','011834b2-e07a-1706-744d-7b29359a3d23','d8df5387-457f-bddf-0944-92a70a93128d','42f0d2f0-0680-04d0-2246-e399646f4bda','d0367d52-a15a-a1ab-31b1-e9d51804a066','4ab1a239-b48e-fdc6-5153-aa21959002c1','79edba8b-c7f2-5d3c-4990-652f8d2c0e9c','275b9ef0-afb4-823f-306e-1771b9ab4e8b','e44c0a12-1438-77dd-8018-bda0faf2e2e0','0eed26e4-4f28-a0c4-1beb-877224a7a85d','5b0b62ad-e93a-ff94-672b-aaee250543e9','a3f6b093-eea4-7dad-18ad-e7955764b4fe','c2e23d40-23a3-3d60-0d1b-810a38186220','313027ed-93f5-6201-7d78-d660e2e3d2eb','65d351f3-793e-6871-ae93-9f0dd848fe39','9774d921-3319-fdc8-e4ea-8b2ef7502a07','eb75b170-a6f3-6e3a-d359-7973f1c53f30','97e7b17a-905f-10e1-067e-8dc68c1e1ed5','59f48597-7957-1a40-3880-8aa4bf143eaf','c80e6655-d0e3-0628-b6b7-8a91177a8b26','81056b03-5d6e-397b-052f-0ca110b43aba','9f63dd01-7e16-5c8e-a282-e4326c78224d','cb01a392-82f7-013b-d3e0-2894b4ca968e','8ccda4b3-6c8c-12fd-b168-1d2dc0717b0f','383857bb-8046-4634-36f3-0dab31c5a142','4c67280e-4739-9c6e-5aae-b3811f411bf8','08947885-0fb0-2239-5ea7-59325555d851','3d91581f-9ab8-dda7-cc8d-7cd9372f7387');
insert into public.oral_question_options (id, question_id, position, text, is_correct) values
('b3601044-e6ae-9b15-afce-0d49341e2ce7', '9207b594-ceb7-1548-260c-042995f2f44c', 1, 'Egy hozzárendelés, amely minden elemhez legalább egy értéket rendel', false),
('7e77a2a2-a6da-8ba4-d90a-05345991e5a4', '9207b594-ceb7-1548-260c-042995f2f44c', 2, 'Egy hozzárendelés, amely minden értékhez pontosan egy elemet rendel az értelmezési tartományból', false),
('f35b825c-7b9b-ea18-db8b-4c9f3f0d99e1', '9207b594-ceb7-1548-260c-042995f2f44c', 3, 'Egy olyan egyenlet, amelyben két ismeretlen szerepel', false),
('61fbd112-7c8b-f8b7-e00b-a13c3c8d73d3', '9207b594-ceb7-1548-260c-042995f2f44c', 4, 'Egy hozzárendelés, amely az értelmezési tartomány minden elemhez pontosan egy értéket rendel', true),
('514c79cc-bb56-28f3-6a19-d15ea003eab6', '5e32ff53-96e0-e1a3-742f-f757115465de', 1, 'Azon értékek halmazát, amelyeket a függvény ténylegesen felvesz', true),
('87063fd8-e326-c743-86f4-972bdcb9ee6d', '5e32ff53-96e0-e1a3-742f-f757115465de', 2, 'Azon x értékek halmazát, amelyekre a függvény értelmezett', false),
('3f8255f4-99c4-3120-9ff3-b6b1c8524cac', '5e32ff53-96e0-e1a3-742f-f757115465de', 3, 'A függvény legnagyobb értékét', false),
('966fd400-ec3d-a982-7391-cc3edfac5b4b', '5e32ff53-96e0-e1a3-742f-f757115465de', 4, 'A függvény zérushelyeinek halmazát', false),
('e660b036-6939-78bd-dfd8-e1e73287cbef', '8cb75391-19cb-d458-3f25-94de42233caf', 1, 'A függvény legkisebb értékét', false),
('32a4f978-0237-975b-9991-24e5cf6b66c8', '8cb75391-19cb-d458-3f25-94de42233caf', 2, 'Azt a pontot, ahol a függvény a legnagyobb', false),
('d4e81758-dfa5-25b6-91e1-0a78ea0ff5bf', '8cb75391-19cb-d458-3f25-94de42233caf', 3, 'Azt az x értéket az értelmezési tartományban, ahol f(x) = 0', true),
('37a5cd02-ccbd-dc12-ba72-4273b20618cf', '8cb75391-19cb-d458-3f25-94de42233caf', 4, 'Azt az y értéket, ahol x = 0', false),
('fcd4c500-ffaa-941d-8a35-cb0d2a79d71f', '956b0324-e649-7cb3-c22c-11dd467b7bb5', 1, 'Ha x₁ < x₂ esetén f(x₁) = f(x₂)', false),
('720b3e4c-35a4-d091-06c7-8542762fe39b', '956b0324-e649-7cb3-c22c-11dd467b7bb5', 2, 'Ha x₁ < x₂ esetén f(x₁) < f(x₂)', true),
('d7151d72-74c2-83c7-6e51-761d7f877db0', '956b0324-e649-7cb3-c22c-11dd467b7bb5', 3, 'Ha x₁ < x₂ esetén f(x₁) ≤ f(x₂)', false),
('d152c2fb-4901-742c-b921-7024b0ef528b', '956b0324-e649-7cb3-c22c-11dd467b7bb5', 4, 'Ha x₁ < x₂ esetén f(x₁) > f(x₂)', false),
('79598dcc-4250-de64-b169-ced4f6a2b735', '2914c643-f03f-ac6d-865f-9a497ac405f2', 1, 'Ha f(−x) = f(x) minden x-re az értelmezési tartományban', true),
('7a9d6208-eecb-2e8c-4134-600529bbe99f', '2914c643-f03f-ac6d-865f-9a497ac405f2', 2, 'Ha f(−x) = −f(x) minden x-re az értelmezési tartományban', false),
('1b219f82-16d1-f228-2a68-66f5a8f15fb8', '2914c643-f03f-ac6d-865f-9a497ac405f2', 3, 'Ha f(x + 2) = f(x) minden x-re', false),
('a3219e11-c9d2-3bb4-a284-e8f6b3df27fd', '2914c643-f03f-ac6d-865f-9a497ac405f2', 4, 'Ha f(0) = 0', false),
('87a0c876-3532-a1fe-3169-6716026bb79e', '95cb3486-a1a1-5922-e1da-b5522011222c', 1, 'Ha f(x) csak páratlan x-re értelmezett', false),
('27a1fae3-2e08-8788-c8f1-e0a34caebc2a', '95cb3486-a1a1-5922-e1da-b5522011222c', 2, 'Ha f(1) = 1', false),
('7c68d4fb-5724-010a-7083-72f3c4ca9281', '95cb3486-a1a1-5922-e1da-b5522011222c', 3, 'Ha f(−x) = −f(x) minden x-re az értelmezési tartományban', true),
('cab6a455-ddd0-db98-ecb3-da23ce26fe42', '95cb3486-a1a1-5922-e1da-b5522011222c', 4, 'Ha f(−x) = f(x) minden x-re az értelmezési tartományban', false),
('81a02bec-0a3a-983a-c4d0-0e8ce2047033', 'd6ab5197-20dc-173a-0906-c2a0a924db40', 1, 'f(x + p) = f(x) minden x-re az értelmezési tartományban', true),
('4473a7fe-424c-02d7-2948-43adc83f86fa', 'd6ab5197-20dc-173a-0906-c2a0a924db40', 2, 'f(x + p) = −f(x) minden x-re', false),
('c3de7b73-a7d1-a53e-a9a5-bb7b9d006ce0', 'd6ab5197-20dc-173a-0906-c2a0a924db40', 3, 'f(x · p) = f(x) minden x-re', false),
('fbd78ac9-bb23-f4ae-9f48-0331874bc36e', 'd6ab5197-20dc-173a-0906-c2a0a924db40', 4, 'f(p) = 0', false),
('e395e1e5-3bb3-baac-fe79-2d3206d4bfc9', '177b92da-c381-9482-b36c-bd4b1fae70f3', 1, 'Azt a függvényt, amelyet f(f(x)) ad', false),
('03d829a5-3a60-a909-555f-5e5f162019db', '177b92da-c381-9482-b36c-bd4b1fae70f3', 2, 'Azt a függvényt, amely az y értékhez azt az x-et rendeli, amelyre f(x) = y', true),
('12a0c1cb-7782-b17d-8ea4-88fe9182519f', '177b92da-c381-9482-b36c-bd4b1fae70f3', 3, 'Az 1/f(x) függvényt', false),
('ba68dc40-2976-2705-8407-1016c5dbe91e', '177b92da-c381-9482-b36c-bd4b1fae70f3', 4, 'A −f(x) függvényt', false),
('bb1da309-5e57-5a54-c1b3-cf74eb60ac07', 'c582370c-6079-3c6e-176e-6c1c4babe658', 1, 'Csak páros függvénynek', false),
('8df86a02-4873-459f-5669-79fb6fc569ef', 'c582370c-6079-3c6e-176e-6c1c4babe658', 2, 'Csak páratlan függvénynek', false),
('3e25a69f-ae24-b308-a105-95f441d50066', 'c582370c-6079-3c6e-176e-6c1c4babe658', 3, 'Kölcsönösen egyértelmű (injektív) függvénynek', true),
('8d788199-219d-8b5c-8643-c28648760ca7', 'c582370c-6079-3c6e-176e-6c1c4babe658', 4, 'Minden függvénynek', false),
('4965ccd2-fdef-1a2b-cfec-378292149ebd', 'e42cc135-36bb-044d-1981-0102e41a96ad', 1, 'Az origóra való tükrözéssel', false),
('a283741f-8aee-7a48-a054-8955b376a350', 'e42cc135-36bb-044d-1981-0102e41a96ad', 2, 'Az y = x egyenesre való tükrözéssel', true),
('369cf59b-5d83-9e7b-fdeb-413c4b63175c', 'e42cc135-36bb-044d-1981-0102e41a96ad', 3, 'Az y tengelyre való tükrözéssel', false),
('121ddd0c-2783-624f-7bbb-ec77512fcb9a', 'e42cc135-36bb-044d-1981-0102e41a96ad', 4, 'Az x tengelyre való tükrözéssel', false),
('040b7cb7-0f95-2265-dfff-8756ac7054a8', '38f60280-65ca-c6ce-4b78-8ddc2c23654e', 1, 'f⁻¹(x) = (x − 2)/3', false),
('55d166d1-323c-c9e6-886b-8ea1a9820190', '38f60280-65ca-c6ce-4b78-8ddc2c23654e', 2, 'f⁻¹(x) = (x − 3)/2', true),
('1119d392-d653-2a1c-fcd3-fa243ca0ba95', '38f60280-65ca-c6ce-4b78-8ddc2c23654e', 3, 'f⁻¹(x) = (x + 3)/2', false),
('2104e5e5-899a-bdca-193b-7a81aa3592fa', '38f60280-65ca-c6ce-4b78-8ddc2c23654e', 4, 'f⁻¹(x) = 2x − 3', false),
('63ec8d0b-78f6-015a-28f7-8d816473fb11', '0bf28384-284f-a180-31d0-43c44927f2bf', 1, 'Minimumhely x = 2, minimum 1', false),
('541fa9a2-ec3c-6a3f-b799-547f6426a1c0', '0bf28384-284f-a180-31d0-43c44927f2bf', 2, 'Minimumhely x = 4, minimum 1', false),
('3c2a0aa7-8512-618f-e338-0118647ccfec', '0bf28384-284f-a180-31d0-43c44927f2bf', 3, 'Minimumhely x = 2, minimum −3', true),
('08d3e26a-ea68-cba6-ed80-19025cbfd8d9', '0bf28384-284f-a180-31d0-43c44927f2bf', 4, 'Minimumhely x = −2, minimum −3', false),
('f2739880-6889-4494-3ca9-235dcc5b7935', 'd83a1cd1-75c3-49cf-f83b-bc8f7669aa08', 1, 'x = −b/(2a)', true),
('b2b1abc0-d2dc-a461-eabd-7720fc8bd169', 'd83a1cd1-75c3-49cf-f83b-bc8f7669aa08', 2, 'x = b/(2a)', false),
('3497f6c0-6711-66fd-e589-b4a9df4d40bf', 'd83a1cd1-75c3-49cf-f83b-bc8f7669aa08', 3, 'x = −b/a', false),
('d1996e0e-5788-0452-cb7e-038a4a78e6c2', 'd83a1cd1-75c3-49cf-f83b-bc8f7669aa08', 4, 'x = −c/(2a)', false),
('a7a91ff2-ee96-3d85-d95c-5432dc32031b', '7d1adc7f-b983-45f5-649e-e6e50666b918', 1, 'c − b²/(4a)', true),
('942ae484-58a5-2291-89b8-69ac9ba2b117', '7d1adc7f-b983-45f5-649e-e6e50666b918', 2, 'c + b²/(4a)', false),
('9a52f184-a699-0633-20ad-408f4c2a41cc', '7d1adc7f-b983-45f5-649e-e6e50666b918', 3, '−b²/(4a)', false),
('62f5a3d0-7ca6-c96f-d338-4d8007c060c4', '7d1adc7f-b983-45f5-649e-e6e50666b918', 4, 'c − b²/(2a)', false),
('e2069607-99b5-a2e7-30cc-5ccb268942df', '262d572a-85da-34ed-8e93-ee808b984eda', 1, 'b < 0', false),
('5084fc2e-cc5e-c850-cc26-70df28416b17', '262d572a-85da-34ed-8e93-ee808b984eda', 2, 'c < 0', false),
('6a85bf05-2f9d-bde3-e6a5-36b1725b25c4', '262d572a-85da-34ed-8e93-ee808b984eda', 3, 'a < 0', true),
('35a295ae-82cb-e55c-776b-d72c396e5f4f', '262d572a-85da-34ed-8e93-ee808b984eda', 4, 'a > 0', false),
('1bf92c9f-93cf-ef46-7a00-703428f50159', '26a27a16-64f5-2c97-ba79-eb51866272b3', 1, 'y ≥ 0', true),
('24f60182-e977-2793-85ba-273660bf1854', '26a27a16-64f5-2c97-ba79-eb51866272b3', 2, 'y > 0', false),
('05695e5d-4605-3c50-1591-870d49ce3b52', '26a27a16-64f5-2c97-ba79-eb51866272b3', 3, 'Minden valós szám', false),
('76d21fbd-1f23-ee6d-8807-d9e35cc637e0', '26a27a16-64f5-2c97-ba79-eb51866272b3', 4, 'y ≤ 0', false),
('0ed0f41c-022d-e001-b83c-834d5fed2b32', '3cb2379f-b109-3b33-beba-41f45bae53bf', 1, 'Értelmezési tartomány minden valós szám, értékkészlet y ≠ 0', false),
('a2d47fc1-7bb1-b543-9602-40375f133bea', '3cb2379f-b109-3b33-beba-41f45bae53bf', 2, 'Mindkettő a pozitív valós számok halmaza', false),
('38a93d31-3853-58cd-41d9-d9f8b6831f6c', '3cb2379f-b109-3b33-beba-41f45bae53bf', 3, 'Értelmezési tartomány x ≠ 0, értékkészlet minden valós szám', false),
('b6961bac-576f-975e-0ab8-3566cb332991', '3cb2379f-b109-3b33-beba-41f45bae53bf', 4, 'Mindkettő a nullától különböző valós számok halmaza', true),
('5485a2c9-2903-dd30-fe6c-4edab2c3d78c', '453b994c-283a-49b7-b545-24d50cc9027b', 1, 'Értelmezési tartomány minden valós szám, értékkészlet y ≥ 0', false),
('20f0bd51-3c83-6eaa-c8c5-aca3eaea89c0', '453b994c-283a-49b7-b545-24d50cc9027b', 2, 'Értelmezési tartomány x ≥ 0, értékkészlet minden valós szám', false),
('579d08bb-40dc-030a-985f-b6f447b948de', '453b994c-283a-49b7-b545-24d50cc9027b', 3, 'Mindkettő a nemnegatív valós számok halmaza', true),
('42503ed4-2e0b-dfdb-86be-224da8307303', '453b994c-283a-49b7-b545-24d50cc9027b', 4, 'Mindkettő a pozitív valós számok halmaza', false),
('c0cd7c3f-ff31-a841-e264-b91998cafe5d', '2543e068-7ee4-5a1a-25a9-880da0fe1e2a', 1, 'a-val lefelé tolással', false),
('a7829c24-66dc-dc83-d85b-ed87041e89f8', '2543e068-7ee4-5a1a-25a9-880da0fe1e2a', 2, 'a-val jobbra tolással', true),
('67e65209-ca0e-780a-8491-f79214a937fa', '2543e068-7ee4-5a1a-25a9-880da0fe1e2a', 3, 'a-val balra tolással', false),
('e2319b85-e5da-b659-bbaa-969f010886ee', '2543e068-7ee4-5a1a-25a9-880da0fe1e2a', 4, 'a-val felfelé tolással', false),
('12a0ae1d-39ab-3140-12bf-74c99fcbe510', '4e6a45a4-b791-dd9d-d0eb-903301210461', 1, 'b-vel felfelé tolással', true),
('b7c91234-cf51-aa28-a0e7-28f11fecad79', '4e6a45a4-b791-dd9d-d0eb-903301210461', 2, 'b-vel lefelé tolással', false),
('60efaafe-cf9b-8c32-b9e5-e4e2d6feadf7', '4e6a45a4-b791-dd9d-d0eb-903301210461', 3, 'b-vel jobbra tolással', false),
('fe361e32-68ac-457e-b32f-fbf28b2cb241', '4e6a45a4-b791-dd9d-d0eb-903301210461', 4, 'b-vel balra tolással', false),
('6c6a6fea-9f5c-a2c2-d0eb-ea64e37beec6', '50b19042-3ad2-69eb-dc71-b8a90f86f660', 1, 'Az y = x egyenesre való tükrözéssel', false),
('dd48ff26-9010-4605-1357-c3613105f567', '50b19042-3ad2-69eb-dc71-b8a90f86f660', 2, 'Az x tengelyre való tükrözéssel', true),
('75278726-29dc-eb07-728f-eac30863c534', '50b19042-3ad2-69eb-dc71-b8a90f86f660', 3, 'Az y tengelyre való tükrözéssel', false),
('35d3e193-c904-e8f6-577d-465e6f8d4970', '50b19042-3ad2-69eb-dc71-b8a90f86f660', 4, 'Az origóra való tükrözéssel', false),
('63c62c10-e700-3a43-bbce-9f4c4f401ef5', '4fd3730b-ae4e-1341-6f3e-a9f7865f93ec', 1, 'Az y tengelyre való tükrözéssel', true),
('66897a69-2163-5e56-9a4c-6113b4ec922b', '4fd3730b-ae4e-1341-6f3e-a9f7865f93ec', 2, 'Az x tengelyre való tükrözéssel', false),
('60e263d2-7628-d0b2-be13-4a59be4b2ec3', '4fd3730b-ae4e-1341-6f3e-a9f7865f93ec', 3, 'Az origóra való tükrözéssel', false),
('5ea7e534-3a26-5c4c-1561-3c9495ce61d8', '4fd3730b-ae4e-1341-6f3e-a9f7865f93ec', 4, 'Az y = x egyenesre való tükrözéssel', false),
('ffae71fc-c779-65dd-b3a4-33ef51c8e195', '0b9af547-59a2-d709-5c42-ef316d2820a6', 1, 'Függőleges irányú felezéssel', false),
('c8985ba5-6f50-1f68-5670-ca49b1bfdf02', '0b9af547-59a2-d709-5c42-ef316d2820a6', 2, 'Vízszintes irányú felezéssel', false),
('e1b0cdd7-cd24-f330-cff5-dc01e7a0196a', '0b9af547-59a2-d709-5c42-ef316d2820a6', 3, 'Függőleges irányú kétszeres nyújtással', true),
('ec337eba-9588-734a-e087-81da521a0a6e', '0b9af547-59a2-d709-5c42-ef316d2820a6', 4, 'Vízszintes irányú kétszeres nyújtással', false),
('fcf8f1da-6549-9e5b-1fd1-8807bf8ce518', '5c71fc73-8f53-afea-d823-39fb9d7e90e9', 1, 'Az y tengelytől balra lévő részeket az y tengelyre tükrözzük', false),
('816cd381-4a40-df2b-54e5-ab4b34ac40f0', '5c71fc73-8f53-afea-d823-39fb9d7e90e9', 2, 'Az egész grafikont tükrözzük az x tengelyre', false),
('409c52d0-0102-a63b-fdbe-baec5ed4fcc4', '5c71fc73-8f53-afea-d823-39fb9d7e90e9', 3, 'Az x tengely alatti részeket az x tengelyre tükrözzük', true),
('b67c91f3-7954-f54a-b0d2-68c15dc19e6e', '5c71fc73-8f53-afea-d823-39fb9d7e90e9', 4, 'Az x tengely feletti részeket az x tengelyre tükrözzük', false),
('d06db3d5-8802-30ba-1dc0-2cb40476242f', '6907461a-98b2-874c-a4d5-6d67e5444d6b', 1, 'f(x) = a · x, ahol a ≠ 0', false),
('cac823b7-809d-6731-83cd-9a2e0b9e59c1', '6907461a-98b2-874c-a4d5-6d67e5444d6b', 2, 'f(x) = log_a x', false),
('dbc68a43-66ae-0946-4673-7f5f9f8cceec', '6907461a-98b2-874c-a4d5-6d67e5444d6b', 3, 'f(x) = aˣ, ahol a > 0 és a ≠ 1', true),
('916bc7ac-78dc-4e5b-4c1e-2be72cc1a25d', '6907461a-98b2-874c-a4d5-6d67e5444d6b', 4, 'f(x) = xᵃ, ahol a > 0', false),
('b6c25c38-b2a9-8e81-5d3b-d44f21e5f795', '011834b2-e07a-1706-744d-7b29359a3d23', 1, 'Az 1-nél nagyobb valós számok', false),
('8de5610d-a6c2-09b8-0708-c9055ad6c543', '011834b2-e07a-1706-744d-7b29359a3d23', 2, 'Pozitív valós számok', true),
('7a9e824a-ea16-3bfa-fb16-f7927e902c73', '011834b2-e07a-1706-744d-7b29359a3d23', 3, 'Nemnegatív valós számok', false),
('e5a48b2c-95d5-a362-c29d-526f47f93add', '011834b2-e07a-1706-744d-7b29359a3d23', 4, 'Minden valós szám', false),
('ee71e776-823e-acea-2692-cc43a2b0de65', 'd8df5387-457f-bddf-0944-92a70a93128d', 1, 'Ha a = 1', false),
('451fa960-e5f7-08ba-6c6d-4b1ad55df89f', 'd8df5387-457f-bddf-0944-92a70a93128d', 2, 'Ha 0 < a < 1', true),
('8e161d1b-085a-a59d-3270-372e03fbb186', 'd8df5387-457f-bddf-0944-92a70a93128d', 3, 'Ha a > 1', false),
('3d564d5f-ca04-edff-e2e6-15e7350dd73d', 'd8df5387-457f-bddf-0944-92a70a93128d', 4, 'Ha a < 0', false),
('bec7bdc8-3322-ce69-5aa4-7c34b24d1129', '42f0d2f0-0680-04d0-2246-e399646f4bda', 1, '(1; 0)', false),
('ab78b1e1-8181-eb21-63d9-362faf4714b2', '42f0d2f0-0680-04d0-2246-e399646f4bda', 2, '(0; 0)', false),
('835a8c50-9d55-694e-869d-ca930deff88c', '42f0d2f0-0680-04d0-2246-e399646f4bda', 3, '(1; 1)', false),
('06b46027-6217-d584-a655-c4c76109cf8d', '42f0d2f0-0680-04d0-2246-e399646f4bda', 4, '(0; 1)', true),
('a9d62c36-241b-9ee1-e8ae-21da77b297c2', 'd0367d52-a15a-a1ab-31b1-e9d51804a066', 1, 'Egymás inverzei', true),
('1b8665cc-d7b6-082f-e46e-db3297f40b72', 'd0367d52-a15a-a1ab-31b1-e9d51804a066', 2, 'Egymás reciprokai', false),
('08c5b013-ecf4-60a3-481b-13f095c681f1', 'd0367d52-a15a-a1ab-31b1-e9d51804a066', 3, 'Egymás ellentettjei', false),
('3dac86dc-06ef-0742-566a-bd1b28dd7577', 'd0367d52-a15a-a1ab-31b1-e9d51804a066', 4, 'Egymás deriváltjai', false),
('a0a0b8e4-8d32-797a-b409-928ee60f094e', '4ab1a239-b48e-fdc6-5153-aa21959002c1', 1, 'Értelmezési tartomány minden valós szám, értékkészlet y > 0', false),
('53f5b74a-36ce-e406-6f82-3ed33d0ad0f4', '4ab1a239-b48e-fdc6-5153-aa21959002c1', 2, 'Mindkettő a pozitív valós számok halmaza', false),
('a96cef0d-30a9-a314-041a-2372829e2305', '4ab1a239-b48e-fdc6-5153-aa21959002c1', 3, 'Értelmezési tartomány x > 0, értékkészlet minden valós szám', true),
('b6f33a1d-8247-51dc-9696-118bf46d8f80', '4ab1a239-b48e-fdc6-5153-aa21959002c1', 4, 'Értelmezési tartomány x ≥ 0, értékkészlet minden valós szám', false),
('26928d52-3d62-251b-bcb5-ac6de6bac058', '79edba8b-c7f2-5d3c-4990-652f8d2c0e9c', 1, '(a; 0)', false),
('22eb1cb5-be2d-dd6f-7139-a4f07aa3dbfe', '79edba8b-c7f2-5d3c-4990-652f8d2c0e9c', 2, '(1; 0)', true),
('7712f102-d43c-0ce8-6e4a-8b79d9377f47', '79edba8b-c7f2-5d3c-4990-652f8d2c0e9c', 3, '(0; 1)', false),
('55d89995-918a-502d-92f5-c6c771ef9bbc', '79edba8b-c7f2-5d3c-4990-652f8d2c0e9c', 4, '(0; 0)', false),
('e9780a55-0701-72b3-0e8d-52a6d639419c', '275b9ef0-afb4-823f-306e-1771b9ab4e8b', 1, 'π/2', false),
('e97d3231-a679-c4c4-1ff0-24f3a9d01d16', '275b9ef0-afb4-823f-306e-1771b9ab4e8b', 2, '4π', false),
('d5d34460-0591-28fa-0ae5-79f8d32f6d5b', '275b9ef0-afb4-823f-306e-1771b9ab4e8b', 3, '2π', true),
('415d70d5-71af-9b2f-84ae-30429190f493', '275b9ef0-afb4-823f-306e-1771b9ab4e8b', 4, 'π', false),
('4fb569b0-090c-0fd3-c46b-4294e87b9e30', 'e44c0a12-1438-77dd-8018-bda0faf2e2e0', 1, '2π', false),
('41fb1eea-cf9e-d9c6-98ed-10fc95e4fcf7', 'e44c0a12-1438-77dd-8018-bda0faf2e2e0', 2, 'π/2', false),
('bd930de4-e0a4-6997-cea8-23e29d35ebc2', 'e44c0a12-1438-77dd-8018-bda0faf2e2e0', 3, '4π', false),
('281097ee-5d40-bdd6-c2b7-e640a973a198', 'e44c0a12-1438-77dd-8018-bda0faf2e2e0', 4, 'π', true),
('27bc9c3f-4aa3-6e78-619d-43297b09ec8c', '0eed26e4-4f28-a0c4-1beb-877224a7a85d', 1, 'Minden valós szám', false),
('ea0db5db-ac2d-b616-2f89-27b842429412', '0eed26e4-4f28-a0c4-1beb-877224a7a85d', 2, '−2 ≤ y ≤ 2', false),
('0106946e-5f86-af92-abc6-f3d66fe817df', '0eed26e4-4f28-a0c4-1beb-877224a7a85d', 3, '−1 ≤ y ≤ 1', true),
('f50c315f-b185-44f8-4dfc-6af71ac254fb', '0eed26e4-4f28-a0c4-1beb-877224a7a85d', 4, 'y ≥ 0', false),
('591b472e-0ab0-4e67-d609-4920ebae1b8b', '5b0b62ad-e93a-ff94-672b-aaee250543e9', 1, '−1 ≤ y ≤ 1', false),
('793b684e-e0c2-3b27-d09d-aa66354018f8', '5b0b62ad-e93a-ff94-672b-aaee250543e9', 2, 'y > 0', false),
('a18f08a3-1ce6-f25a-ca62-2f5ad88aa897', '5b0b62ad-e93a-ff94-672b-aaee250543e9', 3, 'y ≠ 0', false),
('633ed041-f179-baa1-14fd-a66a674a9b88', '5b0b62ad-e93a-ff94-672b-aaee250543e9', 4, 'Minden valós szám', true),
('e49ef174-ec78-2d5f-4e93-5e0852fb71c1', 'a3f6b093-eea4-7dad-18ad-e7955764b4fe', 1, 'Periódus 2π · b, amplitúdó a', false),
('c28599ce-b1e2-c8bc-6262-e34e1acd9829', 'a3f6b093-eea4-7dad-18ad-e7955764b4fe', 2, 'Periódus 2π/a, amplitúdó b', false),
('99b4fe7d-ad7b-5da6-0121-3e5d39ac5005', 'a3f6b093-eea4-7dad-18ad-e7955764b4fe', 3, 'Periódus b, amplitúdó a', false),
('0b7c57aa-3bf3-d01a-9af2-3b3e5886e8fe', 'a3f6b093-eea4-7dad-18ad-e7955764b4fe', 4, 'Periódus 2π/b, amplitúdó a', true),
('c563ffe2-0e1b-afbb-b6b2-529aef63e8f5', 'c2e23d40-23a3-3d60-0d1b-810a38186220', 1, 'Páros és páratlan is', false),
('72ec382f-6af0-bfe8-5646-601f8d31b870', 'c2e23d40-23a3-3d60-0d1b-810a38186220', 2, 'Páros', true),
('8e092a8f-8c47-5b77-a05c-3395c776778c', 'c2e23d40-23a3-3d60-0d1b-810a38186220', 3, 'Páratlan', false),
('51cc6714-79a1-fe97-36f7-265e5041779c', 'c2e23d40-23a3-3d60-0d1b-810a38186220', 4, 'Sem páros, sem páratlan', false),
('4c73033e-16ab-a73f-0179-95f5ecc6cf33', '313027ed-93f5-6201-7d78-d660e2e3d2eb', 1, 'Páros és páratlan is', false),
('00896d5d-58c0-0970-1202-ecd010ae8f8d', '313027ed-93f5-6201-7d78-d660e2e3d2eb', 2, 'Páratlan', true),
('62a33963-14dd-644f-cd9f-caec4b97bab6', '313027ed-93f5-6201-7d78-d660e2e3d2eb', 3, 'Páros', false),
('fdfc6581-9a47-c7df-823b-af7752499012', '313027ed-93f5-6201-7d78-d660e2e3d2eb', 4, 'Sem páros, sem páratlan', false),
('9e10e01f-a347-92f3-827e-32859523f7fa', '65d351f3-793e-6871-ae93-9f0dd848fe39', 1, 'Szigorúan monoton csökkenő', false),
('153720ce-2758-4ab0-e5e2-aad0f25d25a0', '65d351f3-793e-6871-ae93-9f0dd848fe39', 2, 'Páros, ezért nem monoton', false),
('8d31e398-edbd-b56e-9388-13a334f77bac', '65d351f3-793e-6871-ae93-9f0dd848fe39', 3, 'Csak x > 0-ra monoton növekvő', false),
('69d5c190-aaa2-4181-bfbd-924747c0617e', '65d351f3-793e-6871-ae93-9f0dd848fe39', 4, 'Szigorúan monoton növekvő', true),
('42d26845-c807-98fe-0daa-58901a4e136e', '9774d921-3319-fdc8-e4ea-8b2ef7502a07', 1, 'f(g(x))', true),
('5b6079ab-9554-8014-ec8a-2eb64658929a', '9774d921-3319-fdc8-e4ea-8b2ef7502a07', 2, 'g(f(x))', false),
('d34e4fec-03d0-c979-5362-8d2b469d5fd7', '9774d921-3319-fdc8-e4ea-8b2ef7502a07', 3, 'f(x) · g(x)', false),
('83dc54ff-04b4-28a7-1bcd-2d06b080a5d1', '9774d921-3319-fdc8-e4ea-8b2ef7502a07', 4, 'f(x) + g(x)', false),
('97a224da-3331-9cd5-6b21-2bcfda283ba2', 'eb75b170-a6f3-6e3a-d359-7973f1c53f30', 1, 'x² + 2x + 1', false),
('9620477b-27ae-5802-4bed-3025e8d84590', 'eb75b170-a6f3-6e3a-d359-7973f1c53f30', 2, '2x² + 1', true),
('67235c2b-0d71-4b1d-eb56-c36afa3a93d2', 'eb75b170-a6f3-6e3a-d359-7973f1c53f30', 3, '(2x + 1)²', false),
('78cace7a-a0c4-b8f6-5a43-5729c9700fe3', 'eb75b170-a6f3-6e3a-d359-7973f1c53f30', 4, '2x² + 2x', false),
('4e4673d5-a780-731e-b01b-eca7e65c3bcd', '97e7b17a-905f-10e1-067e-8dc68c1e1ed5', 1, '(2x + 1)²', true),
('5396a15c-8b87-6a1e-6589-91b20bae9057', '97e7b17a-905f-10e1-067e-8dc68c1e1ed5', 2, '2x² + 1', false),
('c90b209f-20e8-c2b9-62a0-58229f3ffd28', '97e7b17a-905f-10e1-067e-8dc68c1e1ed5', 3, '4x² + 1', false),
('c6f4e69b-b493-258a-c2a8-ecf31c0c6abe', '97e7b17a-905f-10e1-067e-8dc68c1e1ed5', 4, '2x² + 2x + 1', false),
('e104b0fb-f071-00a8-bc52-06225a43a018', '59f48597-7957-1a40-3880-8aa4bf143eaf', 1, 'Olyan pont, ahol a függvény értéke 0', false),
('9f4aba04-1c32-b663-e26d-242d7c74adf7', '59f48597-7957-1a40-3880-8aa4bf143eaf', 2, 'Olyan pont, ahol a függvény értéke pozitív', false),
('d60baf7d-9c56-1820-cd03-2887323f2dc7', '59f48597-7957-1a40-3880-8aa4bf143eaf', 3, 'Olyan pont, amelynek egy környezetében a függvény értéke nem nagyobb a pontbeli értéknél', true),
('e8a194be-5bba-2ef0-8ca1-030f85a6a363', '59f48597-7957-1a40-3880-8aa4bf143eaf', 4, 'Olyan pont, ahol a függvény értéke a legnagyobb az egész értelmezési tartományon', false),
('2c7706b5-ed7f-2e56-402d-bb6231a339ad', 'c80e6655-d0e3-0628-b6b7-8a91177a8b26', 1, 'Zérushelyeinek száma véges', false),
('297bdf05-9281-c5d2-8fc3-f30e34c8789e', 'c80e6655-d0e3-0628-b6b7-8a91177a8b26', 2, 'Minden értéke egész szám', false),
('a289c16b-bfe7-bb60-a6af-72bd19bee1d9', 'c80e6655-d0e3-0628-b6b7-8a91177a8b26', 3, 'Értékkészlete alulról és felülről is korlátos', true),
('edc3e20a-2d3f-71bb-ee5e-e175a15a02b1', 'c80e6655-d0e3-0628-b6b7-8a91177a8b26', 4, 'Értelmezési tartománya korlátos', false),
('ba2ef0ca-d815-a2fe-5058-ee1bcceb83e5', '81056b03-5d6e-397b-052f-0ca110b43aba', 1, 'Ha f folytonos [a; b]-n, akkor f minden x-re pozitív', false),
('8265c2b8-d637-3b6d-1e08-1dad31da5295', '81056b03-5d6e-397b-052f-0ca110b43aba', 2, 'Ha f(a) · f(b) < 0, akkor f nem folytonos', false),
('9a8ffa63-9c0e-f61f-ba26-2217ba4324db', '81056b03-5d6e-397b-052f-0ca110b43aba', 3, 'Ha f folytonos [a; b]-n, és f(a) · f(b) < 0, akkor van olyan c ∈ (a; b), amelyre f(c) = 0', true),
('9d87774d-3702-bc65-00f8-73a20eb71994', '81056b03-5d6e-397b-052f-0ca110b43aba', 4, 'Ha f folytonos [a; b]-n, akkor f(a) = f(b)', false),
('77d19110-4290-e477-f0ee-c2fb3d3ab0f4', '9f63dd01-7e16-5c8e-a282-e4326c78224d', 1, 'Folytonos függvény mindig monoton', false),
('b62f4195-6858-ee12-02a3-a85b88d44bbd', '9f63dd01-7e16-5c8e-a282-e4326c78224d', 2, 'Minden függvény felveszi a legnagyobb értékét', false),
('6bffb157-be67-e9e0-7567-d8d1f057f911', '9f63dd01-7e16-5c8e-a282-e4326c78224d', 3, 'Folytonos függvény deriválható', false),
('321b76c9-9fa9-cf1b-8d4b-51215066f465', '9f63dd01-7e16-5c8e-a282-e4326c78224d', 4, 'Zárt intervallumon folytonos függvény felveszi a legnagyobb és legkisebb értékét', true),
('abc8a21d-52b2-7f5d-b7b8-544cea472a02', 'cb01a392-82f7-013b-d3e0-2894b4ca968e', 1, 'f(−x) = f(x) mindkét oldalát integrálva f páratlan lesz', false),
('27e02cbf-9b28-3ecc-d87f-d1586b426554', 'cb01a392-82f7-013b-d3e0-2894b4ca968e', 2, 'f(−x) = f(x) értékeit x = 0-ban kiértékelve', false),
('c9a295f5-67f4-63df-2e75-6083d0c7fdb8', 'cb01a392-82f7-013b-d3e0-2894b4ca968e', 3, 'f(−x) = f(x) mindkét oldalát deriválva a láncszabállyal −f′(−x) = f′(x), vagyis f′(−x) = −f′(x)', true),
('a0948954-588d-0374-f7fd-46fb7537e7dd', 'cb01a392-82f7-013b-d3e0-2894b4ca968e', 4, 'f(−x) = f(x) mindkét oldalát deriválva f′(−x) = f′(x)', false),
('dd9f6c77-745f-4a00-dd0a-ac96c0b0ac44', '8ccda4b3-6c8c-12fd-b168-1d2dc0717b0f', 1, 'A szigorú monotonitás a függvény folytonosságát jelenti', false),
('ac0a4651-67de-b964-6eb5-507b26fd4e45', '8ccda4b3-6c8c-12fd-b168-1d2dc0717b0f', 2, 'A szigorúan monoton függvény mindig páros', false),
('c7aa2813-cd6f-74a0-b713-717fa1df9371', '8ccda4b3-6c8c-12fd-b168-1d2dc0717b0f', 3, 'Ha x₁ ≠ x₂, például x₁ < x₂, akkor f(x₁) < f(x₂) (vagy >), tehát különböző x-hez különböző f-érték tartozik', true),
('0020cd28-476e-c567-c325-87846cc3853c', '8ccda4b3-6c8c-12fd-b168-1d2dc0717b0f', 4, 'Ha x₁ ≠ x₂, akkor f(x₁) = f(x₂), mert monoton', false),
('ba69a9cf-1756-66d6-bc30-e0c5ce1c36e3', '383857bb-8046-4634-36f3-0dab31c5a142', 1, 'x₁ < x₂ esetén f(x₂) − f(x₁) = 2(x₂ − x₁) > 0', true),
('8cfe119e-4db1-f1ac-e418-868ea13c82fa', '383857bb-8046-4634-36f3-0dab31c5a142', 2, 'x₁ < x₂ esetén f(x₂) − f(x₁) = 3(x₂ − x₁) < 0', false),
('51b4ef90-3551-1a17-b7fb-e589d2985eaa', '383857bb-8046-4634-36f3-0dab31c5a142', 3, 'f(0) = 3 > 0', false),
('f3a6dabc-7db6-77ee-004c-e398c45de27f', '383857bb-8046-4634-36f3-0dab31c5a142', 4, 'f deriváltja 2x + 3', false),
('ee3d164f-19bc-f88d-d927-59dc3a98a2fb', '4c67280e-4739-9c6e-5aae-b3811f411bf8', 1, 'A függvénynek az x = −b/(2a) helyen van minimuma, ami c − b²/(4a)', true),
('a527b829-b1f8-2b21-7b1c-d4c8ecfe9415', '4c67280e-4739-9c6e-5aae-b3811f411bf8', 2, 'A függvénynek az x = b/(2a) helyen van minimuma', false),
('a6d89a70-be96-c0a6-f64b-20c7e504d857', '4c67280e-4739-9c6e-5aae-b3811f411bf8', 3, 'A függvénynek az x = −b/(2a) helyen van maximuma', false),
('975dc9c7-3922-8434-958b-e48dcd020d99', '4c67280e-4739-9c6e-5aae-b3811f411bf8', 4, 'A függvénynek nincs szélsőértéke', false),
('80127965-e543-9fe1-55e6-c9549d06a3a4', '08947885-0fb0-2239-5ea7-59325555d851', 1, 'ax² + bx + c = a(x + b/(2a))² + c − b²/(4a), az első tag nemnegatív, és 0 az x = −b/(2a) helyen', true),
('d1856034-68cf-e48f-838e-9cf6ca1ae448', '08947885-0fb0-2239-5ea7-59325555d851', 2, 'ax² + bx + c = a(x + b/a)² + c − b²/a', false),
('a91238ae-4d53-76fb-b137-6b20b81eb39f', '08947885-0fb0-2239-5ea7-59325555d851', 3, 'ax² + bx + c = (ax + b)² + c', false),
('8cc20a22-e13d-2294-acd0-5a862120f7ff', '08947885-0fb0-2239-5ea7-59325555d851', 4, 'ax² + bx + c = a(x − b/(2a))² + c + b²/(4a)', false),
('05d7abcd-3bfe-ae0d-ab5d-84f5e217c4d7', '3d91581f-9ab8-dda7-cc8d-7cd9372f7387', 1, 'x₁ < x₂ esetén aˣ² − aˣ¹ = a', false),
('c036240f-3d4c-1e4e-f3f5-aa368a8ba02d', '3d91581f-9ab8-dda7-cc8d-7cd9372f7387', 2, 'aˣ deriváltja 0', false),
('98b19ec0-e7f6-94cf-315f-cf9ec5cd832b', '3d91581f-9ab8-dda7-cc8d-7cd9372f7387', 3, 'x₁ < x₂ esetén aˣ² / aˣ¹ = a^(x₂ − x₁) > 1, mert a > 1 és a kitevő pozitív', true),
('e7eab9d2-a9e4-6c86-0334-6394227e40ed', '3d91581f-9ab8-dda7-cc8d-7cd9372f7387', 4, 'x₁ < x₂ esetén aˣ² · aˣ¹ > 1', false);
insert into public.oral_topics (slug, name, description, sort_order) values ('sorozatok', 'Sorozatok, kamatos kamat', 'Számtani és mértani sorozat, határérték, sor, teljes indukció, kamatos kamat.', 6)
on conflict (slug) do update set name = excluded.name, description = excluded.description, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'c0bec87b-67e5-5e12-6900-5fee5f1d78c0', id, 'fogalom', 'Mi a számtani sorozat definíciója?', null, 'A számtani sorozatban aₙ₊₁ − aₙ = d minden n-re, d a differencia.', 1 from public.oral_topics where slug = 'sorozatok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '294d4a34-2d80-6fdd-2065-af109287618c', id, 'fogalom', 'Mi a mértani sorozat definíciója?', null, 'A mértani sorozatban aₙ₊₁ / aₙ = q minden n-re, q a hányados.', 2 from public.oral_topics where slug = 'sorozatok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'a77d57eb-8699-600d-9c3e-e571c67b7458', id, 'keplet', 'Mi a számtani sorozat n-edik tagjának képlete?', null, 'Az első taghoz (n − 1)-szer adunk d-t.', 3 from public.oral_topics where slug = 'sorozatok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '22d00dc2-2380-d4b4-afbf-21ac22456370', id, 'keplet', 'Mi a számtani sorozat első n tagjának összege?', null, 'Az első és utolsó tag összegét szorozzuk a tagok számának felével.', 4 from public.oral_topics where slug = 'sorozatok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '54f196b1-453a-a5d2-dca7-8f5d3908a83e', id, 'keplet', 'Mi a számtani sorozat első n tagjának összege a₁ és d segítségével?', null, 'Az aₙ = a₁ + (n − 1)d helyettesítésével az (a₁ + aₙ) · n / 2 képletből adódik.', 5 from public.oral_topics where slug = 'sorozatok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '6426016b-3a82-2d51-cd29-0295c3594102', id, 'keplet', 'Egy számtani sorozat első tagja 3, differenciája 4. Mi a 10. tagja?', null, 'a₁₀ = 3 + 9 · 4 = 39.', 6 from public.oral_topics where slug = 'sorozatok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'e011a26f-e69f-5e66-7468-672b4458fcb8', id, 'keplet', 'Egy számtani sorozat első tagja 3, differenciája 4. Mennyi az első 10 tagjának összege?', null, 'a₁₀ = 39, S₁₀ = (3 + 39) · 10 / 2 = 210.', 7 from public.oral_topics where slug = 'sorozatok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'c9b32475-8d21-9bd4-448e-632ea1e9b0c5', id, 'keplet', 'Melyik igaz a számtani sorozat szomszédos tagjaira (n ≥ 2)?', null, 'Minden tag a két szomszédja számtani közepe, innen a sorozat neve.', 8 from public.oral_topics where slug = 'sorozatok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '7dfef9c8-d6f7-fea2-327f-2e5b107ec7f9', id, 'keplet', 'Mi a mértani sorozat n-edik tagjának képlete?', null, 'Az első tagot (n − 1)-szer szorozzuk q-val.', 9 from public.oral_topics where slug = 'sorozatok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'c3533967-d0fb-c7fc-ee98-135d96d0fab1', id, 'keplet', 'Mi a mértani sorozat első n tagjának összege, ha q ≠ 1?', null, 'Az összeg a₁ · (1 + q + … + qⁿ⁻¹) = a₁ · (qⁿ − 1) / (q − 1).', 10 from public.oral_topics where slug = 'sorozatok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '7a4e9bc9-c64b-5a84-0256-a79cf92ca027', id, 'keplet', 'Mi a mértani sorozat első n tagjának összege, ha q = 1?', null, 'Minden tag a₁, ezért az összeg n · a₁.', 11 from public.oral_topics where slug = 'sorozatok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '3dfb9faa-97d1-5519-8f80-81cccbc00eba', id, 'keplet', 'Egy mértani sorozat első tagja 2, hányadosa 3. Mi az 5. tagja?', null, 'a₅ = 2 · 3⁴ = 162.', 12 from public.oral_topics where slug = 'sorozatok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '21fde645-dd9f-5ff2-4ba5-3bc57ddacd59', id, 'keplet', 'Egy mértani sorozat első tagja 2, hányadosa 3. Mennyi az első 5 tagjának összege?', null, 'S₅ = 2 · (3⁵ − 1) / (3 − 1) = 242.', 13 from public.oral_topics where slug = 'sorozatok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '6cd15117-cbad-8d22-a023-e86d2347f319', id, 'keplet', 'Melyik igaz a mértani sorozat szomszédos tagjaira (pozitív tagok)?', null, 'Minden tag a két szomszédja mértani közepe, innen a sorozat neve.', 14 from public.oral_topics where slug = 'sorozatok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '5fa2084a-4112-8eb2-6cdc-82f81f97544f', id, 'fogalom', 'Mikor konvergens egy sorozat?', null, 'A konvergens sorozat tagjai egy valós szám (a határérték) körül sűrűsödnek.', 15 from public.oral_topics where slug = 'sorozatok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '7bad4bbf-9c2e-d691-cdf3-62c3880960fd', id, 'fogalom', 'Mit jelent az, hogy aₙ → ∞?', null, 'A sorozat minden korlátot meghalad, véglegesen.', 16 from public.oral_topics where slug = 'sorozatok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'b9a37074-7734-d99d-cc88-2a5745c12d59', id, 'tetel', 'Mi igaz a monoton és korlátos sorozatokra?', null, 'A monoton, korlátos sorozatok konvergens volta fontos létezési tétel.', 17 from public.oral_topics where slug = 'sorozatok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'c3539b7a-34b2-68ab-f54e-074487535f0e', id, 'tetel', 'Mi igaz a konvergens sorozatokra a korlátosságot illetően?', null, 'A megfordítása nem igaz: az (−1)ⁿ korlátos, de nem konvergens.', 18 from public.oral_topics where slug = 'sorozatok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '07a6361b-64a2-6da8-df5a-ede668154305', id, 'keplet', 'Mi a határértéke az aₙ = (2n + 1) / (n + 3) sorozatnak?', null, 'A számlálót és nevezőt n-nel osztva (2 + 1/n) / (1 + 3/n) → 2.', 19 from public.oral_topics where slug = 'sorozatok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'f935c6ab-a9d8-c973-9b93-5ddb29a0a3ef', id, 'keplet', 'Mi a határértéke a qⁿ sorozatnak, ha |q| < 1?', null, 'Ha |q| < 1, a hatvány tetszőlegesen kicsivé válik.', 20 from public.oral_topics where slug = 'sorozatok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '2b0c23b6-6e3f-55f2-6f81-df84e677075d', id, 'keplet', 'Mi a határértéke a qⁿ sorozatnak, ha q > 1?', null, 'Ha q > 1, a hatványok minden korlátot meghaladnak.', 21 from public.oral_topics where slug = 'sorozatok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'b3e191e3-d84e-97a5-dae1-493d6f758c6a', id, 'keplet', 'Mi igaz a qⁿ sorozatra, ha q ≤ −1?', null, 'q = −1 esetén a tagok −1 és 1 között váltakoznak, q < −1 esetén az abszolút értékük nő.', 22 from public.oral_topics where slug = 'sorozatok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'cfe0167b-1180-0d86-58dc-3ea1b2609a40', id, 'keplet', 'Mi az (1 + 1/n)ⁿ sorozat határértéke?', null, 'Az e = 2,71828… az Euler-féle szám.', 23 from public.oral_topics where slug = 'sorozatok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '90ececad-5d42-1824-887e-a5e9be931a4c', id, 'fogalom', 'Mi a mértani sor összege, ha |q| < 1?', null, 'A részletösszegek a₁ · (1 − qⁿ) / (1 − q), és qⁿ → 0.', 24 from public.oral_topics where slug = 'sorozatok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '9096cd89-bfd3-8695-ccff-a7e75837975c', id, 'keplet', 'Mennyi az 1 + 1/2 + 1/4 + 1/8 + … végtelen sor összege?', null, 'a₁ = 1, q = 1/2: S = 1 / (1 − 1/2) = 2.', 25 from public.oral_topics where slug = 'sorozatok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '059d4c94-3d88-95d9-6671-3b4ccb00ab32', id, 'keplet', 'Mennyi a 0,3333… periodikus tizedes tört alakja közönséges törtként?', null, '0,3 + 0,03 + … mértani sor, a₁ = 0,3, q = 0,1, összege 0,3 / 0,9 = 1/3.', 26 from public.oral_topics where slug = 'sorozatok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '68fc5e54-4f3c-374d-40cf-dda27b576956', id, 'keplet', 'Mikor konvergens a mértani sor?', null, '|q| = 1 esetén a sor tagjai nem tartanak 0-hoz, így nem konvergens.', 27 from public.oral_topics where slug = 'sorozatok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '8f2dfd4e-3906-17bb-317a-35441eb40433', id, 'keplet', 'Egy tőkét évi 5%-os kamatos kamatra helyezünk el. Mennyi lesz 1000 Ft 3 év múlva?', null, 'Kamatos kamattal évente 1,05-szeres szorzó, 3 évre 1,05³.', 28 from public.oral_topics where slug = 'sorozatok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'a81a770e-c98b-a600-314e-90aabac52712', id, 'keplet', 'Mi a kamatos kamat képlete (K₀ induló tőke, p% éves kamat, n év)?', null, 'A kamatos kamatnál a kamat is kamatozik, a tőke minden évben (1 + p/100)-szorosára nő.', 29 from public.oral_topics where slug = 'sorozatok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '9742d59e-3356-b062-4782-ad74e754a951', id, 'keplet', 'Mi a törlesztőrészlet-számítás (annuitás) alapja?', null, 'A havi törlesztések jelenértékeinek összege mértani sor.', 30 from public.oral_topics where slug = 'sorozatok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '2151b8ff-194c-ea55-3f43-56057f4a8d44', id, 'keplet', 'Mi az a₁ = 1, aₙ₊₁ = aₙ + 2 rekurzív sorozat n-edik tagja?', null, 'Számtani sorozat a₁ = 1 és d = 2 értékkel: aₙ = 1 + (n − 1) · 2 = 2n − 1.', 31 from public.oral_topics where slug = 'sorozatok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '87bf61b9-3799-0cb1-0b0f-a112bcf6b1c6', id, 'keplet', 'Mi az a₁ = 1, aₙ₊₁ = 2 · aₙ rekurzív sorozat n-edik tagja?', null, 'Mértani sorozat a₁ = 1 és q = 2 értékkel: aₙ = 2ⁿ⁻¹.', 32 from public.oral_topics where slug = 'sorozatok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'e658d231-2859-e01c-18f5-16248f4df1bd', id, 'keplet', 'Mennyi 1 + 2 + 3 + … + n?', null, 'Számtani sorozat összege, a₁ = 1, aₙ = n.', 33 from public.oral_topics where slug = 'sorozatok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '35fd44e1-7f7c-c6ee-1400-8207338267d2', id, 'keplet', 'Mennyi 1² + 2² + 3² + … + n²?', null, 'Például n = 3-ra 1 + 4 + 9 = 14 = 3 · 4 · 7 / 6.', 34 from public.oral_topics where slug = 'sorozatok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '72055fd2-243c-6a3a-4e17-a15c30afaf5c', id, 'keplet', 'Mennyi 1³ + 2³ + 3³ + … + n³?', null, 'Az első n köbszám összege az első n természetes szám összegének négyzete.', 35 from public.oral_topics where slug = 'sorozatok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '06bda412-9d2e-9dd6-6729-e004c570a2df', id, 'keplet', 'Mennyi 1 + 3 + 5 + … + (2n − 1)?', null, 'Az első n páratlan szám összege n².', 36 from public.oral_topics where slug = 'sorozatok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '8354147e-3857-ad19-416c-f4f8fe552e78', id, 'keplet', 'Mennyi a 2 + 4 + 6 + … + 2n összeg?', null, '2 · (1 + 2 + … + n) = 2 · n(n + 1) / 2.', 37 from public.oral_topics where slug = 'sorozatok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'be7175f6-9d83-1d08-686e-3e779d8f8b8e', id, 'tetel', 'Mit mond ki a teljes indukció elve?', null, 'Az indukció két lépése: alapeset és indukciós lépés.', 38 from public.oral_topics where slug = 'sorozatok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'fbc17536-1a41-f5c1-1139-4b7002259db4', id, 'bizonyitas', 'Hogyan bizonyítjuk teljes indukcióval, hogy 1 + 2 + … + n = n(n + 1)/2?', null, 'Az indukciós lépésben a k + 1 tagot adjuk hozzá, és (k + 1) kiemelésével kapjuk a kívánt alakot.', 39 from public.oral_topics where slug = 'sorozatok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '70300c59-6f1d-3925-b8fe-183e14a04537', id, 'bizonyitas', 'Hogyan bizonyítjuk a számtani sorozat első n tagjának összegképletét, Sₙ = (a₁ + aₙ) · n / 2?', null, 'Gauss ötlete: az 1. és az n. tag összege megegyezik a 2. és az (n − 1). tag összegével stb.', 40 from public.oral_topics where slug = 'sorozatok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '8a819d56-501d-4f4a-b114-f7100dd44e2d', id, 'bizonyitas', 'Hogyan bizonyítjuk a mértani sorozat összegképletét (q ≠ 1)?', null, 'A q-val szorzott összeget kivonva az eredeti összegből majdnem minden tag kiesik: csak az első és az utolsó marad.', 41 from public.oral_topics where slug = 'sorozatok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '717cde50-03c9-d41f-f69a-7296203a21e2', id, 'bizonyitas', 'Hogyan bizonyítjuk, hogy a számtani sorozat n-edik tagja aₙ = a₁ + (n − 1) · d?', null, 'A definíció szerint minden lépésben d-vel nő a tag, az első taghoz n − 1 lépés után jutunk el aₙ-hez.', 42 from public.oral_topics where slug = 'sorozatok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'c50f78b1-2ebb-4a01-fb79-f21ccc5515a5', id, 'bizonyitas', 'Hogyan látjuk be, hogy |q| < 1 esetén a mértani sor összege a₁ / (1 − q)?', null, 'Ha qⁿ tart 0-hoz, a részletösszegek határértéke a₁ / (1 − q).', 43 from public.oral_topics where slug = 'sorozatok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '032bf9db-a0f2-822a-be76-a8ac10f512fe', id, 'bizonyitas', 'Hogyan bizonyítjuk, hogy az 1 + 3 + 5 + … + (2n − 1) összeg n²?', null, 'A páratlan számok számtani sorozatot alkotnak, differenciájuk 2.', 44 from public.oral_topics where slug = 'sorozatok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '1a54130e-d386-6547-7a46-476f01e31257', id, 'keplet', 'Mennyi az 1/(1·2) + 1/(2·3) + … + 1/(n(n + 1)) összeg?', null, 'Teleszkopikus összeg: 1/(k(k + 1)) = 1/k − 1/(k + 1).', 45 from public.oral_topics where slug = 'sorozatok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'f1e21a64-926c-1749-3f4f-bae49760c4ff', id, 'keplet', 'Mennyi az aₙ = (3n² + 1) / (n² − n + 2) sorozat határértéke?', null, 'A számlálót és a nevezőt n²-tel osztva (3 + 1/n²) / (1 − 1/n + 2/n²) → 3.', 46 from public.oral_topics where slug = 'sorozatok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '92eec4db-aa22-e99b-846b-dfd7484b83fb', id, 'keplet', 'Mi a határértéke a √(n² + n) − n sorozatnak?', null, 'Bővítés a konjugálttal: n / (√(n² + n) + n) = 1 / (√(1 + 1/n) + 1) → 1/2.', 47 from public.oral_topics where slug = 'sorozatok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'ace839b1-4d03-bcd5-6ee2-e372167652fa', id, 'fogalom', 'Mi a Fibonacci-sorozat rekurzív szabálya?', null, 'Az első tagok: 1, 1, 2, 3, 5, 8, 13, …', 48 from public.oral_topics where slug = 'sorozatok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'afbd5ba8-44e6-da8f-af95-e445961c81c1', id, 'fogalom', 'Mikor nevezünk egy sorozatot korlátosnak?', null, 'A korlátosság felülről és alulról is azt jelenti, hogy a tagok egy intervallumba esnek.', 49 from public.oral_topics where slug = 'sorozatok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'c4b7064d-d9e6-db70-9708-faad971e7359', id, 'keplet', 'Mennyi a sorozat határértéke: n-edik gyök 2, ha n → ∞?', null, 'A 2^(1/n) kitevője 0-hoz tart, ezért az érték 1-hez tart.', 50 from public.oral_topics where slug = 'sorozatok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '4e3b9f79-d29d-4bfa-1890-a45adbae12b3', id, 'bizonyitas', 'Hogyan bizonyítható, hogy az (1 + 1/n)ⁿ sorozat monoton növekvő?', null, 'Az n + 1 szám számtani és mértani közepét összehasonlítva kapjuk a növekedést.', 51 from public.oral_topics where slug = 'sorozatok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'c42afda8-9188-74f1-a08b-87fcc1318afc', id, 'bizonyitas', 'Hogyan bizonyítható teljes indukcióval, hogy 2ⁿ > n minden n ≥ 1 egészre?', null, 'Az indukciós lépésben 2k ≥ k + 1 minden k ≥ 1-re.', 52 from public.oral_topics where slug = 'sorozatok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'daa80141-7bfd-6908-8e1d-afe5a1188914', id, 'bizonyitas', 'Hogyan bizonyítható, hogy 1² + 2² + … + n² = n(n + 1)(2n + 1)/6?', null, 'Az indukciós lépésben a (k + 1)-edik négyzetet adjuk hozzá, és (k + 1)-et kiemelünk.', 53 from public.oral_topics where slug = 'sorozatok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '012a9732-e0e5-d57b-e58c-65c4a1ee03ff', id, 'tetel', 'Mit mond ki a Cauchy-féle konvergenciakritérium?', null, 'A tagok egymáshoz közeliek lesznek, határérték ismerete nélkül.', 54 from public.oral_topics where slug = 'sorozatok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
delete from public.oral_question_options where question_id in ('c0bec87b-67e5-5e12-6900-5fee5f1d78c0','294d4a34-2d80-6fdd-2065-af109287618c','a77d57eb-8699-600d-9c3e-e571c67b7458','22d00dc2-2380-d4b4-afbf-21ac22456370','54f196b1-453a-a5d2-dca7-8f5d3908a83e','6426016b-3a82-2d51-cd29-0295c3594102','e011a26f-e69f-5e66-7468-672b4458fcb8','c9b32475-8d21-9bd4-448e-632ea1e9b0c5','7dfef9c8-d6f7-fea2-327f-2e5b107ec7f9','c3533967-d0fb-c7fc-ee98-135d96d0fab1','7a4e9bc9-c64b-5a84-0256-a79cf92ca027','3dfb9faa-97d1-5519-8f80-81cccbc00eba','21fde645-dd9f-5ff2-4ba5-3bc57ddacd59','6cd15117-cbad-8d22-a023-e86d2347f319','5fa2084a-4112-8eb2-6cdc-82f81f97544f','7bad4bbf-9c2e-d691-cdf3-62c3880960fd','b9a37074-7734-d99d-cc88-2a5745c12d59','c3539b7a-34b2-68ab-f54e-074487535f0e','07a6361b-64a2-6da8-df5a-ede668154305','f935c6ab-a9d8-c973-9b93-5ddb29a0a3ef','2b0c23b6-6e3f-55f2-6f81-df84e677075d','b3e191e3-d84e-97a5-dae1-493d6f758c6a','cfe0167b-1180-0d86-58dc-3ea1b2609a40','90ececad-5d42-1824-887e-a5e9be931a4c','9096cd89-bfd3-8695-ccff-a7e75837975c','059d4c94-3d88-95d9-6671-3b4ccb00ab32','68fc5e54-4f3c-374d-40cf-dda27b576956','8f2dfd4e-3906-17bb-317a-35441eb40433','a81a770e-c98b-a600-314e-90aabac52712','9742d59e-3356-b062-4782-ad74e754a951','2151b8ff-194c-ea55-3f43-56057f4a8d44','87bf61b9-3799-0cb1-0b0f-a112bcf6b1c6','e658d231-2859-e01c-18f5-16248f4df1bd','35fd44e1-7f7c-c6ee-1400-8207338267d2','72055fd2-243c-6a3a-4e17-a15c30afaf5c','06bda412-9d2e-9dd6-6729-e004c570a2df','8354147e-3857-ad19-416c-f4f8fe552e78','be7175f6-9d83-1d08-686e-3e779d8f8b8e','fbc17536-1a41-f5c1-1139-4b7002259db4','70300c59-6f1d-3925-b8fe-183e14a04537','8a819d56-501d-4f4a-b114-f7100dd44e2d','717cde50-03c9-d41f-f69a-7296203a21e2','c50f78b1-2ebb-4a01-fb79-f21ccc5515a5','032bf9db-a0f2-822a-be76-a8ac10f512fe','1a54130e-d386-6547-7a46-476f01e31257','f1e21a64-926c-1749-3f4f-bae49760c4ff','92eec4db-aa22-e99b-846b-dfd7484b83fb','ace839b1-4d03-bcd5-6ee2-e372167652fa','afbd5ba8-44e6-da8f-af95-e445961c81c1','c4b7064d-d9e6-db70-9708-faad971e7359','4e3b9f79-d29d-4bfa-1890-a45adbae12b3','c42afda8-9188-74f1-a08b-87fcc1318afc','daa80141-7bfd-6908-8e1d-afe5a1188914','012a9732-e0e5-d57b-e58c-65c4a1ee03ff');
insert into public.oral_question_options (id, question_id, position, text, is_correct) values
('3f0f6787-33dc-509f-3617-87d46de5c1cd', 'c0bec87b-67e5-5e12-6900-5fee5f1d78c0', 1, 'Olyan sorozat, amelyben minden tag az előző négyzete', false),
('2c99a124-4bfc-3acd-fd27-76bccdb57428', 'c0bec87b-67e5-5e12-6900-5fee5f1d78c0', 2, 'Olyan sorozat, amelyben a tagok összege állandó', false),
('cc8b04cd-773f-3f45-e028-d54c723422e8', 'c0bec87b-67e5-5e12-6900-5fee5f1d78c0', 3, 'Olyan sorozat, amelyben a szomszédos tagok különbsége állandó', true),
('747efd24-4099-a2b1-0e0d-2da80aa32e49', 'c0bec87b-67e5-5e12-6900-5fee5f1d78c0', 4, 'Olyan sorozat, amelyben a szomszédos tagok hányadosa állandó', false),
('162cc586-63f5-497f-0962-87212f12520c', '294d4a34-2d80-6fdd-2065-af109287618c', 1, 'Olyan sorozat, amelyben a szomszédos tagok különbsége állandó', false),
('94e2c37a-3bfa-6b58-9291-3b5523cba05d', '294d4a34-2d80-6fdd-2065-af109287618c', 2, 'Olyan sorozat, amelyben minden tag az előző kétszerese mínusz egy', false),
('c374a42c-c226-9065-65f3-9e55cbc50580', '294d4a34-2d80-6fdd-2065-af109287618c', 3, 'Olyan sorozat, amelyben a tagok összege állandó', false),
('345589e2-5779-9903-b938-9b1cc22faa38', '294d4a34-2d80-6fdd-2065-af109287618c', 4, 'Olyan sorozat, amelyben a szomszédos tagok hányadosa állandó (és a tagok nem nullák)', true),
('f8fbbd3a-60f3-c479-8921-47060e2a41b0', 'a77d57eb-8699-600d-9c3e-e571c67b7458', 1, 'aₙ = a₁ + (n − 1) · d', true),
('e0919ff3-0f61-80c2-19db-69160b93fb23', 'a77d57eb-8699-600d-9c3e-e571c67b7458', 2, 'aₙ = a₁ + n · d', false),
('c53fb4dd-d418-360d-09f2-90d96d862fa1', 'a77d57eb-8699-600d-9c3e-e571c67b7458', 3, 'aₙ = a₁ · dⁿ⁻¹', false),
('9f763272-efa2-f272-caf0-81a49b4363a0', 'a77d57eb-8699-600d-9c3e-e571c67b7458', 4, 'aₙ = a₁ + (n + 1) · d', false),
('6a5cfbd6-26d7-4dbd-8f94-af252ba1809d', '22d00dc2-2380-d4b4-afbf-21ac22456370', 1, 'Sₙ = (a₁ + aₙ) · n / 2', true),
('876c0806-75f2-0ffe-5957-89197e294bf3', '22d00dc2-2380-d4b4-afbf-21ac22456370', 2, 'Sₙ = (a₁ + aₙ) · n', false),
('949aefe2-6630-788d-0701-2a35006367be', '22d00dc2-2380-d4b4-afbf-21ac22456370', 3, 'Sₙ = (a₁ · aₙ) · n / 2', false),
('8a8c0920-2a39-7aea-921d-427419f00a2f', '22d00dc2-2380-d4b4-afbf-21ac22456370', 4, 'Sₙ = (a₁ + aₙ) / (2n)', false),
('89a75476-cfec-e6aa-f361-201b410b05e8', '54f196b1-453a-a5d2-dca7-8f5d3908a83e', 1, 'Sₙ = (a₁ + (n − 1) · d) · n / 2', false),
('6b542756-4de4-8e6a-bcc2-1b88124b2d66', '54f196b1-453a-a5d2-dca7-8f5d3908a83e', 2, 'Sₙ = (2a₁ + (n − 1) · d) · n', false),
('289c49ef-9d08-2fb6-3a8a-f130dc3ec3c1', '54f196b1-453a-a5d2-dca7-8f5d3908a83e', 3, 'Sₙ = (2a₁ + (n − 1) · d) · n / 2', true),
('da740f43-db6f-415e-63d8-8eacb930008f', '54f196b1-453a-a5d2-dca7-8f5d3908a83e', 4, 'Sₙ = (2a₁ + n · d) · n / 2', false),
('e0cd37ee-bdff-9094-e2d4-20160ba408c6', '6426016b-3a82-2d51-cd29-0295c3594102', 1, '39', true),
('21593dc7-720c-3ed8-0fbe-ce53fa7cbbf0', '6426016b-3a82-2d51-cd29-0295c3594102', 2, '43', false),
('66d0343e-287d-3238-0f38-4d4d56ff35b7', '6426016b-3a82-2d51-cd29-0295c3594102', 3, '37', false),
('10827acd-7401-5218-228d-ad7d7e371fb8', '6426016b-3a82-2d51-cd29-0295c3594102', 4, '40', false),
('b4cb20cc-9109-b32d-4833-7b6c2b494eb0', 'e011a26f-e69f-5e66-7468-672b4458fcb8', 1, '210', true),
('0ef77088-c4fb-ced2-3f36-b3ba8333586f', 'e011a26f-e69f-5e66-7468-672b4458fcb8', 2, '195', false),
('affdd865-8eb2-2803-365c-1c2f6e712247', 'e011a26f-e69f-5e66-7468-672b4458fcb8', 3, '420', false),
('6897ab78-5056-a559-2dd8-d0e21adb0216', 'e011a26f-e69f-5e66-7468-672b4458fcb8', 4, '390', false),
('dc26dcd3-3fbd-c35b-c2d7-16e381f1bc34', 'c9b32475-8d21-9bd4-448e-632ea1e9b0c5', 1, 'aₙ = (aₙ₋₁ + aₙ₊₁) / 2', true),
('dd8bc91b-5151-e91b-6686-9fb7037e71c6', 'c9b32475-8d21-9bd4-448e-632ea1e9b0c5', 2, 'aₙ = √(aₙ₋₁ · aₙ₊₁)', false),
('bb624771-9831-9811-8699-64c8e634f40a', 'c9b32475-8d21-9bd4-448e-632ea1e9b0c5', 3, 'aₙ = aₙ₋₁ + aₙ₊₁', false),
('2150d905-00c3-6af1-b20a-f1a70052d83d', 'c9b32475-8d21-9bd4-448e-632ea1e9b0c5', 4, 'aₙ = (aₙ₋₁ − aₙ₊₁) / 2', false),
('739e4b12-fff2-d25b-7033-68b84dc088f8', '7dfef9c8-d6f7-fea2-327f-2e5b107ec7f9', 1, 'aₙ = a₁ · q · (n − 1)', false),
('e16708cc-660d-d9dc-22d2-f7f6366fc30e', '7dfef9c8-d6f7-fea2-327f-2e5b107ec7f9', 2, 'aₙ = a₁ · qⁿ⁻¹', true),
('ee471468-f0e9-72f4-1f92-8375f0f1bf4f', '7dfef9c8-d6f7-fea2-327f-2e5b107ec7f9', 3, 'aₙ = a₁ · qⁿ', false),
('ec89ef2f-ff07-eac9-68af-c710b37ee455', '7dfef9c8-d6f7-fea2-327f-2e5b107ec7f9', 4, 'aₙ = a₁ + (n − 1) · q', false),
('7a9e4484-696b-91da-f435-a6b3df79eeb9', 'c3533967-d0fb-c7fc-ee98-135d96d0fab1', 1, 'Sₙ = a₁ · (qⁿ + 1) / (q − 1)', false),
('fa3a55eb-2d04-1d37-ed7f-b968415d268b', 'c3533967-d0fb-c7fc-ee98-135d96d0fab1', 2, 'Sₙ = a₁ · (qⁿ − 1) / q', false),
('fb670726-a47f-f373-3262-98bbced9ac9c', 'c3533967-d0fb-c7fc-ee98-135d96d0fab1', 3, 'Sₙ = a₁ · qⁿ / (q − 1)', false),
('e6092304-e5f1-50e0-233b-457fb782005c', 'c3533967-d0fb-c7fc-ee98-135d96d0fab1', 4, 'Sₙ = a₁ · (qⁿ − 1) / (q − 1)', true),
('3616bd98-be77-7a32-f8be-c056fffdd121', '7a4e9bc9-c64b-5a84-0256-a79cf92ca027', 1, 'Sₙ = a₁ / n', false),
('ac80f3cc-8d93-f520-1b0b-d0f6faeda71b', '7a4e9bc9-c64b-5a84-0256-a79cf92ca027', 2, 'Sₙ = a₁ · qⁿ', false),
('d3905bab-dbf7-844c-f3b6-a4ef3676f0e9', '7a4e9bc9-c64b-5a84-0256-a79cf92ca027', 3, 'Sₙ = n · a₁', true),
('dee5a81b-082c-d1d4-5e3b-ff8e0d08eec0', '7a4e9bc9-c64b-5a84-0256-a79cf92ca027', 4, 'Sₙ = a₁', false),
('7f734cea-396f-bca4-fd85-5f8dd0a3e685', '3dfb9faa-97d1-5519-8f80-81cccbc00eba', 1, '162', true),
('d00fd9f1-3b18-0df7-a9b1-c71e7a9540c9', '3dfb9faa-97d1-5519-8f80-81cccbc00eba', 2, '486', false),
('4d423d7c-0e1e-6b40-5928-6de7ac7e7faa', '3dfb9faa-97d1-5519-8f80-81cccbc00eba', 3, '54', false),
('c0e85686-008f-a935-97d8-536da8ffc079', '3dfb9faa-97d1-5519-8f80-81cccbc00eba', 4, '32', false),
('f89080a6-2a81-355e-7cd7-f713425bb8ad', '21fde645-dd9f-5ff2-4ba5-3bc57ddacd59', 1, '243', false),
('1c1de6f0-95ef-c367-a1b0-711a23138fb8', '21fde645-dd9f-5ff2-4ba5-3bc57ddacd59', 2, '726', false),
('c85f43ac-3078-cba9-fa9f-a90ed26b284c', '21fde645-dd9f-5ff2-4ba5-3bc57ddacd59', 3, '242', true),
('c4c3d0a5-3436-34fe-1110-f575965869a2', '21fde645-dd9f-5ff2-4ba5-3bc57ddacd59', 4, '160', false),
('b694f1d2-544f-3b79-930e-1d4371480b46', '6cd15117-cbad-8d22-a023-e86d2347f319', 1, 'aₙ = aₙ₋₁ · aₙ₊₁', false),
('93072309-4f71-73b9-7f84-8a9e7c2d94b2', '6cd15117-cbad-8d22-a023-e86d2347f319', 2, 'aₙ = (aₙ₋₁ · aₙ₊₁) / 2', false),
('41ed5103-3d00-974a-35a1-6d338113e24d', '6cd15117-cbad-8d22-a023-e86d2347f319', 3, 'aₙ = √(aₙ₋₁ · aₙ₊₁)', true),
('d29d0ddd-5844-cd66-67aa-ca8bc425a156', '6cd15117-cbad-8d22-a023-e86d2347f319', 4, 'aₙ = (aₙ₋₁ + aₙ₊₁) / 2', false),
('a2128297-b37d-0603-e2d2-41f12797d995', '5fa2084a-4112-8eb2-6cdc-82f81f97544f', 1, 'Ha a sorozat minden tagja pozitív', false),
('f641342d-0b3b-a1c1-05f9-33b1564abf46', '5fa2084a-4112-8eb2-6cdc-82f81f97544f', 2, 'Ha a sorozat tagjainak száma véges', false),
('facb6cfc-3fb4-8b65-0225-366c8f85138f', '5fa2084a-4112-8eb2-6cdc-82f81f97544f', 3, 'Ha van olyan A valós szám, amelynek bármely környezetén kívül a sorozatnak csak véges sok tagja van', true),
('4b5c72f0-31f2-bdf4-3154-2bacf264f613', '5fa2084a-4112-8eb2-6cdc-82f81f97544f', 4, 'Ha a sorozat monoton növekvő', false),
('82c28c75-3aa6-6bb4-2996-842ac94c6231', '7bad4bbf-9c2e-d691-cdf3-62c3880960fd', 1, 'aₙ = ∞ valamely n-re', false),
('c8ca4968-5f0c-bab3-1b01-7ed8fc8d5446', '7bad4bbf-9c2e-d691-cdf3-62c3880960fd', 2, 'Bármely K számhoz van olyan küszöbindex, amelytől kezdve aₙ > K', true),
('e3763c98-9eb1-cceb-7468-cfdfd3afe5b0', '7bad4bbf-9c2e-d691-cdf3-62c3880960fd', 3, 'Van olyan K szám, amelynél aₙ mindig kisebb', false),
('1570f753-79d5-24e5-0de6-0e64b28e3e8e', '7bad4bbf-9c2e-d691-cdf3-62c3880960fd', 4, 'aₙ minden tagja pozitív', false),
('d4574a8d-3a61-4922-4359-6df9c18ab572', 'b9a37074-7734-d99d-cc88-2a5745c12d59', 1, 'Divergensek', false),
('bf0f2faa-c084-e1f0-b06b-75ae3c4627ba', 'b9a37074-7734-d99d-cc88-2a5745c12d59', 2, 'Mértani sorozatok', false),
('7510d418-fc01-b9f5-1bc0-c00571481c5e', 'b9a37074-7734-d99d-cc88-2a5745c12d59', 3, 'Számtani sorozatok', false),
('e6e8dbc7-7b6e-5be2-c5ec-c682689e017d', 'b9a37074-7734-d99d-cc88-2a5745c12d59', 4, 'Konvergensek', true),
('20498e64-4b0b-ab10-4a1d-6b65beafee83', 'c3539b7a-34b2-68ab-f54e-074487535f0e', 1, 'Minden konvergens sorozat korlátos', true),
('dd35370b-4f58-8b47-cd30-b8c09904ac28', 'c3539b7a-34b2-68ab-f54e-074487535f0e', 2, 'Minden konvergens sorozat monoton', false),
('d7bde88b-e5bc-7530-e14c-20c2caeba94d', 'c3539b7a-34b2-68ab-f54e-074487535f0e', 3, 'Minden korlátos sorozat konvergens', false),
('6044c381-571d-8f97-64ca-034199b85ca9', 'c3539b7a-34b2-68ab-f54e-074487535f0e', 4, 'Minden konvergens sorozat mértani', false),
('4d29f527-267e-0f27-641e-2fdc4357f2c7', '07a6361b-64a2-6da8-df5a-ede668154305', 1, '1/3', false),
('880a3a43-a5d6-264b-efd5-e59784f064ed', '07a6361b-64a2-6da8-df5a-ede668154305', 2, '1', false),
('4ac09f56-6f6d-1b76-732f-e79011336e7b', '07a6361b-64a2-6da8-df5a-ede668154305', 3, '∞', false),
('9a727c57-d7e9-c356-6812-1561055bc568', '07a6361b-64a2-6da8-df5a-ede668154305', 4, '2', true),
('8821949b-e05d-252b-0c4e-9c2fefe2630d', 'f935c6ab-a9d8-c973-9b93-5ddb29a0a3ef', 1, '∞', false),
('4d44504f-a225-e7e9-6a45-f061d4093d0e', 'f935c6ab-a9d8-c973-9b93-5ddb29a0a3ef', 2, '0', true),
('3ad7e479-a3d4-5b96-5bd3-b1447fff9778', 'f935c6ab-a9d8-c973-9b93-5ddb29a0a3ef', 3, '1', false),
('e6a62769-56b8-536c-c5cd-800075e088bc', 'f935c6ab-a9d8-c973-9b93-5ddb29a0a3ef', 4, 'q', false),
('f4e74a62-7d92-d767-c89a-c9050e595ddf', '2b0c23b6-6e3f-55f2-6f81-df84e677075d', 1, '1', false),
('8e527759-8e4c-9926-a34e-12031ec65c5f', '2b0c23b6-6e3f-55f2-6f81-df84e677075d', 2, 'q', false),
('4c8aa6d7-6b09-69ac-6d82-146fdae19c58', '2b0c23b6-6e3f-55f2-6f81-df84e677075d', 3, '∞', true),
('4c639797-d8ee-c44e-bab8-ea7b7273c7a5', '2b0c23b6-6e3f-55f2-6f81-df84e677075d', 4, '0', false),
('9b74f175-ee46-af09-d151-ff1d74de8791', 'b3e191e3-d84e-97a5-dae1-493d6f758c6a', 1, 'Konvergens, határértéke 1', false),
('722c9670-e016-8742-8429-7c15a82683f8', 'b3e191e3-d84e-97a5-dae1-493d6f758c6a', 2, 'Divergens', true),
('b2315c74-0228-1e49-7aa0-6630a68a8511', 'b3e191e3-d84e-97a5-dae1-493d6f758c6a', 3, 'Konvergens, határértéke 0', false),
('073c04d7-2050-7767-1722-10b69ab98920', 'b3e191e3-d84e-97a5-dae1-493d6f758c6a', 4, 'Konvergens, határértéke −1', false),
('9e924a08-bc4e-27fb-d904-aed1e2d40ce5', 'cfe0167b-1180-0d86-58dc-3ea1b2609a40', 1, '∞', false),
('6fc7cd89-72da-2373-c9c7-381fbe81d344', 'cfe0167b-1180-0d86-58dc-3ea1b2609a40', 2, '2', false),
('74e5d808-e7fd-13b5-0677-c54f93e27d43', 'cfe0167b-1180-0d86-58dc-3ea1b2609a40', 3, 'e', true),
('1d04e415-4c2f-66df-2f21-ebe83a82ab89', 'cfe0167b-1180-0d86-58dc-3ea1b2609a40', 4, '1', false),
('9d0b54a3-a0dc-5cf9-fdf5-6c0d1d421f3a', '90ececad-5d42-1824-887e-a5e9be931a4c', 1, 'a₁ · (1 − q)', false),
('75a5be53-fae3-3d3f-79c4-925ce94242b5', '90ececad-5d42-1824-887e-a5e9be931a4c', 2, 'a₁ · q / (1 − q)', false),
('2dfcce7d-568d-b724-3c75-7805674b52f9', '90ececad-5d42-1824-887e-a5e9be931a4c', 3, 'a₁ / (1 − q)', true),
('68be67ec-02fb-04db-6f2e-e425e9063847', '90ececad-5d42-1824-887e-a5e9be931a4c', 4, 'a₁ / (1 + q)', false),
('c0988203-24f9-5750-5cfc-6b08783830c4', '9096cd89-bfd3-8695-ccff-a7e75837975c', 1, '3/2', false),
('8e1a2bec-8096-d1e2-114b-ffff346dfda4', '9096cd89-bfd3-8695-ccff-a7e75837975c', 2, '∞', false),
('5169b9e4-2231-bd7e-b953-75f77ad12819', '9096cd89-bfd3-8695-ccff-a7e75837975c', 3, '2', true),
('73523462-6cb5-d7d6-5730-1698133232e1', '9096cd89-bfd3-8695-ccff-a7e75837975c', 4, '1', false),
('f028af7b-e97a-777e-13d8-9e118c669c1a', '059d4c94-3d88-95d9-6671-3b4ccb00ab32', 1, '3/10', false),
('c3fc1b53-4032-f753-7283-1d0271c2546f', '059d4c94-3d88-95d9-6671-3b4ccb00ab32', 2, '33/100', false),
('a76cd09b-57d7-0a36-7f81-b58900aafcdd', '059d4c94-3d88-95d9-6671-3b4ccb00ab32', 3, '3/9 + 1/10', false),
('a711a86d-c724-f0a8-67a9-c60534df5262', '059d4c94-3d88-95d9-6671-3b4ccb00ab32', 4, '1/3', true),
('627b8502-835d-633b-80d8-706e4d1d7d88', '68fc5e54-4f3c-374d-40cf-dda27b576956', 1, 'Ha |q| < 1', true),
('eebeecd2-adab-249f-ca18-9d46c9eb1ea8', '68fc5e54-4f3c-374d-40cf-dda27b576956', 2, 'Ha q > 1', false),
('fdcfad73-57db-b134-1eee-372a9587b79c', '68fc5e54-4f3c-374d-40cf-dda27b576956', 3, 'Ha q ≥ 1', false),
('dd811c76-56b6-8ece-c772-d72354577cc6', '68fc5e54-4f3c-374d-40cf-dda27b576956', 4, 'Ha |q| ≤ 1', false),
('d166beb8-445c-4042-8a4a-b4d3fe2e494e', '8f2dfd4e-3906-17bb-317a-35441eb40433', 1, '1000 · 1,05³ Ft', true),
('b0e19e27-7f9b-5efe-29ad-fb300930f1e2', '8f2dfd4e-3906-17bb-317a-35441eb40433', 2, '1000 · 1,5³ Ft', false),
('ddd19086-fe60-f02a-cbd6-c5a7b22427a5', '8f2dfd4e-3906-17bb-317a-35441eb40433', 3, '1000 · (1 + 0,05 · 3) Ft', false),
('f7d1e9cf-a56a-0347-4832-c9f27990bc42', '8f2dfd4e-3906-17bb-317a-35441eb40433', 4, '1000 · 1,05 · 3 Ft', false),
('a06af5ff-6ffc-55f5-40ac-652e7d5c0a56', 'a81a770e-c98b-a600-314e-90aabac52712', 1, 'Kₙ = K₀ + n · p/100', false),
('6125093d-dec8-b564-42a5-b01c2de343f1', 'a81a770e-c98b-a600-314e-90aabac52712', 2, 'Kₙ = K₀ · (1 + p/100)ⁿ', true),
('1c6be269-4991-a73e-fd01-5cb305edd7a8', 'a81a770e-c98b-a600-314e-90aabac52712', 3, 'Kₙ = K₀ · (1 + p/100 · n)', false),
('01dfa96b-eabc-4461-b3d9-6015e158df1e', 'a81a770e-c98b-a600-314e-90aabac52712', 4, 'Kₙ = K₀ · (1 + p)ⁿ', false),
('c3894aa1-508b-0f40-ecbe-00c14cb04330', '9742d59e-3356-b062-4782-ad74e754a951', 1, 'Pitagorasz-tétel', false),
('b353dc4c-7b33-4362-2d90-f3aee03974c6', '9742d59e-3356-b062-4782-ad74e754a951', 2, 'Mértani sorozat összegképlete', true),
('11b93f14-fc89-df38-8ce3-ccf8fde78967', '9742d59e-3356-b062-4782-ad74e754a951', 3, 'Számtani sorozat összegképlete', false),
('f10f3fe4-c204-e2e6-3abc-55b57112f40d', '9742d59e-3356-b062-4782-ad74e754a951', 4, 'Binomiális tétel', false),
('e4924b0a-0d17-110f-d3d9-bc666ccdf714', '2151b8ff-194c-ea55-3f43-56057f4a8d44', 1, 'aₙ = 2n + 1', false),
('41f31591-ca27-d2ef-b026-7a0d10d64ec4', '2151b8ff-194c-ea55-3f43-56057f4a8d44', 2, 'aₙ = 2n', false),
('5cd56ced-862e-a8a4-5647-117e57be81f8', '2151b8ff-194c-ea55-3f43-56057f4a8d44', 3, 'aₙ = n²', false),
('4c3d082f-aa7f-3865-dbac-60d2399db3ef', '2151b8ff-194c-ea55-3f43-56057f4a8d44', 4, 'aₙ = 2n − 1', true),
('6830e81b-6e12-7137-ebdc-ef143732ffdb', '87bf61b9-3799-0cb1-0b0f-a112bcf6b1c6', 1, 'aₙ = 2n − 1', false),
('929fe481-a83b-f147-301d-68253abe0a78', '87bf61b9-3799-0cb1-0b0f-a112bcf6b1c6', 2, 'aₙ = n²', false),
('253888a9-a56e-6fca-da73-9d3fe97735e4', '87bf61b9-3799-0cb1-0b0f-a112bcf6b1c6', 3, 'aₙ = 2ⁿ⁻¹', true),
('b781b962-1453-613c-2b4b-1bc429431678', '87bf61b9-3799-0cb1-0b0f-a112bcf6b1c6', 4, 'aₙ = 2ⁿ', false),
('6421019d-f52a-e557-32a6-0d1e7ea69ce6', 'e658d231-2859-e01c-18f5-16248f4df1bd', 1, 'n²', false),
('d4df3473-d688-194b-cf5a-6222f6904355', 'e658d231-2859-e01c-18f5-16248f4df1bd', 2, 'n(n + 1)', false),
('3fb9705d-2d3c-843b-4ca9-0f61953679da', 'e658d231-2859-e01c-18f5-16248f4df1bd', 3, 'n(n + 1) / 2', true),
('acbeef38-6b08-1079-5f23-c5a22bb311e5', 'e658d231-2859-e01c-18f5-16248f4df1bd', 4, 'n(n − 1) / 2', false),
('a98dd4dc-e052-724e-c8e8-6706989d8569', '35fd44e1-7f7c-c6ee-1400-8207338267d2', 1, 'n²(n + 1)² / 4', false),
('aa66785f-fd32-c879-3cf0-a37a75133061', '35fd44e1-7f7c-c6ee-1400-8207338267d2', 2, 'n(n + 1)(2n + 1) / 3', false),
('4d92c88d-aecf-824b-26d2-5d8b30848e12', '35fd44e1-7f7c-c6ee-1400-8207338267d2', 3, 'n(n + 1)(2n + 1) / 6', true),
('fef92c40-f739-70b6-706b-c81f12fd048e', '35fd44e1-7f7c-c6ee-1400-8207338267d2', 4, 'n(n + 1) / 2', false),
('fba0692d-4d50-ff31-c795-31def7fd3c21', '72055fd2-243c-6a3a-4e17-a15c30afaf5c', 1, 'n(n + 1)(2n + 1) / 6', false),
('317b78df-9483-733c-1c23-1c453915288b', '72055fd2-243c-6a3a-4e17-a15c30afaf5c', 2, 'n²(n + 1)', false),
('b44d7cac-616b-82fe-bb7c-77bd86c0c46d', '72055fd2-243c-6a3a-4e17-a15c30afaf5c', 3, 'n(n + 1) / 2', false),
('3786b16f-eb74-b0df-89bd-e1d281b83a45', '72055fd2-243c-6a3a-4e17-a15c30afaf5c', 4, '(n(n + 1) / 2)²', true),
('5fd5e8ad-ce75-8743-cbaf-6395900a1b45', '06bda412-9d2e-9dd6-6729-e004c570a2df', 1, 'n(n + 1)', false),
('a046054b-7940-6ca4-af4b-c8d25a0767a6', '06bda412-9d2e-9dd6-6729-e004c570a2df', 2, '2n²', false),
('3c06a771-1437-eb94-ee5c-3fc78ef7c706', '06bda412-9d2e-9dd6-6729-e004c570a2df', 3, 'n(2n − 1)', false),
('f962c729-f9cb-0dbb-6f71-f9134ac5f96b', '06bda412-9d2e-9dd6-6729-e004c570a2df', 4, 'n²', true),
('943c3a3c-c00e-8bb0-80f7-31e70603acd5', '8354147e-3857-ad19-416c-f4f8fe552e78', 1, 'n²', false),
('814e4ff3-c95b-ad37-e047-6ae9228c4bd2', '8354147e-3857-ad19-416c-f4f8fe552e78', 2, 'n(n − 1)', false),
('da7c4d07-4d90-e9e3-cecd-e830dd4306ac', '8354147e-3857-ad19-416c-f4f8fe552e78', 3, '2n²', false),
('d404f96a-d53b-98d3-0bfc-a85df52b108c', '8354147e-3857-ad19-416c-f4f8fe552e78', 4, 'n(n + 1)', true),
('b955c82f-fca7-b974-fa6d-533a5e891f5b', 'be7175f6-9d83-1d08-686e-3e779d8f8b8e', 1, 'Ha az állítás igaz n = 1-re, és igazságából n-re következik n + 1-re, akkor igaz minden n pozitív egészre', true),
('4959d2f2-a29a-48a1-a53c-98781eb967e1', 'be7175f6-9d83-1d08-686e-3e779d8f8b8e', 2, 'Ha az állítás igaz néhány n-re, akkor mindenre igaz', false),
('f1ba1a35-a072-f2f5-9521-79fb85c4a1b4', 'be7175f6-9d83-1d08-686e-3e779d8f8b8e', 3, 'Ha az állítás igaz n = 1-re és n = 2-re, akkor mindenre igaz', false),
('9974f015-f340-0cbf-3fdc-40a0c123d774', 'be7175f6-9d83-1d08-686e-3e779d8f8b8e', 4, 'Ha az állítás hamis n-re, akkor igaz n + 1-re', false),
('a27d7e3b-a547-9c64-d0cd-a2680d194111', 'fbc17536-1a41-f5c1-1139-4b7002259db4', 1, 'n = 1-re igaz. Ha n = k-ra igaz, akkor k + 1-re: k(k + 1)/2 + (k + 1) = (k + 1)(k + 2)/2', true),
('5f5a464c-9a7b-6331-6105-b0e174cce568', 'fbc17536-1a41-f5c1-1139-4b7002259db4', 2, 'n = 1-re igaz. Ha n = k-ra igaz, akkor k + 1-re: k(k + 1)/2 + k = (k + 1)(k + 2)/2', false),
('24dc48de-d1ed-054c-ad96-a7b07139421b', 'fbc17536-1a41-f5c1-1139-4b7002259db4', 3, 'n = 2-re igaz. Ha n = k-ra igaz, akkor k + 1-re: k(k + 1)/2 + (k + 1) = k(k + 1)/2', false),
('c5338ed8-8125-5c5e-8227-6cd4c4c8042e', 'fbc17536-1a41-f5c1-1139-4b7002259db4', 4, 'n = 1-re igaz. Ha n = k-ra igaz, akkor k + 1-re: k(k + 1)/2 · (k + 1) = (k + 1)(k + 2)/2', false),
('86ad8309-09e1-e7f1-750f-137c8ed86601', '70300c59-6f1d-3925-b8fe-183e14a04537', 1, 'Az összeget fordított sorrendben is felírjuk, a két sort tagonként kivonva n darab (a₁ − aₙ) adódik, így Sₙ = n · (a₁ − aₙ)', false),
('8e377458-d657-9f6f-f5e4-13801710cfe4', '70300c59-6f1d-3925-b8fe-183e14a04537', 2, 'Az összeget q-val szorozzuk, kivonjuk az eredetiből, és (1 − q)-val osztunk', false),
('66e41ed0-20a2-a6db-14d1-0feffbc8c44e', '70300c59-6f1d-3925-b8fe-183e14a04537', 3, 'Az összeget fordított sorrendben is felírjuk, a két sort tagonként összeadva n darab (a₁ + aₙ) adódik, így 2Sₙ = n · (a₁ + aₙ)', true),
('3438f9b4-4a86-0b4e-c3f6-3ddeda8ce4d3', '70300c59-6f1d-3925-b8fe-183e14a04537', 4, 'Az összeget fordított sorrendben is felírjuk, a két sort tagonként összeadva n darab a₁ adódik, így 2Sₙ = n · a₁', false),
('5df1d906-5c1b-8560-ccea-fb67bb0b04dd', '8a819d56-501d-4f4a-b114-f7100dd44e2d', 1, 'Az összeget fordított sorrendben is felírjuk, a két sort összeadjuk, és n-nel osztunk', false),
('8b7f7ab2-02ac-96d4-a038-f19da38f006b', '8a819d56-501d-4f4a-b114-f7100dd44e2d', 2, 'Sₙ − q · Sₙ = a₁ · qⁿ, ebből Sₙ = a₁ · qⁿ / (1 − q)', false),
('9ca39bb4-fbb4-2b61-78f8-223625c6d3c3', '8a819d56-501d-4f4a-b114-f7100dd44e2d', 3, 'Sₙ − q · Sₙ = a₁ − a₁ · qⁿ, ebből Sₙ = a₁ · (qⁿ − 1) / (q − 1)', true),
('77dcbd78-4dde-44bd-a1da-e2f5dbed6f46', '8a819d56-501d-4f4a-b114-f7100dd44e2d', 4, 'Sₙ + q · Sₙ = a₁ + a₁ · qⁿ, ebből Sₙ = a₁ · (qⁿ + 1) / (q + 1)', false),
('6d1035f0-71db-f8e9-9ff0-92ed0da7f446', '717cde50-03c9-d41f-f69a-7296203a21e2', 1, 'Az aₙ₊₁ = aₙ · d definícióból indukcióval, vagy n − 1 lépésen át d-vel szorozva a₁-et', false),
('860098f5-5d76-b55f-73ea-8207220fb421', '717cde50-03c9-d41f-f69a-7296203a21e2', 2, 'Az aₙ₊₁ = aₙ + d definícióból indukcióval, vagy n lépésen át d-t adva a₁-hez', false),
('b4ee81fd-17fb-535c-ef1a-129293fe4df6', '717cde50-03c9-d41f-f69a-7296203a21e2', 3, 'Az Sₙ összegképletből differenciálással', false),
('8d7e4134-68ee-7d6d-b50a-13784c90cc54', '717cde50-03c9-d41f-f69a-7296203a21e2', 4, 'Az aₙ₊₁ = aₙ + d definícióból indukcióval, vagy n − 1 lépésen át d-t adva a₁-hez', true),
('62e3962f-bdd4-7bcd-14c0-02749687834d', 'c50f78b1-2ebb-4a01-fb79-f21ccc5515a5', 1, 'A részletösszegek Sₙ = a₁ / n, és n → ∞', false),
('9263bdb5-00fd-2bc7-e42f-3f52af1247af', 'c50f78b1-2ebb-4a01-fb79-f21ccc5515a5', 2, 'A részletösszegek Sₙ = a₁ · (1 − qⁿ) / (1 − q), és qⁿ → 0', true),
('1e87c3bf-26ff-3c14-1a84-c86fe0598442', 'c50f78b1-2ebb-4a01-fb79-f21ccc5515a5', 3, 'A részletösszegek Sₙ = a₁ · (1 + qⁿ) / (1 − q), és qⁿ → 1', false),
('e0c6d24b-6b0b-ca92-368c-17d2609314ca', 'c50f78b1-2ebb-4a01-fb79-f21ccc5515a5', 4, 'A részletösszegek Sₙ = n · a₁, és n → ∞', false),
('8acb5e03-5e32-5c06-6f8c-6c99e44434ab', '032bf9db-a0f2-822a-be76-a8ac10f512fe', 1, 'Mértani sorozat: a₁ = 1, q = 3, Sₙ = (3ⁿ − 1) / 2', false),
('4a61df14-1447-e0f9-a3f0-86ac54f24439', '032bf9db-a0f2-822a-be76-a8ac10f512fe', 2, 'Mértani sorozat: a₁ = 1, q = 2, Sₙ = 2ⁿ − 1', false),
('50af6080-96cd-4205-a817-5c165409eb3f', '032bf9db-a0f2-822a-be76-a8ac10f512fe', 3, 'Számtani sorozat: a₁ = 1, aₙ = 2n − 1, Sₙ = (1 + 2n − 1) · n / 2 = n²', true),
('f1752a67-7a0a-7c78-662e-4ccb5251c971', '032bf9db-a0f2-822a-be76-a8ac10f512fe', 4, 'Számtani sorozat: a₁ = 1, aₙ = 2n + 1, Sₙ = (1 + 2n + 1) · n / 2 = n² + n', false),
('50346d23-5a34-ddef-21aa-aa9ff072f766', '1a54130e-d386-6547-7a46-476f01e31257', 1, '1 / (n + 1)', false),
('8c836183-3843-2775-ef65-27f66f6cbc1e', '1a54130e-d386-6547-7a46-476f01e31257', 2, '(n + 1) / n', false),
('40ca2249-15b8-9354-cd78-900c34e4b744', '1a54130e-d386-6547-7a46-476f01e31257', 3, 'n / (n − 1)', false),
('c4aca9a1-0f83-4722-e65c-5039ba05d6c1', '1a54130e-d386-6547-7a46-476f01e31257', 4, 'n / (n + 1)', true),
('c7196bbe-2bfa-1b51-d410-dba03fb95acf', 'f1e21a64-926c-1749-3f4f-bae49760c4ff', 1, '∞', false),
('2dba59c1-7a6e-734a-8f4f-9e49e2a91079', 'f1e21a64-926c-1749-3f4f-bae49760c4ff', 2, '0', false),
('8d969d67-4f4b-f774-fa3c-f034228bc693', 'f1e21a64-926c-1749-3f4f-bae49760c4ff', 3, '3', true),
('8afdc9e1-d648-5b23-1e5c-9d3651d5f9a7', 'f1e21a64-926c-1749-3f4f-bae49760c4ff', 4, '1', false),
('6402e546-9653-014e-b1dd-4240a409152b', '92eec4db-aa22-e99b-846b-dfd7484b83fb', 1, '1/2', true),
('394c824a-cf91-795e-f905-5ab104609d92', '92eec4db-aa22-e99b-846b-dfd7484b83fb', 2, '0', false),
('af5d285b-9670-ce6f-aa3f-586518901f00', '92eec4db-aa22-e99b-846b-dfd7484b83fb', 3, '1', false),
('61eeb6a4-5d8b-dcbe-2b84-2250e6665f35', '92eec4db-aa22-e99b-846b-dfd7484b83fb', 4, '∞', false),
('ace34113-c4fb-f454-44dd-4d332813e81d', 'ace839b1-4d03-bcd5-6ee2-e372167652fa', 1, 'F₁ = 0, F₂ = 1, Fₙ₊₂ = 2 · Fₙ₊₁', false),
('9a38df15-3972-89fc-c461-53efb7e6f190', 'ace839b1-4d03-bcd5-6ee2-e372167652fa', 2, 'F₁ = 1, Fₙ₊₁ = Fₙ + 1', false),
('0b045359-359c-18dd-90d8-2f7ce2c6305b', 'ace839b1-4d03-bcd5-6ee2-e372167652fa', 3, 'F₁ = F₂ = 1, Fₙ₊₂ = Fₙ₊₁ + Fₙ', true),
('713c2ec4-6149-a3a8-bf79-542912b58887', 'ace839b1-4d03-bcd5-6ee2-e372167652fa', 4, 'F₁ = F₂ = 1, Fₙ₊₂ = Fₙ₊₁ · Fₙ', false),
('c405f997-5590-973a-f64c-2b91d09645a5', 'afbd5ba8-44e6-da8f-af95-e445961c81c1', 1, 'Ha monoton', false),
('62b42541-23f3-24d9-42b8-a41d3beb92cb', 'afbd5ba8-44e6-da8f-af95-e445961c81c1', 2, 'Ha van olyan K szám, amelyre |aₙ| ≤ K minden n-re', true),
('6191fcc0-9b6f-dd8a-427d-45c4454d67ee', 'afbd5ba8-44e6-da8f-af95-e445961c81c1', 3, 'Ha véges sok tagja van', false),
('f20061fb-52c6-eb83-f464-2b62d4815661', 'afbd5ba8-44e6-da8f-af95-e445961c81c1', 4, 'Ha minden tagja pozitív', false),
('b0abbed8-050f-af34-5e65-cb20e7f0ee13', 'c4b7064d-d9e6-db70-9708-faad971e7359', 1, '0', false),
('9f4337ff-8b2f-98a5-f1c1-152320c8c304', 'c4b7064d-d9e6-db70-9708-faad971e7359', 2, '∞', false),
('a3132b75-67a3-22a8-0342-acf8f751c905', 'c4b7064d-d9e6-db70-9708-faad971e7359', 3, '1', true),
('121fb572-11ba-18e7-33ea-f032799fe35b', 'c4b7064d-d9e6-db70-9708-faad971e7359', 4, '2', false),
('79d1f8c8-7051-6f20-f8a9-e7b2298c416d', '4e3b9f79-d29d-4bfa-1890-a45adbae12b3', 1, 'A Cauchy-féle konvergenciakritériumot alkalmazzuk', false),
('c6914b59-fc0a-bb81-72f4-f017c315817e', '4e3b9f79-d29d-4bfa-1890-a45adbae12b3', 2, 'A sorozat tagjainak különbségét számítjuk, ami mindig 0', false),
('35740518-a1ee-ac81-76b1-f02252b269f4', '4e3b9f79-d29d-4bfa-1890-a45adbae12b3', 3, 'A számtani–mértani közép egyenlőtlenséget alkalmazzuk az 1, 1 + 1/n, …, 1 + 1/n (n darab) számokra', true),
('bc2cda33-f87f-9b9f-43a0-52f4bfbc6580', '4e3b9f79-d29d-4bfa-1890-a45adbae12b3', 4, 'A (a + b)² = a² + 2ab + b² azonosságot alkalmazzuk', false),
('2bfe3830-d563-aba1-aa53-9d603f84ab39', 'c42afda8-9188-74f1-a08b-87fcc1318afc', 1, 'n = 0-ra 1 > 0, és ennyi elég', false),
('3fceee68-9eec-fc0c-cc56-4fe02a46a627', 'c42afda8-9188-74f1-a08b-87fcc1318afc', 2, 'Minden n-re behelyettesítéssel', false),
('7df9f5aa-7020-f0d4-ecea-f216c8cca245', 'c42afda8-9188-74f1-a08b-87fcc1318afc', 3, 'n = 1-re 2 > 1. Ha 2ᵏ > k, akkor 2ᵏ⁺¹ = 2 · 2ᵏ > 2k ≥ k + 1', true),
('2a31e432-ff6e-0084-05a2-60ec8f667e4c', 'c42afda8-9188-74f1-a08b-87fcc1318afc', 4, 'n = 1-re 2 > 1. Ha 2ᵏ > k, akkor 2ᵏ⁺¹ = 2ᵏ + 1 > k + 1', false),
('3265f651-f515-1858-f67c-29bbebbbd36f', 'daa80141-7bfd-6908-8e1d-afe5a1188914', 1, 'n = 1-re 1 = 1. Ha n = k-ra igaz, akkor k + 1-re: k(k + 1)(2k + 1)/6 + (k + 1)² = (k + 1)(k + 2)(2k + 3)/6', true),
('ba850b77-5f50-a011-52d1-1ff46cf4e06a', 'daa80141-7bfd-6908-8e1d-afe5a1188914', 2, 'n = 1-re 1 = 6. Ha n = k-ra igaz, akkor k + 1-re: k(k + 1)(2k + 1)/6 + (k + 1) = (k + 1)(k + 2)(2k + 3)/6', false),
('55e5e2c1-0f1c-2b04-cbe2-84d1d27571e7', 'daa80141-7bfd-6908-8e1d-afe5a1188914', 3, 'n = 2-re 5 = 5, és ez elég', false),
('639ae6c4-fbf1-cb13-7ba6-4859943ecb8d', 'daa80141-7bfd-6908-8e1d-afe5a1188914', 4, 'Számtani sorozat összegképletéből', false),
('2a462265-626c-0011-00b7-a76f6f764477', '012a9732-e0e5-d57b-e58c-65c4a1ee03ff', 1, 'Egy sorozat pontosan akkor konvergens, ha minden tagja pozitív', false),
('f9770db1-0c51-654e-1f88-61236af84e46', '012a9732-e0e5-d57b-e58c-65c4a1ee03ff', 2, 'Egy sorozat pontosan akkor konvergens, ha |aₙ₊₁ − aₙ| = 1', false),
('3ae6bae3-f35f-a959-ba19-8308684826d5', '012a9732-e0e5-d57b-e58c-65c4a1ee03ff', 3, 'Egy sorozat pontosan akkor konvergens, ha bármely ε > 0-hoz van olyan N, hogy m, n > N esetén |aₘ − aₙ| < ε', true),
('0d87b6f0-9fea-ac2e-a3ad-e1af633a1dc6', '012a9732-e0e5-d57b-e58c-65c4a1ee03ff', 4, 'Egy sorozat pontosan akkor konvergens, ha monoton', false);
insert into public.oral_topics (slug, name, description, sort_order) values ('trigonometria', 'Trigonometria', 'Szögfüggvények, azonosságok, addíciós képletek, szinusz- és koszinusztétel, trigonometrikus egyenletek.', 7)
on conflict (slug) do update set name = excluded.name, description = excluded.description, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'c2367bc7-fdb4-d49c-a86a-d487846e98b3', id, 'fogalom', 'Hogyan definiáljuk a hegyesszög szinuszát derékszögű háromszögben?', null, 'sin α = a / c, ahol a az α-val szemközti befogó, c az átfogó.', 1 from public.oral_topics where slug = 'trigonometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '51ef588b-4214-aec4-5711-39af7c80e239', id, 'fogalom', 'Hogyan definiáljuk a hegyesszög koszinuszát derékszögű háromszögben?', null, 'cos α = b / c, ahol b az α melletti befogó.', 2 from public.oral_topics where slug = 'trigonometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'f55a443a-4009-a1f5-3929-cc6ae1b9c128', id, 'fogalom', 'Hogyan definiáljuk a hegyesszög tangensét derékszögű háromszögben?', null, 'tg α = a / b = sin α / cos α.', 3 from public.oral_topics where slug = 'trigonometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '15d72a69-9343-d815-59c0-3a8c55d80669', id, 'fogalom', 'Hogyan definiáljuk tetszőleges α szög szinuszát az egységkörön?', null, 'Az egységkör P pontja (cos α; sin α) koordinátájú.', 4 from public.oral_topics where slug = 'trigonometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '414a6149-07e4-296d-288c-5b80402401a1', id, 'fogalom', 'Hogyan definiáljuk tetszőleges α szög koszinuszát az egységkörön?', null, 'Az egységkör P pontja (cos α; sin α) koordinátájú.', 5 from public.oral_topics where slug = 'trigonometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '4fa16963-218c-30dc-b4eb-c1d344208ac7', id, 'fogalom', 'Hány radián a 180°?', null, 'Egy teljes kör 2π radián, ezért a félkör π radián.', 6 from public.oral_topics where slug = 'trigonometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '3e9c10ae-a289-1f1c-cec0-f126cdeb213f', id, 'keplet', 'Hány fok az 1 radián (közelítőleg)?', null, '180° / π ≈ 57,3°.', 7 from public.oral_topics where slug = 'trigonometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '10d65f1c-4e66-de30-8d2b-b071bfe5948d', id, 'keplet', 'Mennyi sin 30°?', null, 'sin 30° = sin(π/6) = 1/2.', 8 from public.oral_topics where slug = 'trigonometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '4b747943-bbe7-8f58-372c-12200b5e6fd1', id, 'keplet', 'Mennyi cos 60°?', null, 'cos 60° = cos(π/3) = 1/2.', 9 from public.oral_topics where slug = 'trigonometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '41b48185-d6a4-f00a-588a-31ef10d70aff', id, 'keplet', 'Mennyi sin 45°?', null, 'sin 45° = cos 45° = √2/2.', 10 from public.oral_topics where slug = 'trigonometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '1d243b30-1334-8dc8-0327-22020223c6c0', id, 'keplet', 'Mennyi cos 30°?', null, 'cos 30° = sin 60° = √3/2.', 11 from public.oral_topics where slug = 'trigonometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'fdca49bd-d06c-93da-c510-c7a20d1fb2dc', id, 'keplet', 'Mennyi tg 45°?', null, 'tg 45° = sin 45° / cos 45° = 1.', 12 from public.oral_topics where slug = 'trigonometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'da92f240-3258-fcfd-8143-1b45b3c5122c', id, 'keplet', 'Mennyi tg 60°?', null, 'tg 60° = sin 60° / cos 60° = (√3/2) / (1/2) = √3.', 13 from public.oral_topics where slug = 'trigonometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '748e3b7b-e2be-b053-f5ef-bbf016f2af22', id, 'tetel', 'Mi a trigonometrikus Pitagorasz-tétel?', null, 'Az egységkör pontja kielégíti az x² + y² = 1 egyenletet.', 14 from public.oral_topics where slug = 'trigonometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '4a985524-ee80-284e-8049-3dea4cd57afd', id, 'bizonyitas', 'Hogyan vezethető le a sin² α + cos² α = 1 azonosság?', null, 'Az egységkör sugara 1, ezért a pont koordinátáinak négyzetösszege 1.', 15 from public.oral_topics where slug = 'trigonometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '2378ae4c-5940-4d29-241b-48f22844e11f', id, 'keplet', 'Mivel egyenlő 1 + tg² α, ha cos α ≠ 0?', null, 'A sin² α + cos² α = 1 azonosságot cos² α-val osztva kapjuk.', 16 from public.oral_topics where slug = 'trigonometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'a306a5b3-1b91-f9e7-418f-1cb8be40454f', id, 'keplet', 'Mivel egyenlő sin(π/2 − α)?', null, 'A kiegészítő szögek szinusza és koszinusza egymással egyenlő.', 17 from public.oral_topics where slug = 'trigonometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'cf4eeb19-9128-34e0-2066-f3386a1bcd70', id, 'keplet', 'Mivel egyenlő sin(π − α)?', null, 'A pótszög szinusza megegyezik az eredeti szög szinuszával.', 18 from public.oral_topics where slug = 'trigonometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'ef609d22-04e3-fee3-ac38-0c09282d427b', id, 'keplet', 'Mivel egyenlő cos(π − α)?', null, 'A cos α az x koordináta, ami az y tengelyre tükrözve előjelet vált.', 19 from public.oral_topics where slug = 'trigonometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'fac06958-1365-fb08-7531-19b1e59e8f86', id, 'keplet', 'Mivel egyenlő sin(−α)?', null, 'A szinusz páratlan függvény.', 20 from public.oral_topics where slug = 'trigonometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '57d4f713-c4c5-33c3-c1f3-0376b8335a07', id, 'keplet', 'Mivel egyenlő cos(−α)?', null, 'A koszinusz páros függvény.', 21 from public.oral_topics where slug = 'trigonometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '21b1981a-d830-ed40-2328-b4d8f08bf061', id, 'keplet', 'Mivel egyenlő sin(α + π)?', null, 'Fél kör elforgatás a pontot az origóra tükrözi, mindkét koordináta ellentettjére változik.', 22 from public.oral_topics where slug = 'trigonometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '1666ffab-d03c-6e2c-cbc2-fdaa611733da', id, 'keplet', 'Mivel egyenlő sin(α + β)?', null, 'Az összegzési képlet szinuszra.', 23 from public.oral_topics where slug = 'trigonometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'bdbc51c8-6027-0d2d-b078-c4c851dc72a7', id, 'keplet', 'Mivel egyenlő sin(α − β)?', null, 'A β-t −β-ra cserélve, a páros/páratlan tulajdonságokat felhasználva adódik.', 24 from public.oral_topics where slug = 'trigonometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '985bd68b-17ff-9e3a-8426-3d58f6de3b80', id, 'keplet', 'Mivel egyenlő cos(α + β)?', null, 'Az összegzési képlet koszinuszra: az előjel a szinuszos szorzat előtt mínusz.', 25 from public.oral_topics where slug = 'trigonometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'e9797794-68b6-748a-501d-8e9bcad67bff', id, 'keplet', 'Mivel egyenlő cos(α − β)?', null, 'A különbségi képlet koszinuszra: az előjel plusz.', 26 from public.oral_topics where slug = 'trigonometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'ded43d5e-2bd0-9696-2c8d-d7ab8694df03', id, 'keplet', 'Mivel egyenlő tg(α + β)?', null, 'A szinusz és koszinusz összegzési képleteit osztjuk.', 27 from public.oral_topics where slug = 'trigonometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'f8785b10-7dd3-4e9b-7435-9080a38bfb0d', id, 'keplet', 'Mivel egyenlő sin 2α?', null, 'Az összegzési képletben β = α.', 28 from public.oral_topics where slug = 'trigonometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '68acb155-98a0-9c35-6ccf-71898ac88f34', id, 'keplet', 'Mivel egyenlő cos 2α (három alak közül az egyik)?', null, 'cos 2α = cos² α − sin² α = 2 cos² α − 1 = 1 − 2 sin² α.', 29 from public.oral_topics where slug = 'trigonometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'f7e38483-5922-5da8-2436-dab2a3a90fcf', id, 'keplet', 'Mivel egyenlő cos 2α, ha csak a cos α ismert?', null, 'A cos 2α = cos² α − sin² α képletben sin² α = 1 − cos² α.', 30 from public.oral_topics where slug = 'trigonometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '7815f55a-3555-fd0d-fa4b-b3b7c15e172b', id, 'keplet', 'Mivel egyenlő sin² α?', null, 'A cos 2α = 1 − 2 sin² α képletből rendezéssel.', 31 from public.oral_topics where slug = 'trigonometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '810e5ee4-f6cd-675f-ab79-8b7308bbda2c', id, 'keplet', 'Mivel egyenlő cos² α?', null, 'A cos 2α = 2 cos² α − 1 képletből rendezéssel.', 32 from public.oral_topics where slug = 'trigonometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '2355af6a-fc4c-4ea8-0048-73bb595bdccc', id, 'keplet', 'Mivel egyenlő sin α + sin β?', null, 'Az összegzési képletek összeadásából adódó szorzattá alakítás.', 33 from public.oral_topics where slug = 'trigonometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'd97b9aef-eeea-b479-a91d-18477d5698b5', id, 'keplet', 'Mivel egyenlő cos α + cos β?', null, 'A koszinusz összegzési képleteinek összeadásából adódik.', 34 from public.oral_topics where slug = 'trigonometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '117f692d-2cff-300e-6d7f-32bef8cf2859', id, 'bizonyitas', 'Hogyan bizonyítjuk a sin 2α = 2 sin α cos α képletet?', null, 'A sin(α + β) képletben a két tag megegyezik, így összeadva 2 sin α cos α-t kapunk.', 35 from public.oral_topics where slug = 'trigonometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '7dddcf80-e2c0-1a42-0b83-efe41cddd226', id, 'tetel', 'Mit mond ki a szinusztétel?', null, 'A háromszög oldalainak és a szemközti szögek szinuszainak hányadosa állandó, egyenlő a körülírt kör átmérőjével.', 36 from public.oral_topics where slug = 'trigonometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '44a140ad-2849-8652-5010-6dd78e35673a', id, 'tetel', 'Mit mond ki a koszinusztétel az a oldalra?', null, 'Derékszögnél cos 90° = 0, és a tétel a Pitagorasz-tételbe megy át.', 37 from public.oral_topics where slug = 'trigonometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'fceb4bf1-eae2-2920-a082-7216978ff52e', id, 'bizonyitas', 'Hogyan bizonyítjuk a koszinusztételt?', null, 'A derékszögű háromszög Pitagorasz-tételét alkalmazzuk a magasság által kialakított két háromszögre.', 38 from public.oral_topics where slug = 'trigonometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'eb0c7f73-9ebe-1bfa-ce3c-eace4c9e831d', id, 'keplet', 'Egy háromszög oldalai 5, 7, 8. Mekkora a 7 cm-es oldallal szemközti szög koszinusza?', null, 'cos β = (5² + 8² − 7²) / (2 · 5 · 8) = 40/80 = 1/2, tehát β = 60°.', 39 from public.oral_topics where slug = 'trigonometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '160a1700-bc65-a8dd-f983-bc7dc6796e6a', id, 'keplet', 'Mi a háromszög területe a két oldalból és a közbezárt szögből?', null, 'Az m = b · sin γ magasság alapján T = ½ · a · m.', 40 from public.oral_topics where slug = 'trigonometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '5fb2de59-8905-895a-8363-48002cfea201', id, 'keplet', 'Mi a Héron-képlet?', null, 'A háromszög területe az oldalakból közvetlenül kiszámolható.', 41 from public.oral_topics where slug = 'trigonometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '8d22ea29-dd5d-245c-162e-6263d32b7d11', id, 'keplet', 'Mi a háromszög körülírt körének sugara az oldalakból és a területből?', null, 'Az 5, 7, 8 oldalú háromszögre T = 10√3, R = 280 / (40√3) = 7/√3.', 42 from public.oral_topics where slug = 'trigonometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '10d9838e-8f83-0e0a-54d5-24a0650eaf50', id, 'keplet', 'Mi a háromszög beírt körének sugara?', null, 'T = r · s, ahol s a kerület fele.', 43 from public.oral_topics where slug = 'trigonometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '9407eb91-ccef-331b-36d3-16e45e06f3f6', id, 'keplet', 'Oldd meg a [0; 2π) intervallumon: sin x = 1/2.', null, 'A szinusz pozitív az első és második negyedben, a két megoldás π/6 és π − π/6.', 44 from public.oral_topics where slug = 'trigonometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '62ebe3b1-0336-7fd6-1779-dccf8b11efd9', id, 'keplet', 'Oldd meg a [0; 2π) intervallumon: cos x = 1/2.', null, 'A koszinusz pozitív az első és negyedik negyedben: π/3 és 2π − π/3.', 45 from public.oral_topics where slug = 'trigonometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '8765ed23-eaad-8043-d656-db8f257c8546', id, 'keplet', 'Mi az általános megoldása a sin x = sin α egyenletnek?', null, 'A szinusz értékét két szög veszi fel egy teljes körben.', 46 from public.oral_topics where slug = 'trigonometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'd45fec43-5e35-ec7a-ebd1-4063484ea5e6', id, 'keplet', 'Mi az általános megoldása a cos x = cos α egyenletnek?', null, 'A koszinusz értékét α és −α veszi fel egy teljes körben.', 47 from public.oral_topics where slug = 'trigonometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '276105fc-a4cf-817e-541d-0ae731aaeba4', id, 'keplet', 'Mi az általános megoldása a tg x = tg α egyenletnek?', null, 'A tangens π szerint periodikus.', 48 from public.oral_topics where slug = 'trigonometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'f7d26685-5534-bc91-0e9c-d07da1a4d20b', id, 'keplet', 'Oldd meg a [0; 2π) intervallumon: sin x = cos x.', null, 'Ha cos x ≠ 0, akkor tg x = 1, innen x = π/4 + kπ.', 49 from public.oral_topics where slug = 'trigonometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'bcf281d2-f959-1409-a546-59cd816cf5a5', id, 'keplet', 'Oldd meg a [0; 2π) intervallumon: 2 sin² x − sin x − 1 = 0.', null, 'Legyen y = sin x: 2y² − y − 1 = 0, y = 1 vagy y = −1/2.', 50 from public.oral_topics where slug = 'trigonometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '8aa3ee53-8432-4dad-3516-576596fbea99', id, 'keplet', 'Mi a periódusa az y = sin 3x függvénynek?', null, 'A 3x argumentum 2π-t akkor fut be, ha x 2π/3-mal változik.', 51 from public.oral_topics where slug = 'trigonometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '703804e4-b484-9be7-012e-e29cb09939b8', id, 'keplet', 'Mi az y = 2 sin(x − π/3) + 1 függvény értékkészlete?', null, 'A szinusz értékkészlete [−1; 1], 2-vel szorozva [−2; 2], 1-gyel eltolva [−1; 3].', 52 from public.oral_topics where slug = 'trigonometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'eb5175d5-017c-d28f-8377-7e4f40987d5d', id, 'keplet', 'Mennyi sin 15°?', null, 'sin(45° − 30°) = sin 45° cos 30° − cos 45° sin 30° = (√6 − √2) / 4.', 53 from public.oral_topics where slug = 'trigonometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'f4772b8d-3ab7-07ec-ba60-df113c9b1f29', id, 'keplet', 'Mennyi cos 75°?', null, 'cos 75° = sin 15° = (√6 − √2) / 4.', 54 from public.oral_topics where slug = 'trigonometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '11e227d2-d730-d776-3345-fed146a9c9c9', id, 'fogalom', 'Hogyan értelmezzük a szögfüggvényeket negatív és 90°-nál nagyobb szögekre?', null, 'Az egységkör segítségével az egész valós számegyenesre kiterjesztjük.', 55 from public.oral_topics where slug = 'trigonometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'b06953bd-4370-fa20-92e3-c81621aa6c7a', id, 'fogalom', 'Mi az arkusz szinusz (arcsin) definíciója?', null, 'A főérték egyértelművé teszi az inverz függvényt.', 56 from public.oral_topics where slug = 'trigonometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '12ada95d-a7b5-d859-667d-56e2a79ba6b1', id, 'keplet', 'Mennyi a tangens kétszeres szögre, ha cos 2α ≠ 0?', null, 'A tg(α + β) képletből β = α-val.', 57 from public.oral_topics where slug = 'trigonometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'f62aa900-69e4-bd64-3418-4ff7dc618d6e', id, 'keplet', 'A koszinusz-függvény melyik szakaszon szigorúan monoton csökkenő?', null, 'A koszinusz értéke 0-tól π-ig 1-ről −1-re csökken.', 58 from public.oral_topics where slug = 'trigonometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
delete from public.oral_question_options where question_id in ('c2367bc7-fdb4-d49c-a86a-d487846e98b3','51ef588b-4214-aec4-5711-39af7c80e239','f55a443a-4009-a1f5-3929-cc6ae1b9c128','15d72a69-9343-d815-59c0-3a8c55d80669','414a6149-07e4-296d-288c-5b80402401a1','4fa16963-218c-30dc-b4eb-c1d344208ac7','3e9c10ae-a289-1f1c-cec0-f126cdeb213f','10d65f1c-4e66-de30-8d2b-b071bfe5948d','4b747943-bbe7-8f58-372c-12200b5e6fd1','41b48185-d6a4-f00a-588a-31ef10d70aff','1d243b30-1334-8dc8-0327-22020223c6c0','fdca49bd-d06c-93da-c510-c7a20d1fb2dc','da92f240-3258-fcfd-8143-1b45b3c5122c','748e3b7b-e2be-b053-f5ef-bbf016f2af22','4a985524-ee80-284e-8049-3dea4cd57afd','2378ae4c-5940-4d29-241b-48f22844e11f','a306a5b3-1b91-f9e7-418f-1cb8be40454f','cf4eeb19-9128-34e0-2066-f3386a1bcd70','ef609d22-04e3-fee3-ac38-0c09282d427b','fac06958-1365-fb08-7531-19b1e59e8f86','57d4f713-c4c5-33c3-c1f3-0376b8335a07','21b1981a-d830-ed40-2328-b4d8f08bf061','1666ffab-d03c-6e2c-cbc2-fdaa611733da','bdbc51c8-6027-0d2d-b078-c4c851dc72a7','985bd68b-17ff-9e3a-8426-3d58f6de3b80','e9797794-68b6-748a-501d-8e9bcad67bff','ded43d5e-2bd0-9696-2c8d-d7ab8694df03','f8785b10-7dd3-4e9b-7435-9080a38bfb0d','68acb155-98a0-9c35-6ccf-71898ac88f34','f7e38483-5922-5da8-2436-dab2a3a90fcf','7815f55a-3555-fd0d-fa4b-b3b7c15e172b','810e5ee4-f6cd-675f-ab79-8b7308bbda2c','2355af6a-fc4c-4ea8-0048-73bb595bdccc','d97b9aef-eeea-b479-a91d-18477d5698b5','117f692d-2cff-300e-6d7f-32bef8cf2859','7dddcf80-e2c0-1a42-0b83-efe41cddd226','44a140ad-2849-8652-5010-6dd78e35673a','fceb4bf1-eae2-2920-a082-7216978ff52e','eb0c7f73-9ebe-1bfa-ce3c-eace4c9e831d','160a1700-bc65-a8dd-f983-bc7dc6796e6a','5fb2de59-8905-895a-8363-48002cfea201','8d22ea29-dd5d-245c-162e-6263d32b7d11','10d9838e-8f83-0e0a-54d5-24a0650eaf50','9407eb91-ccef-331b-36d3-16e45e06f3f6','62ebe3b1-0336-7fd6-1779-dccf8b11efd9','8765ed23-eaad-8043-d656-db8f257c8546','d45fec43-5e35-ec7a-ebd1-4063484ea5e6','276105fc-a4cf-817e-541d-0ae731aaeba4','f7d26685-5534-bc91-0e9c-d07da1a4d20b','bcf281d2-f959-1409-a546-59cd816cf5a5','8aa3ee53-8432-4dad-3516-576596fbea99','703804e4-b484-9be7-012e-e29cb09939b8','eb5175d5-017c-d28f-8377-7e4f40987d5d','f4772b8d-3ab7-07ec-ba60-df113c9b1f29','11e227d2-d730-d776-3345-fed146a9c9c9','b06953bd-4370-fa20-92e3-c81621aa6c7a','12ada95d-a7b5-d859-667d-56e2a79ba6b1','f62aa900-69e4-bd64-3418-4ff7dc618d6e');
insert into public.oral_question_options (id, question_id, position, text, is_correct) values
('ecee9195-750e-2ae8-26a9-c39352ee8e7f', 'c2367bc7-fdb4-d49c-a86a-d487846e98b3', 1, 'Átfogó / szemközti befogó', false),
('01932679-af16-68a1-0f4c-5920eefd97b4', 'c2367bc7-fdb4-d49c-a86a-d487846e98b3', 2, 'Szemközti befogó / átfogó', true),
('c433477d-322d-0324-d0b0-8281e515cba0', 'c2367bc7-fdb4-d49c-a86a-d487846e98b3', 3, 'Melletti befogó / átfogó', false),
('43cc6116-a638-00e5-1da1-b418206f5714', 'c2367bc7-fdb4-d49c-a86a-d487846e98b3', 4, 'Szemközti befogó / melletti befogó', false),
('a05a4781-459b-fdd1-ccbb-bcfd712a8eb6', '51ef588b-4214-aec4-5711-39af7c80e239', 1, 'Melletti befogó / átfogó', true),
('69d3d6ea-9d7b-e7fe-258b-fbd0dc3c22a5', '51ef588b-4214-aec4-5711-39af7c80e239', 2, 'Szemközti befogó / átfogó', false),
('5bdd646b-1b6f-9fa3-6a32-67c57830cfa6', '51ef588b-4214-aec4-5711-39af7c80e239', 3, 'Melletti befogó / szemközti befogó', false),
('5e45223a-a77a-9167-5203-3954c0e0d3b1', '51ef588b-4214-aec4-5711-39af7c80e239', 4, 'Átfogó / melletti befogó', false),
('b2077dba-94fc-5c18-fb65-78631808a53d', 'f55a443a-4009-a1f5-3929-cc6ae1b9c128', 1, 'Szemközti befogó / átfogó', false),
('5556e8d4-0e20-2e9f-e925-8325396f1675', 'f55a443a-4009-a1f5-3929-cc6ae1b9c128', 2, 'Átfogó / melletti befogó', false),
('9d5dfe85-3618-9859-83a1-2a2bef1d320b', 'f55a443a-4009-a1f5-3929-cc6ae1b9c128', 3, 'Szemközti befogó / melletti befogó', true),
('e40b5694-c89a-43f9-8f57-a8673baa9b62', 'f55a443a-4009-a1f5-3929-cc6ae1b9c128', 4, 'Melletti befogó / szemközti befogó', false),
('09d9284b-d56b-0b9d-1abe-24f553b4090f', '15d72a69-9343-d815-59c0-3a8c55d80669', 1, 'Az α szöghöz tartozó pont x koordinátája', false),
('10637e83-16f9-9aa2-4122-91385bb1f7f0', '15d72a69-9343-d815-59c0-3a8c55d80669', 2, 'Az α szöghöz tartozó pont távolsága az origótól', false),
('456fe5e0-fa45-892f-5538-bf1b3fc13c81', '15d72a69-9343-d815-59c0-3a8c55d80669', 3, 'Az y/x hányados', false),
('db3c8700-4efc-bf0e-9ea4-d96c93c970aa', '15d72a69-9343-d815-59c0-3a8c55d80669', 4, 'Az α szöghöz tartozó pont y koordinátája', true),
('f24a42fa-0e80-2f58-d9eb-de4070c63b61', '414a6149-07e4-296d-288c-5b80402401a1', 1, 'Az x/y hányados', false),
('78f560f9-5eb5-0b1a-49c6-fc2d0c56fcd9', '414a6149-07e4-296d-288c-5b80402401a1', 2, 'Az α szöghöz tartozó pont x koordinátája', true),
('9d9a790b-f94e-2b60-4f37-58837d69108a', '414a6149-07e4-296d-288c-5b80402401a1', 3, 'Az α szöghöz tartozó pont y koordinátája', false),
('0c24db18-b325-3b03-1598-9e18d2a28ee7', '414a6149-07e4-296d-288c-5b80402401a1', 4, 'Az α szöghöz tartozó pont távolsága az origótól', false),
('79308e27-0228-4ff0-2a71-9933378e8252', '4fa16963-218c-30dc-b4eb-c1d344208ac7', 1, 'π/2', false),
('7bf6072c-3232-fa8a-fb19-973298519504', '4fa16963-218c-30dc-b4eb-c1d344208ac7', 2, '180', false),
('10155306-bfe7-3548-3fc5-dc5bc94b8cc9', '4fa16963-218c-30dc-b4eb-c1d344208ac7', 3, 'π', true),
('8507d53e-1938-f7eb-f2c1-7e6703123e14', '4fa16963-218c-30dc-b4eb-c1d344208ac7', 4, '2π', false),
('fe2feb5f-4081-ebf4-f7bb-10667c292318', '3e9c10ae-a289-1f1c-cec0-f126cdeb213f', 1, '90°', false),
('7481d99f-35b2-6ec5-faf6-0c64e5172549', '3e9c10ae-a289-1f1c-cec0-f126cdeb213f', 2, '180°', false),
('aace62b0-ce44-9161-7061-486ae65061c7', '3e9c10ae-a289-1f1c-cec0-f126cdeb213f', 3, '3,14°', false),
('ebaf5c93-0032-248b-32b1-0a57cb2a568e', '3e9c10ae-a289-1f1c-cec0-f126cdeb213f', 4, '57,3°', true),
('4cd3705e-ccc4-4cd9-13ec-faa52ec25197', '10d65f1c-4e66-de30-8d2b-b071bfe5948d', 1, '√2/2', false),
('552ca67d-2e28-b8ec-f8f8-fe76b7328163', '10d65f1c-4e66-de30-8d2b-b071bfe5948d', 2, '1', false),
('7511894d-0109-ecb8-db95-ee98c30046d5', '10d65f1c-4e66-de30-8d2b-b071bfe5948d', 3, '1/2', true),
('1fa3198d-194f-d5bb-e062-c1dfb79dc929', '10d65f1c-4e66-de30-8d2b-b071bfe5948d', 4, '√3/2', false),
('f5520f4e-a282-c155-7da4-7a9be5c88e09', '4b747943-bbe7-8f58-372c-12200b5e6fd1', 1, '0', false),
('f6686a92-8420-fb91-c865-c2793c2d5f76', '4b747943-bbe7-8f58-372c-12200b5e6fd1', 2, '1/2', true),
('9f6c66c6-25b0-1317-5fd7-4f5b4456cced', '4b747943-bbe7-8f58-372c-12200b5e6fd1', 3, '√3/2', false),
('584e4e4e-6b15-7d59-0509-190579377c3e', '4b747943-bbe7-8f58-372c-12200b5e6fd1', 4, '√2/2', false),
('68eef138-3ad5-992e-b8e6-2ae9a31da9ea', '41b48185-d6a4-f00a-588a-31ef10d70aff', 1, '√3/2', false),
('0f5105e3-28af-42a5-d834-8d6bc0cfcc36', '41b48185-d6a4-f00a-588a-31ef10d70aff', 2, '1', false),
('58cbdeb3-b236-2091-8ee8-644ac5a15833', '41b48185-d6a4-f00a-588a-31ef10d70aff', 3, '√2/2', true),
('e4013156-753e-8fa5-6035-9327553f0c9e', '41b48185-d6a4-f00a-588a-31ef10d70aff', 4, '1/2', false),
('14c13ffd-887c-33f1-f450-9971558ade74', '1d243b30-1334-8dc8-0327-22020223c6c0', 1, '1/2', false),
('4da3dbcf-fe63-d60c-7469-ce3e101444e3', '1d243b30-1334-8dc8-0327-22020223c6c0', 2, '√2/2', false),
('25d994e2-4783-c6e1-d8c3-cf096ba9ceab', '1d243b30-1334-8dc8-0327-22020223c6c0', 3, '√3/3', false),
('12345e6c-e057-c301-f481-e6e04a612737', '1d243b30-1334-8dc8-0327-22020223c6c0', 4, '√3/2', true),
('1c188a91-f954-2f63-ec69-7c8db25b6eff', 'fdca49bd-d06c-93da-c510-c7a20d1fb2dc', 1, '√3/3', false),
('5fe33eea-26de-6edc-6c4b-460cc2e13fd4', 'fdca49bd-d06c-93da-c510-c7a20d1fb2dc', 2, '1', true),
('a4bf53a0-9964-4136-dcc3-f57ef0846257', 'fdca49bd-d06c-93da-c510-c7a20d1fb2dc', 3, '0', false),
('13e0a399-d198-96c8-8dcd-f2e8f1a5a623', 'fdca49bd-d06c-93da-c510-c7a20d1fb2dc', 4, '√3', false),
('6bafba68-48e4-1327-98d9-d690176ddd47', 'da92f240-3258-fcfd-8143-1b45b3c5122c', 1, '√3/3', false),
('3ca4335e-63ff-8ff4-7b4e-c76d750e08cd', 'da92f240-3258-fcfd-8143-1b45b3c5122c', 2, '1', false),
('b996bf0d-b534-1c50-7ff3-83a2dc94b775', 'da92f240-3258-fcfd-8143-1b45b3c5122c', 3, '1/2', false),
('ef112ba9-371e-d609-f2d8-219fdac0357f', 'da92f240-3258-fcfd-8143-1b45b3c5122c', 4, '√3', true),
('17b76099-ce3a-a969-8ab6-f57a911cca12', '748e3b7b-e2be-b053-f5ef-bbf016f2af22', 1, 'sin α + cos α = 1', false),
('565b3999-a11b-3f05-8ba7-9fb54fb4e65b', '748e3b7b-e2be-b053-f5ef-bbf016f2af22', 2, 'sin² α − cos² α = 1', false),
('213679c6-41f4-7b41-c5d8-cb2ef3415953', '748e3b7b-e2be-b053-f5ef-bbf016f2af22', 3, 'tg² α + ctg² α = 1', false),
('db3c39d0-3462-cb50-c52b-14a62b6927d8', '748e3b7b-e2be-b053-f5ef-bbf016f2af22', 4, 'sin² α + cos² α = 1', true),
('a4b88427-880b-15e7-cc45-1313475a7c22', '4a985524-ee80-284e-8049-3dea4cd57afd', 1, 'A tg α = sin α / cos α definícióból, mindkét oldal négyzetre emelésével', false),
('2b49403a-b15d-1c15-a22a-fc21fe0fa2e3', '4a985524-ee80-284e-8049-3dea4cd57afd', 2, 'A sin 2α = 2 sin α cos α képletből, α = 0-t helyettesítve', false),
('06491c3e-68a0-52d4-82e6-f37b3d9e394c', '4a985524-ee80-284e-8049-3dea4cd57afd', 3, 'Az egységkör P(cos α; sin α) pontja eleget tesz az x² + y² = 1 egyenletnek (Pitagorasz-tétel az origóval alkotott derékszögű háromszögben)', true),
('9e04e205-46c7-818e-3e91-bddbe9f7b8cc', '4a985524-ee80-284e-8049-3dea4cd57afd', 4, 'A P(cos α; sin α) pont eleget tesz az x + y = 1 egyenletnek', false),
('d19e70f3-11f3-ca7e-6834-5bb85fff4d0f', '2378ae4c-5940-4d29-241b-48f22844e11f', 1, '1 / cos α', false),
('6991ff7e-6be5-2110-fea9-a54838f2fb10', '2378ae4c-5940-4d29-241b-48f22844e11f', 2, 'cos² α', false),
('74f525c2-29aa-f7b0-b8b3-2bb736ebe7b8', '2378ae4c-5940-4d29-241b-48f22844e11f', 3, '1 / cos² α', true),
('bd5350f0-398d-d768-c61a-1280768fc54d', '2378ae4c-5940-4d29-241b-48f22844e11f', 4, '1 / sin² α', false),
('ba3a5b1e-50c9-ead3-223d-e653a58f840f', 'a306a5b3-1b91-f9e7-418f-1cb8be40454f', 1, '−cos α', false),
('2dc094f1-c06e-4723-700e-9fc2418c595c', 'a306a5b3-1b91-f9e7-418f-1cb8be40454f', 2, '−sin α', false),
('50036bcd-6aff-fbd0-5982-68e82d8ec138', 'a306a5b3-1b91-f9e7-418f-1cb8be40454f', 3, 'cos α', true),
('0824636c-4417-3d7d-edc0-cf2308c59a5d', 'a306a5b3-1b91-f9e7-418f-1cb8be40454f', 4, 'sin α', false),
('bc60b19d-1d36-b8b6-88cf-587b296dd934', 'cf4eeb19-9128-34e0-2066-f3386a1bcd70', 1, '−cos α', false),
('24dd7b18-a967-3167-acda-39e6217e65c2', 'cf4eeb19-9128-34e0-2066-f3386a1bcd70', 2, 'sin α', true),
('448ff749-3118-3373-e250-716ab0df4c0f', 'cf4eeb19-9128-34e0-2066-f3386a1bcd70', 3, '−sin α', false),
('0b71ccb8-578b-0b82-de8e-559ec5f581a1', 'cf4eeb19-9128-34e0-2066-f3386a1bcd70', 4, 'cos α', false),
('25346213-223d-6f53-5f9f-87b01f1cb656', 'ef609d22-04e3-fee3-ac38-0c09282d427b', 1, '−cos α', true),
('18300389-f67d-6be7-eef0-e3220122f37b', 'ef609d22-04e3-fee3-ac38-0c09282d427b', 2, 'cos α', false),
('48ea38f8-3a38-57c3-a6f9-910953b93ab6', 'ef609d22-04e3-fee3-ac38-0c09282d427b', 3, 'sin α', false),
('dc77ed58-d92d-bbc6-3e75-03f658b7580b', 'ef609d22-04e3-fee3-ac38-0c09282d427b', 4, '−sin α', false),
('31685bb0-71e6-4bc8-7210-33832954e866', 'fac06958-1365-fb08-7531-19b1e59e8f86', 1, 'cos α', false),
('82e55d82-95e6-0b03-0899-09a6ce5011b7', 'fac06958-1365-fb08-7531-19b1e59e8f86', 2, '−cos α', false),
('9305a64f-59a1-a772-fd01-711259658c79', 'fac06958-1365-fb08-7531-19b1e59e8f86', 3, '−sin α', true),
('2d999a8d-a84e-ecb3-e6d0-eed4d4f534e9', 'fac06958-1365-fb08-7531-19b1e59e8f86', 4, 'sin α', false),
('ebaefc28-ab96-6cf0-c935-45b2e10feb5c', '57d4f713-c4c5-33c3-c1f3-0376b8335a07', 1, 'sin α', false),
('804b6590-0b1e-2d6b-3aa0-0db01c2f40a2', '57d4f713-c4c5-33c3-c1f3-0376b8335a07', 2, '−sin α', false),
('67296b6d-4c95-85a9-c8d9-f2082903180e', '57d4f713-c4c5-33c3-c1f3-0376b8335a07', 3, 'cos α', true),
('c6009ef3-ce12-ff9e-0dbf-180c73a50aba', '57d4f713-c4c5-33c3-c1f3-0376b8335a07', 4, '−cos α', false),
('e3f9c104-344e-1d11-8a46-d1624514d8a5', '21b1981a-d830-ed40-2328-b4d8f08bf061', 1, '−sin α', true),
('188fd366-972d-debb-93c4-1d9533736f00', '21b1981a-d830-ed40-2328-b4d8f08bf061', 2, 'sin α', false),
('cf41488f-7b9c-bb6e-7163-bf334bb0a2d8', '21b1981a-d830-ed40-2328-b4d8f08bf061', 3, 'cos α', false),
('c8a4fd8e-06b0-eb91-818a-ec784af6b0db', '21b1981a-d830-ed40-2328-b4d8f08bf061', 4, '−cos α', false),
('616484e7-f82d-edc0-57ce-925cbfc81bbf', '1666ffab-d03c-6e2c-cbc2-fdaa611733da', 1, 'cos α cos β − sin α sin β', false),
('a1f73b00-4fec-e916-c5c9-4013b2e13430', '1666ffab-d03c-6e2c-cbc2-fdaa611733da', 2, 'sin α cos β + cos α sin β', true),
('2a145ca7-4722-032e-85bb-b7f7ecb7994a', '1666ffab-d03c-6e2c-cbc2-fdaa611733da', 3, 'sin α cos β − cos α sin β', false),
('ebd8828e-63f5-ca3a-35c6-c4023c24ad06', '1666ffab-d03c-6e2c-cbc2-fdaa611733da', 4, 'sin α sin β + cos α cos β', false),
('75e1df96-d163-f6d7-d96d-0cc9ced988b6', 'bdbc51c8-6027-0d2d-b078-c4c851dc72a7', 1, 'sin α sin β − cos α cos β', false),
('428e0743-0d90-7d83-c26a-abc0adf66169', 'bdbc51c8-6027-0d2d-b078-c4c851dc72a7', 2, 'sin α cos β − cos α sin β', true),
('252c977b-23b6-0242-dea0-f989f3f5cacd', 'bdbc51c8-6027-0d2d-b078-c4c851dc72a7', 3, 'sin α cos β + cos α sin β', false),
('5a5902c4-ab3b-a36a-8ad3-9d3f16665b4f', 'bdbc51c8-6027-0d2d-b078-c4c851dc72a7', 4, 'cos α cos β + sin α sin β', false),
('0bce2bd1-a657-efcd-f76f-393164ed7004', '985bd68b-17ff-9e3a-8426-3d58f6de3b80', 1, 'cos α cos β − sin α sin β', true),
('654ed87d-d9ec-0239-9997-e3843b83fa0c', '985bd68b-17ff-9e3a-8426-3d58f6de3b80', 2, 'cos α cos β + sin α sin β', false),
('4a538170-4b06-fd3e-05f4-0c7eb5ce9024', '985bd68b-17ff-9e3a-8426-3d58f6de3b80', 3, 'sin α cos β + cos α sin β', false),
('85c6e1d3-3d25-a4ae-6dbc-d7aaa8ff431a', '985bd68b-17ff-9e3a-8426-3d58f6de3b80', 4, 'sin α cos β − cos α sin β', false),
('e757aebe-148e-ab2c-54a1-c5242d017ffc', 'e9797794-68b6-748a-501d-8e9bcad67bff', 1, 'sin α cos β − cos α sin β', false),
('f4a64443-ca03-467b-d33f-13e73336f1d7', 'e9797794-68b6-748a-501d-8e9bcad67bff', 2, 'sin α cos β + cos α sin β', false),
('52565a04-b1bc-f104-9795-e165fb53821a', 'e9797794-68b6-748a-501d-8e9bcad67bff', 3, 'cos α cos β + sin α sin β', true),
('7000e518-8ed2-b8c6-f2c3-e2f4191a3056', 'e9797794-68b6-748a-501d-8e9bcad67bff', 4, 'cos α cos β − sin α sin β', false),
('f0a1ea19-1766-5f32-56c9-662cbfebbe64', 'ded43d5e-2bd0-9696-2c8d-d7ab8694df03', 1, '(tg α + tg β) / (1 + tg α · tg β)', false),
('63fb18e6-55cb-da4b-b667-f1cb9da8ecdc', 'ded43d5e-2bd0-9696-2c8d-d7ab8694df03', 2, '(tg α − tg β) / (1 + tg α · tg β)', false),
('65ab8a41-d24e-ca62-805e-6cad99a7264a', 'ded43d5e-2bd0-9696-2c8d-d7ab8694df03', 3, 'tg α + tg β', false),
('3bddfe37-38c8-7e4b-44f6-aae2cb42f786', 'ded43d5e-2bd0-9696-2c8d-d7ab8694df03', 4, '(tg α + tg β) / (1 − tg α · tg β)', true),
('9dd98150-244b-d5da-f82e-242e3f89db30', 'f8785b10-7dd3-4e9b-7435-9080a38bfb0d', 1, 'sin² α − cos² α', false),
('0d5817d1-97c9-559c-1120-6dbb381ed5a9', 'f8785b10-7dd3-4e9b-7435-9080a38bfb0d', 2, '2 sin α', false),
('8aa9a3f0-3e5c-eac9-c3e7-e1c7ec843628', 'f8785b10-7dd3-4e9b-7435-9080a38bfb0d', 3, 'sin α + cos α', false),
('664b8871-9100-24af-4d19-f799b97fdfd9', 'f8785b10-7dd3-4e9b-7435-9080a38bfb0d', 4, '2 sin α cos α', true),
('1847c5e0-f74d-c5d1-418b-39fc6811ed03', '68acb155-98a0-9c35-6ccf-71898ac88f34', 1, 'cos² α − sin² α', true),
('0fe8c52f-1d86-ff7e-1b43-6b2c0121675a', '68acb155-98a0-9c35-6ccf-71898ac88f34', 2, 'sin² α − cos² α', false),
('b063edd4-b2aa-54de-da51-2255137acfa8', '68acb155-98a0-9c35-6ccf-71898ac88f34', 3, '2 cos α − 1', false),
('e646bc91-cbc8-5631-6804-fcda6d97ab70', '68acb155-98a0-9c35-6ccf-71898ac88f34', 4, '1 + 2 sin² α', false),
('865e10dc-500e-bbb6-7541-9368d972c0d8', 'f7e38483-5922-5da8-2436-dab2a3a90fcf', 1, '2 cos² α − 1', true),
('0ba218de-246c-7e37-fb25-d9f531211fe8', 'f7e38483-5922-5da8-2436-dab2a3a90fcf', 2, '1 − 2 cos² α', false),
('8aa0f4b3-f782-1a47-4a6e-12c545e52ac1', 'f7e38483-5922-5da8-2436-dab2a3a90fcf', 3, '2 cos α − 1', false),
('387c187d-7a23-d6c7-60f8-cc4c73e4bd3b', 'f7e38483-5922-5da8-2436-dab2a3a90fcf', 4, 'cos² α + 1', false),
('cf575ca8-b725-e9e7-325c-88ed91969900', '7815f55a-3555-fd0d-fa4b-b3b7c15e172b', 1, '(1 − cos 2α) / 2', true),
('4e96a579-7f84-ddf5-d02e-9c9847a77db5', '7815f55a-3555-fd0d-fa4b-b3b7c15e172b', 2, '(1 + cos 2α) / 2', false),
('feb9b825-d8e3-1f43-d8fd-64baf5387ad0', '7815f55a-3555-fd0d-fa4b-b3b7c15e172b', 3, '1 − cos 2α', false),
('91a4016b-4895-37e8-e01c-8ba3ab20d36a', '7815f55a-3555-fd0d-fa4b-b3b7c15e172b', 4, '(1 − cos α) / 2', false),
('3373a015-20dc-cc7e-f4f8-50b9ab6e830a', '810e5ee4-f6cd-675f-ab79-8b7308bbda2c', 1, '(1 + cos 2α) / 2', true),
('5b956eba-3241-dcd2-9498-67158ebc3851', '810e5ee4-f6cd-675f-ab79-8b7308bbda2c', 2, '(1 − cos 2α) / 2', false),
('6dc3bd72-4d3b-20fb-f3a2-31f85a9e9edb', '810e5ee4-f6cd-675f-ab79-8b7308bbda2c', 3, '1 + cos 2α', false),
('ff1b5fc7-9df1-b8ba-4a2b-b32847db7211', '810e5ee4-f6cd-675f-ab79-8b7308bbda2c', 4, '(1 + cos α) / 2', false),
('6c24a6f8-8b7c-61c7-3962-4a25ca1d82f3', '2355af6a-fc4c-4ea8-0048-73bb595bdccc', 1, '2 sin((α + β)/2) cos((α − β)/2)', true),
('1530f322-26d4-1d95-83d8-6079affad62e', '2355af6a-fc4c-4ea8-0048-73bb595bdccc', 2, '2 sin((α − β)/2) cos((α + β)/2)', false),
('2c842bf5-eac1-b53a-1be4-f4598df0a011', '2355af6a-fc4c-4ea8-0048-73bb595bdccc', 3, '2 cos((α + β)/2) cos((α − β)/2)', false),
('b635b7e0-0d17-65ab-83fc-aebbb9e2bd02', '2355af6a-fc4c-4ea8-0048-73bb595bdccc', 4, 'sin((α + β)/2) cos((α − β)/2)', false),
('7c433d35-b072-3435-3611-e43ef0e4bc0b', 'd97b9aef-eeea-b479-a91d-18477d5698b5', 1, 'cos((α + β)/2) cos((α − β)/2)', false),
('2185f9e0-1013-5e89-b438-22b505efb2fc', 'd97b9aef-eeea-b479-a91d-18477d5698b5', 2, '2 cos((α + β)/2) cos((α − β)/2)', true),
('1f326bd8-8bab-b36f-b783-564acf264b2e', 'd97b9aef-eeea-b479-a91d-18477d5698b5', 3, '2 sin((α + β)/2) sin((α − β)/2)', false),
('99c99849-12bf-c6f7-4f7c-674f6ca3c109', 'd97b9aef-eeea-b479-a91d-18477d5698b5', 4, '2 cos((α + β)/2) sin((α − β)/2)', false),
('e6e11269-f662-c1e2-5292-871ac7f97021', '117f692d-2cff-300e-6d7f-32bef8cf2859', 1, 'A cos(α + β) összegzési képletben β = α-t helyettesítünk: sin 2α = cos α cos α − sin α sin α', false),
('9dbc08a3-f807-530c-0418-c46aa39ec5a5', '117f692d-2cff-300e-6d7f-32bef8cf2859', 2, 'A sin(α − β) összegzési képletben β = α-t helyettesítünk: sin 2α = sin α cos α − cos α sin α', false),
('bad41b5e-12b6-ec49-bfd6-d27937d5491d', '117f692d-2cff-300e-6d7f-32bef8cf2859', 3, 'A sin² α + cos² α = 1 azonosságból négyzetgyökvonással', false),
('03bc2051-2710-6d00-d666-11c6cbaf34df', '117f692d-2cff-300e-6d7f-32bef8cf2859', 4, 'A sin(α + β) összegzési képletben β = α-t helyettesítünk: sin 2α = sin α cos α + cos α sin α', true),
('f77bda96-fef0-e9a4-2828-e8c7635609f2', '7dddcf80-e2c0-1a42-0b83-efe41cddd226', 1, 'a · sin α = b · sin β = c · sin γ', false),
('a6a53088-ef4a-5f8f-296a-18202593a5e0', '7dddcf80-e2c0-1a42-0b83-efe41cddd226', 2, 'a / sin α = b / sin β = c / sin γ = R', false),
('f28497cf-d42c-9f41-abcd-442ce0b1eab3', '7dddcf80-e2c0-1a42-0b83-efe41cddd226', 3, 'a / sin α = b / sin β = c / sin γ = 2R', true),
('398e5a1b-0011-d1f1-c39b-8e96d339232c', '7dddcf80-e2c0-1a42-0b83-efe41cddd226', 4, 'a / cos α = b / cos β = c / cos γ = 2R', false),
('d36df68a-ae2b-6b3c-45e1-cb07f217101f', '44a140ad-2849-8652-5010-6dd78e35673a', 1, 'a² = b² + c² + 2bc · cos α', false),
('583946bd-ecd7-ad69-433c-b621589d91af', '44a140ad-2849-8652-5010-6dd78e35673a', 2, 'a² = b² + c² − bc · cos α', false),
('c1e6f033-d192-577f-192f-68f3cb6ccdd8', '44a140ad-2849-8652-5010-6dd78e35673a', 3, 'a = b + c − 2 · cos α', false),
('dd1570d7-c09d-b039-389e-9ed792977cf7', '44a140ad-2849-8652-5010-6dd78e35673a', 4, 'a² = b² + c² − 2bc · cos α', true),
('42c05fc7-28a4-11c4-14af-2db791d635aa', 'fceb4bf1-eae2-2920-a082-7216978ff52e', 1, 'A háromszög C csúcsból a B oldalra bocsátott magassága alapján: a² = (b sin α)² + (c − b cos α)² = b² + c² − 2bc cos α', true),
('a180c273-6f74-7aee-5721-2e20270407a6', 'fceb4bf1-eae2-2920-a082-7216978ff52e', 2, 'A háromszög magassága alapján: a² = (b sin α)² + (c + b cos α)² = b² + c² + 2bc cos α', false),
('05238abb-4047-9e4b-5de4-f34eb56b0097', 'fceb4bf1-eae2-2920-a082-7216978ff52e', 3, 'A szinusztételből négyzetre emeléssel és összeadással', false),
('149e5b1c-53a5-6dfc-0e1d-fc42028df288', 'fceb4bf1-eae2-2920-a082-7216978ff52e', 4, 'A háromszög területképletéből, a T = ½ · b · c · sin α helyettesítésével', false),
('3e8c8195-8c41-7e73-2c32-e1c7040f08df', 'eb0c7f73-9ebe-1bfa-ce3c-eace4c9e831d', 1, '−1/2', false),
('2d544bf4-5d05-fa44-874c-dc2062e3eaa3', 'eb0c7f73-9ebe-1bfa-ce3c-eace4c9e831d', 2, '1/2', true),
('56e6bd85-3874-ac50-19c1-e1c02ef7c0a8', 'eb0c7f73-9ebe-1bfa-ce3c-eace4c9e831d', 3, '1/7', false),
('eaa9db8e-3abe-cc0b-ab13-e85d24018650', 'eb0c7f73-9ebe-1bfa-ce3c-eace4c9e831d', 4, '11/14', false),
('55558eb8-37fe-fee4-9ea5-bbe81763b288', '160a1700-bc65-a8dd-f983-bc7dc6796e6a', 1, 'T = ½ · a · b · sin γ', true),
('7b42e808-9ff5-1578-dd47-f29ede4b29b1', '160a1700-bc65-a8dd-f983-bc7dc6796e6a', 2, 'T = ½ · a · b · cos γ', false),
('32780d46-4881-be97-cb90-ba38506913c4', '160a1700-bc65-a8dd-f983-bc7dc6796e6a', 3, 'T = a · b · sin γ', false),
('902f8f87-801a-2fcc-51ac-e2e07eff1fbc', '160a1700-bc65-a8dd-f983-bc7dc6796e6a', 4, 'T = ½ · (a + b) · sin γ', false),
('b2a3328d-1fcb-937a-5ab7-220050f59f61', '5fb2de59-8905-895a-8363-48002cfea201', 1, 'T = s · (s − a)(s − b)(s − c)', false),
('ea4e61f3-d7a0-0d9d-2325-b6a438aa5bdb', '5fb2de59-8905-895a-8363-48002cfea201', 2, 'T = √((s − a)(s − b)(s − c))', false),
('a411f00f-37a3-c08d-aa42-f39c8cc80fa6', '5fb2de59-8905-895a-8363-48002cfea201', 3, 'T = √(s(s − a)(s − b)(s − c)), ahol s a kerület fele', true),
('d27ad40b-3e08-f558-f3fc-93e42c41835e', '5fb2de59-8905-895a-8363-48002cfea201', 4, 'T = √(s(s + a)(s + b)(s + c)), ahol s a kerület fele', false),
('4c8ff572-5923-111a-fd96-3c7fa0b54a13', '8d22ea29-dd5d-245c-162e-6263d32b7d11', 1, 'R = abc / (4T)', true),
('14e2a464-af71-3968-28f6-5d0a2efa752a', '8d22ea29-dd5d-245c-162e-6263d32b7d11', 2, 'R = abc / (2T)', false),
('2b42c3b8-2d52-58b8-a322-462904c9c9d4', '8d22ea29-dd5d-245c-162e-6263d32b7d11', 3, 'R = 4T / abc', false),
('77f523e1-ca0f-e3ea-e1b0-c46e5d1a3051', '8d22ea29-dd5d-245c-162e-6263d32b7d11', 4, 'R = T / s', false),
('705b55b3-adb8-f47b-8dda-0c44c6f02361', '10d9838e-8f83-0e0a-54d5-24a0650eaf50', 1, 'r = 2T / s', false),
('a3681031-db20-92b2-ff17-70fa576e58bc', '10d9838e-8f83-0e0a-54d5-24a0650eaf50', 2, 'r = s / T', false),
('eaa80ef9-8f95-24b9-1f27-57efac8a8a8d', '10d9838e-8f83-0e0a-54d5-24a0650eaf50', 3, 'r = T / s', true),
('ebdd98ff-cad6-00c7-4577-b4e29af8c968', '10d9838e-8f83-0e0a-54d5-24a0650eaf50', 4, 'r = T / R', false),
('f7045bad-f037-30b9-ed40-edb79135f726', '9407eb91-ccef-331b-36d3-16e45e06f3f6', 1, 'x = π/6 vagy x = 7π/6', false),
('8ca7b0cc-12f8-a8ab-2526-8a9844d267c7', '9407eb91-ccef-331b-36d3-16e45e06f3f6', 2, 'x = π/6 vagy x = 5π/6', true),
('1111bdd6-5868-f0c7-c888-0a528c8f3dad', '9407eb91-ccef-331b-36d3-16e45e06f3f6', 3, 'x = π/6', false),
('c7324b18-de5d-cbe4-3f42-21a9b6b94b57', '9407eb91-ccef-331b-36d3-16e45e06f3f6', 4, 'x = π/3 vagy x = 2π/3', false),
('906f0bed-a4b7-1c95-2b94-1ccb4fcbd848', '62ebe3b1-0336-7fd6-1779-dccf8b11efd9', 1, 'x = π/3 vagy x = 2π/3', false),
('aae9b2ad-9de0-1750-4599-981b0b693aa2', '62ebe3b1-0336-7fd6-1779-dccf8b11efd9', 2, 'x = π/6 vagy x = 11π/6', false),
('6663447f-abef-c595-fbcc-006ea9a2a34c', '62ebe3b1-0336-7fd6-1779-dccf8b11efd9', 3, 'x = π/3', false),
('1c18bc7e-5c09-3df7-0040-8aaa9c825f37', '62ebe3b1-0336-7fd6-1779-dccf8b11efd9', 4, 'x = π/3 vagy x = 5π/3', true),
('d65fa8f7-7a98-6733-8bfc-acd2e01300f3', '8765ed23-eaad-8043-d656-db8f257c8546', 1, 'x = ±α + kπ (k egész)', false),
('ad3c25f6-3b2e-00c4-9f32-246b31187f19', '8765ed23-eaad-8043-d656-db8f257c8546', 2, 'x = α + 2kπ vagy x = π − α + 2kπ (k egész)', true),
('752f10d9-4b55-99b5-935c-10b06ef00fa2', '8765ed23-eaad-8043-d656-db8f257c8546', 3, 'x = α + kπ (k egész)', false),
('af546f8f-4ff7-0205-d45a-8c59283a5e10', '8765ed23-eaad-8043-d656-db8f257c8546', 4, 'x = α + 2kπ vagy x = −α + 2kπ (k egész)', false),
('e41559a0-4a5f-9e59-a750-ce5158dcbaee', 'd45fec43-5e35-ec7a-ebd1-4063484ea5e6', 1, 'x = α + 2kπ vagy x = π − α + 2kπ (k egész)', false),
('6e5e156d-c6c5-d5aa-35cd-bb8dc27c0131', 'd45fec43-5e35-ec7a-ebd1-4063484ea5e6', 2, 'x = α + kπ (k egész)', false),
('3784e292-5768-2d01-e715-d748294c0a76', 'd45fec43-5e35-ec7a-ebd1-4063484ea5e6', 3, 'x = ±α + kπ (k egész)', false),
('c869a80b-5cac-17a6-c8ff-85fc55ca5e6e', 'd45fec43-5e35-ec7a-ebd1-4063484ea5e6', 4, 'x = α + 2kπ vagy x = −α + 2kπ (k egész)', true),
('1a7b7dd4-fac2-aa0c-951c-ce70fd25d1f2', '276105fc-a4cf-817e-541d-0ae731aaeba4', 1, 'x = α + 2kπ vagy x = π − α + 2kπ (k egész)', false),
('4f864cff-bc96-289e-9feb-dddfefe44885', '276105fc-a4cf-817e-541d-0ae731aaeba4', 2, 'x = ±α + kπ (k egész)', false),
('c8614477-ae23-2201-a2a5-a86e6be75e58', '276105fc-a4cf-817e-541d-0ae731aaeba4', 3, 'x = α + kπ (k egész)', true),
('a6ab516a-b909-e685-98a3-f13584130719', '276105fc-a4cf-817e-541d-0ae731aaeba4', 4, 'x = α + 2kπ (k egész)', false),
('6468c271-74fa-6871-3d60-346f25899219', 'f7d26685-5534-bc91-0e9c-d07da1a4d20b', 1, 'x = π/2 vagy x = 3π/2', false),
('771ed20b-305e-f1ff-7c3e-e2fb5f859dbf', 'f7d26685-5534-bc91-0e9c-d07da1a4d20b', 2, 'x = π/4 vagy x = 5π/4', true),
('e3bc9dd9-c567-85ae-af61-663c8ce7e35e', 'f7d26685-5534-bc91-0e9c-d07da1a4d20b', 3, 'x = π/4', false),
('68c914c7-d2b9-2539-ba05-1f0d183ff0e1', 'f7d26685-5534-bc91-0e9c-d07da1a4d20b', 4, 'x = π/4 vagy x = 3π/4', false),
('09fd67e9-82c7-eaff-d812-53324e351dae', 'bcf281d2-f959-1409-a546-59cd816cf5a5', 1, 'x = π/6 vagy x = 5π/6', false),
('60bc23d6-bded-7f20-6d9c-c520b886ca27', 'bcf281d2-f959-1409-a546-59cd816cf5a5', 2, 'x = π/2 vagy x = 3π/2', false),
('4850c122-10d9-3e19-e08a-ef6481715539', 'bcf281d2-f959-1409-a546-59cd816cf5a5', 3, 'x = π/2 vagy x = 7π/6 vagy x = 11π/6', true),
('fcf246e3-f2b8-a896-3b2f-91752ea37615', 'bcf281d2-f959-1409-a546-59cd816cf5a5', 4, 'x = π/2', false),
('cb3ffd3f-02a4-e6d3-0f34-84b605946428', '8aa3ee53-8432-4dad-3516-576596fbea99', 1, '3π', false),
('cb18d57f-d6e2-bb66-1946-dd9eeca97a24', '8aa3ee53-8432-4dad-3516-576596fbea99', 2, '2π/3', true),
('6b12a9a0-5353-c8f0-27a4-16598c8c462e', '8aa3ee53-8432-4dad-3516-576596fbea99', 3, '6π', false),
('ce6c35d6-5b83-c4ae-3fc4-2b2c194b241b', '8aa3ee53-8432-4dad-3516-576596fbea99', 4, 'π/3', false),
('2d471bb1-dc8e-d135-71dc-0365a833438a', '703804e4-b484-9be7-012e-e29cb09939b8', 1, '[−1; 1]', false),
('3626c65c-5926-2296-68ec-5ca1c5e62cc3', '703804e4-b484-9be7-012e-e29cb09939b8', 2, '[−1; 3]', true),
('ee3a531d-f257-b135-d889-eb3c6227b223', '703804e4-b484-9be7-012e-e29cb09939b8', 3, '[−2; 2]', false),
('9fdaa28a-81b6-4f70-8343-25d42695610f', '703804e4-b484-9be7-012e-e29cb09939b8', 4, '[0; 2]', false),
('561347fd-9b65-29fd-c214-47ff662bb4a2', 'eb5175d5-017c-d28f-8377-7e4f40987d5d', 1, '(√6 − √2) / 4', true),
('b6d558d3-a9bc-b6af-9c0e-3b35ed896344', 'eb5175d5-017c-d28f-8377-7e4f40987d5d', 2, '(√6 + √2) / 4', false),
('f21c07c8-2dd7-3d20-d2b1-5fc78c49b436', 'eb5175d5-017c-d28f-8377-7e4f40987d5d', 3, '(√3 − 1) / 2', false),
('b634cadf-3ada-b5ae-9d14-b7358c9c8521', 'eb5175d5-017c-d28f-8377-7e4f40987d5d', 4, '(√2 − 1) / 2', false),
('b4266a88-3652-9df3-3170-1630390bd4ae', 'f4772b8d-3ab7-07ec-ba60-df113c9b1f29', 1, '(√6 + √2) / 4', false),
('5410570b-cf57-6513-d84f-d1636c229979', 'f4772b8d-3ab7-07ec-ba60-df113c9b1f29', 2, '(√3 − 1) / 2', false),
('018a6cac-5451-8f0d-0c6d-f33e3a9ba810', 'f4772b8d-3ab7-07ec-ba60-df113c9b1f29', 3, '(√2 − 1) / 4', false),
('41133985-b6c4-9fa2-1bab-becca6367966', 'f4772b8d-3ab7-07ec-ba60-df113c9b1f29', 4, '(√6 − √2) / 4', true),
('41f22939-bb41-669e-bf3c-147821b2e09a', '11e227d2-d730-d776-3345-fed146a9c9c9', 1, 'A derékszögű háromszög oldalaival, ha a szög nagyobb 90°-nál is', false),
('fbf9aa64-bd5b-9301-c8e6-b99ae3a44819', '11e227d2-d730-d776-3345-fed146a9c9c9', 2, 'Csak periodikusan, 0°–90° között', false),
('41c37e76-3e34-7d8e-843d-2db918ab3b37', '11e227d2-d730-d776-3345-fed146a9c9c9', 3, 'Nem értelmezhetők', false),
('d3aad4ce-e8ac-a62f-e171-5788801a66d9', '11e227d2-d730-d776-3345-fed146a9c9c9', 4, 'Az egységkör pontjának koordinátáin keresztül', true),
('092dc9ce-0cd4-6adf-9572-03ef8f311e46', 'b06953bd-4370-fa20-92e3-c81621aa6c7a', 1, 'Az a [−π/2; π/2] intervallumbeli szög, amelynek szinusza az adott érték', true),
('a4361c0a-038b-c862-612a-fc565b942dc6', 'b06953bd-4370-fa20-92e3-c81621aa6c7a', 2, 'Az a [0; π] intervallumbeli szög, amelynek szinusza az adott érték', false),
('01d5d990-a09d-889e-8939-76a89a577380', 'b06953bd-4370-fa20-92e3-c81621aa6c7a', 3, 'Az a szög, amelynek koszinusza az adott érték', false),
('f40b6b3c-0e81-e587-8dd2-2642f8b09493', 'b06953bd-4370-fa20-92e3-c81621aa6c7a', 4, 'A szinusz reciproka', false),
('62b34c67-0426-99e6-3731-b8a4734cb41a', '12ada95d-a7b5-d859-667d-56e2a79ba6b1', 1, 'tg 2α = (1 − tg² α) / 2 tg α', false),
('65e55f62-3370-94b7-aba5-50a03ae9ff60', '12ada95d-a7b5-d859-667d-56e2a79ba6b1', 2, 'tg 2α = 2 tg α / (1 − tg² α)', true),
('ea51bd7b-4819-c9db-774c-4d08bf96a2f0', '12ada95d-a7b5-d859-667d-56e2a79ba6b1', 3, 'tg 2α = 2 tg α / (1 + tg² α)', false),
('92306aa3-c488-c29e-2256-47b727d5f158', '12ada95d-a7b5-d859-667d-56e2a79ba6b1', 4, 'tg 2α = 2 tg α', false),
('a84b43e6-9934-cb10-ddaf-90d96898a66b', 'f62aa900-69e4-bd64-3418-4ff7dc618d6e', 1, '[π; 2π]', false),
('731101e8-f563-6d5e-ee1b-46c06d77f9ef', 'f62aa900-69e4-bd64-3418-4ff7dc618d6e', 2, '[0; π]', true),
('fdac03a8-d642-8e87-2c01-fd20775b2fef', 'f62aa900-69e4-bd64-3418-4ff7dc618d6e', 3, '[0; π/2]', false),
('d00d602d-31f1-d8c2-4b41-e0bd17d5233b', 'f62aa900-69e4-bd64-3418-4ff7dc618d6e', 4, '[−π/2; π/2]', false);
insert into public.oral_topics (slug, name, description, sort_order) values ('sikgeometria', 'Síkgeometria', 'Háromszögek, nevezetes pontok és tételek, négyszögek, kör, hasonlóság, területek, transzformációk.', 8)
on conflict (slug) do update set name = excluded.name, description = excluded.description, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '7042245e-0595-0be6-8d6e-6d6e15f1bad9', id, 'fogalom', 'Mi a háromszög belső szögeinek összege?', null, 'A háromszög belső szögeinek összege a síkban 180°.', 1 from public.oral_topics where slug = 'sikgeometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '560ed8ae-387b-6948-fc95-ece42d8c1f9b', id, 'fogalom', 'Mi a konvex n-szög belső szögeinek összege?', null, 'A sokszög (n − 2) háromszögre bontható egy csúcsból húzott átlókkal.', 2 from public.oral_topics where slug = 'sikgeometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'cc1c1425-fb53-eeb1-f4cf-c151be0d67bf', id, 'fogalom', 'Hány átlója van a konvex n-szögnek?', null, 'Minden csúcsból n − 3 átló indul, és mindegyiket kétszer számoltuk.', 3 from public.oral_topics where slug = 'sikgeometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '7e44eeb8-08f7-665b-05f0-ae8da29a9416', id, 'fogalom', 'Mi a háromszög középvonala?', null, 'A középvonal párhuzamos a harmadik oldallal és annak fele hosszú.', 4 from public.oral_topics where slug = 'sikgeometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '80ac531c-c913-8c6c-3a02-f6d8ece39d31', id, 'tetel', 'Mit mond ki a háromszög középvonalának tétele?', null, 'A hasonlóság (1/2 arányú) alapján a kisebb háromszög hasonló a nagyhoz.', 5 from public.oral_topics where slug = 'sikgeometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'f61431d0-f02c-f46e-e2ca-04e88439d644', id, 'fogalom', 'Mi a háromszög súlyvonala?', null, 'A három súlyvonal egy pontban, a súlypontban metszi egymást.', 6 from public.oral_topics where slug = 'sikgeometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'ee652572-87dd-f7ad-e7ff-056d8556e055', id, 'tetel', 'Milyen arányban osztja a súlypont a súlyvonalat?', null, 'A súlypont a csúcstól a súlyvonal kétharmadánál van.', 7 from public.oral_topics where slug = 'sikgeometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '1ea4aed6-dceb-58aa-7856-be805bf68484', id, 'fogalom', 'Mi a háromszög körülírt körének középpontja?', null, 'A körülírt kör középpontja minden csúcstól egyenlő távolságra van.', 8 from public.oral_topics where slug = 'sikgeometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '77addc45-30b5-31d4-0a3a-42c9f14a0bc6', id, 'fogalom', 'Mi a háromszög beírt körének középpontja?', null, 'A beírt kör középpontja mindhárom oldaltól egyenlő távolságra van.', 9 from public.oral_topics where slug = 'sikgeometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '1f4166e7-35a0-4c87-6225-216e4f0da702', id, 'tetel', 'Mit állít Thalész tétele?', null, 'Ha egy háromszög egyik oldala átmérő, a szemközti szög derékszög.', 10 from public.oral_topics where slug = 'sikgeometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '64069c10-008c-37f9-12c8-43b32d5eb169', id, 'bizonyitas', 'Hogyan bizonyítjuk Thalész tételét?', null, 'A középpont összekötésekor két egyenlő szárú háromszög keletkezik, mert a sugarak egyenlők. Szögeik összegéből adódik, hogy α + β = 90°.', 11 from public.oral_topics where slug = 'sikgeometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'a2565c6f-17b8-4036-692b-89311a5aa228', id, 'tetel', 'Mit állít a kerületi és középponti szögek tétele?', null, 'Egy ívhez tartozó kerületi szögek mind egyenlők, a középponti szög ezek kétszerese.', 12 from public.oral_topics where slug = 'sikgeometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'f6d58fd2-b597-1b0c-170e-689a232e42b3', id, 'tetel', 'Mit állít a húrnégyszögek tétele?', null, 'A húrnégyszög köré kör írható.', 13 from public.oral_topics where slug = 'sikgeometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '4a2edd07-e3a6-8d14-37f2-d1bdaef5ed68', id, 'tetel', 'Mit állít az érintőnégyszögek tétele?', null, 'Az érintőnégyszögbe kör írható, és a + c = b + d.', 14 from public.oral_topics where slug = 'sikgeometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '2d8ded7e-6d10-8f3c-cd53-e1ef6c624df3', id, 'tetel', 'Mit mond ki a Pitagorasz-tétel?', null, 'a² + b² = c².', 15 from public.oral_topics where slug = 'sikgeometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'eed683c6-5d08-d133-2920-3e410217e906', id, 'bizonyitas', 'Hogyan bizonyítható a Pitagorasz-tétel területek összehasonlításával?', null, 'Az (a + b)² kifejtése: a² + 2ab + b², és a négy háromszög területe 2ab, ezért a² + b² = c².', 16 from public.oral_topics where slug = 'sikgeometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '0478673c-557f-d8b0-89f8-ad31e229789e', id, 'tetel', 'Mit mond ki a magasságtétel derékszögű háromszögben?', null, 'Ha p = 4 és q = 9, akkor m = 6.', 17 from public.oral_topics where slug = 'sikgeometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '14789945-c88c-677a-1f2b-43474c4f7810', id, 'tetel', 'Mit mond ki a befogótétel derékszögű háromszögben?', null, 'A befogótétel a hasonló háromszögek aránypárjából adódik.', 18 from public.oral_topics where slug = 'sikgeometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '3a08a9f7-dcd4-3a09-9238-99cffafb6d0f', id, 'tetel', 'Mit mond ki a szögfelezőtétel?', null, 'Ha a szögfelező az a oldalt x és y részre osztja, akkor x : y = c : b.', 19 from public.oral_topics where slug = 'sikgeometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'b073d0ee-017d-e3c6-f59f-6f388d024ff0', id, 'tetel', 'Mit mond ki a hasonló síkidomok területére vonatkozó tétel?', null, 'Ha a hasonlóság aránya λ, a területek aránya λ².', 20 from public.oral_topics where slug = 'sikgeometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'd260dd64-4ba6-dcb2-2e09-01c8430a4518', id, 'fogalom', 'Mikor hasonló két háromszög?', null, 'Elég két szög egyenlősége, mert a harmadik szög ebből következik.', 21 from public.oral_topics where slug = 'sikgeometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '8953b465-c5cb-5793-52bf-cf4b1a08b22e', id, 'keplet', 'Mi a háromszög területe alap és magasság alapján?', null, 'A magasság a háromszög egy oldalához tartozó merőleges távolság a szemközti csúcstól.', 22 from public.oral_topics where slug = 'sikgeometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '2a5aef83-e256-03c1-5ddd-b946ecdcf206', id, 'keplet', 'Mi a trapéz területe?', null, 'Az a és c az alapok, m a magasság.', 23 from public.oral_topics where slug = 'sikgeometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'f4323076-c2b4-cbc3-6260-188b3de2a9b3', id, 'keplet', 'Mi a paralelogramma területe?', null, 'A paralelogramma egy oldal és a hozzá tartozó magasság szorzata.', 24 from public.oral_topics where slug = 'sikgeometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '54425780-3847-e4eb-d2e4-00073dbda0ea', id, 'keplet', 'Mi a deltoid és a rombusz területe az átlókból?', null, 'A deltoid átlói merőlegesek, a terület az átlók szorzatának fele.', 25 from public.oral_topics where slug = 'sikgeometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '32a60134-2c5d-1152-2c55-bf97f1ded41e', id, 'keplet', 'Mi a szabályos háromszög területe a oldal esetén?', null, 'm = a√3/2, T = a · m / 2 = a²√3/4.', 26 from public.oral_topics where slug = 'sikgeometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '1677eb6e-6564-6b67-398b-450ba606be2b', id, 'keplet', 'Mennyi a szabályos hatszög egy belső szöge?', null, '(6 − 2) · 180° / 6 = 120°.', 27 from public.oral_topics where slug = 'sikgeometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '62ce52db-82c3-caf0-d630-62b33cc088fa', id, 'keplet', 'Mi a szabályos hatszög területe a oldal esetén?', null, 'A szabályos hatszög hat egybevágó szabályos háromszögre bontható.', 28 from public.oral_topics where slug = 'sikgeometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'e1379e7b-3031-3b66-59db-3205048923ce', id, 'keplet', 'Mi a kör kerülete és területe?', null, 'A kör kerülete az átmérő π-szerese.', 29 from public.oral_topics where slug = 'sikgeometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'd2f671ab-9b8a-2caa-25ad-580f318f8a18', id, 'keplet', 'Mi a körív hossza r sugár és α radián középponti szög esetén?', null, 'Egy radián középponti szöghöz r hosszúságú ív tartozik.', 30 from public.oral_topics where slug = 'sikgeometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '28ce5f6f-e3ae-38ba-4969-7a391e207565', id, 'keplet', 'Mi a körcikk területe r sugár és α radián középponti szög esetén?', null, 'A teljes kör területének α/(2π)-ed része.', 31 from public.oral_topics where slug = 'sikgeometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'bda5ea40-7f33-f28b-5d1e-be85d35e7d76', id, 'keplet', 'Mi a területe egy 6 cm sugarú, 60°-os középponti szögű körcikknek?', null, 'T = r² · α / 2 = 36 · (π/3) / 2 = 6π.', 32 from public.oral_topics where slug = 'sikgeometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '8005432b-1862-6d84-10ca-07733e5dbaa5', id, 'keplet', 'Mi a körszelet területe, ha α a középponti szög (radián)?', null, 'A körszelet területe = körcikk − egyenlő szárú háromszög.', 33 from public.oral_topics where slug = 'sikgeometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'fb199761-f6fc-a8dd-daf5-412280032195', id, 'tetel', 'Mit mond ki a hatványtétel (metsző szelők tétele) a körhöz?', null, 'A szorzat független a szelő irányától.', 34 from public.oral_topics where slug = 'sikgeometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '4f962a28-22f0-79da-fea5-7e3b2424259c', id, 'tetel', 'Mit mond ki az érintő-szelő tétel?', null, 'A hatványtétel speciális esete, amikor az egyik szelő érintő.', 35 from public.oral_topics where slug = 'sikgeometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '26678738-d63f-6192-353d-c5a2a3b7a0e2', id, 'tetel', 'Mit mond ki Ceva tétele?', null, 'Ceva tétele a három csúcsból induló szakaszok egyvonalúságának szükséges és elégséges feltétele.', 36 from public.oral_topics where slug = 'sikgeometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'da1e5d74-7f35-0721-c2a7-cef81632eedd', id, 'fogalom', 'Mi a magasságpont?', null, 'Hegyesszögű háromszögben a háromszög belsejében van.', 37 from public.oral_topics where slug = 'sikgeometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '90e7fa79-0f7e-4827-5514-6d41e5c6791d', id, 'tetel', 'Mit állít az Euler-egyenes tétele?', null, 'Az Euler-egyenesen a súlypont a magasságpont és a körülírt kör középpontja közti szakaszt 2 : 1 arányban osztja.', 38 from public.oral_topics where slug = 'sikgeometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '2b57a61b-d94f-ce57-1b05-1003e311def4', id, 'fogalom', 'Mit nevezünk egybevágósági transzformációnak?', null, 'Egybevágósági transzformáció: eltolás, forgatás, tengelyes és középpontos tükrözés, valamint ezek összetételei.', 39 from public.oral_topics where slug = 'sikgeometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'ca0c1ba6-ee6e-3587-258a-92583ba623c7', id, 'fogalom', 'Mit nevezünk hasonlósági transzformációnak (középpontos nagyításnak)?', null, 'A nagyítás a szögeket megtartja, a hosszakat λ-szorosára, a területet λ²-szeresére változtatja.', 40 from public.oral_topics where slug = 'sikgeometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'd2efa7d5-f07b-a4dd-6f54-38db8780d512', id, 'keplet', 'Hány egybevágósági alapeset van háromszögekre?', null, 'A négy alapeset: három oldal; két oldal és a közbezárt szög; egy oldal és a rajta fekvő két szög; két oldal és a nagyobbikkal szemközti szög.', 41 from public.oral_topics where slug = 'sikgeometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '5d0ba029-7f2a-ec9a-567c-b1a4e9fe22a3', id, 'keplet', 'Mi a háromszög-egyenlőtlenség?', null, 'Három szakaszból háromszög szerkeszthető, ha teljesül a háromszög-egyenlőtlenség.', 42 from public.oral_topics where slug = 'sikgeometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'e735f3d1-2ee8-147c-91d3-83a8767d695b', id, 'keplet', 'Mennyi egy szabályos nyolcszög egy belső szöge?', null, '(8 − 2) · 180° / 8 = 135°.', 43 from public.oral_topics where slug = 'sikgeometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'e426b27e-2534-d091-4c88-21a8d07472a8', id, 'keplet', 'Hány átlója van a szabályos nyolcszögnek?', null, '8 · (8 − 3) / 2 = 20.', 44 from public.oral_topics where slug = 'sikgeometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '6e09e0e5-34ad-dd9c-ace9-5a9bdc5a6af0', id, 'keplet', 'Mennyi a derékszögű háromszög átfogója, ha a befogók 5 és 12?', null, '5² + 12² = 169 = 13².', 45 from public.oral_topics where slug = 'sikgeometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'd2c64df9-712a-128a-5ad4-45284637a5f9', id, 'keplet', 'Mennyi egy derékszögű háromszög köré írt körének sugara, ha az átfogó 13?', null, 'Thalész tétele szerint az átfogó a körülírt kör átmérője.', 46 from public.oral_topics where slug = 'sikgeometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'fd3612c1-a24b-bed5-9109-a09aed79188a', id, 'keplet', 'Mi a rombusz kerülete és területe, ha átlói 6 és 8?', null, 'Az oldal √(3² + 4²) = 5, a kerület 20, a terület 6 · 8 / 2 = 24.', 47 from public.oral_topics where slug = 'sikgeometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'a1c251a1-c780-71fb-61c4-8e41bc3130c2', id, 'bizonyitas', 'Hogyan bizonyítható, hogy a háromszög belső szögeinek összege 180°?', null, 'A párhuzamos szögpárok (váltószögek) egyenlősége adja az összefüggést.', 48 from public.oral_topics where slug = 'sikgeometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'de89167d-7bbe-c857-e3a8-add97d9dfe5a', id, 'bizonyitas', 'Hogyan bizonyítható, hogy a háromszög középvonala párhuzamos a harmadik oldallal és annak fele?', null, 'A párhuzamosság a megfelelő szögek egyenlőségéből következik.', 49 from public.oral_topics where slug = 'sikgeometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'cfe26b65-e59b-6f8f-2cb4-f6acb52397bc', id, 'bizonyitas', 'Hogyan bizonyítható, hogy a kerületi szög fele a középponti szögnek (ha a középpont a szögtartományban van)?', null, 'Az egyenlő szárú háromszögek alapszögei egyenlők.', 50 from public.oral_topics where slug = 'sikgeometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'c1281562-3c36-7591-b963-21ec16d109bd', id, 'bizonyitas', 'Hogyan bizonyítható, hogy a húrnégyszög szemközti szögeinek összege 180°?', null, 'A kerületi szög az ív felének megfelelő.', 51 from public.oral_topics where slug = 'sikgeometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '38ba2ed9-45aa-24a9-f8d1-50a96714b1cf', id, 'bizonyitas', 'Hogyan bizonyítható, hogy a háromszög magasságvonalai egy pontban metszik egymást?', null, 'A nagy háromszög oldalfelezői éppen az eredeti magasságvonalak.', 52 from public.oral_topics where slug = 'sikgeometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '747d018d-6674-25bc-a184-cc284fddca29', id, 'bizonyitas', 'Hogyan bizonyítható a szögfelezőtétel?', null, 'A keletkező egyenlő szárú háromszög adja az arányt.', 53 from public.oral_topics where slug = 'sikgeometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'fe5863b5-c4c8-04af-5e2b-ab9e4d625303', id, 'bizonyitas', 'Hogyan bizonyítható, hogy a derékszögű háromszögben az átfogóhoz tartozó súlyvonal fele az átfogónak?', null, 'A Thalész-tétel megfordítása.', 54 from public.oral_topics where slug = 'sikgeometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '7e989773-01f2-c9b2-2274-070c0fe81f85', id, 'bizonyitas', 'Hogyan bizonyítható a körülírt kör sugarára R = a / (2 sin α)?', null, 'Ez a szinusztétel második fele.', 55 from public.oral_topics where slug = 'sikgeometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '0c00d9ba-649d-7703-a810-cc91ad82c677', id, 'tetel', 'Mit állít a Menelaosz-tétel?', null, 'A Ceva-tétel párja egyenesre vonatkozik.', 56 from public.oral_topics where slug = 'sikgeometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'a34f8151-3e68-7e23-a971-8368b101c57f', id, 'tetel', 'Mit mond ki a Feuerbach-kör (kilencpontos kör) tétele?', null, 'A kör sugara a körülírt kör sugarának fele.', 57 from public.oral_topics where slug = 'sikgeometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
delete from public.oral_question_options where question_id in ('7042245e-0595-0be6-8d6e-6d6e15f1bad9','560ed8ae-387b-6948-fc95-ece42d8c1f9b','cc1c1425-fb53-eeb1-f4cf-c151be0d67bf','7e44eeb8-08f7-665b-05f0-ae8da29a9416','80ac531c-c913-8c6c-3a02-f6d8ece39d31','f61431d0-f02c-f46e-e2ca-04e88439d644','ee652572-87dd-f7ad-e7ff-056d8556e055','1ea4aed6-dceb-58aa-7856-be805bf68484','77addc45-30b5-31d4-0a3a-42c9f14a0bc6','1f4166e7-35a0-4c87-6225-216e4f0da702','64069c10-008c-37f9-12c8-43b32d5eb169','a2565c6f-17b8-4036-692b-89311a5aa228','f6d58fd2-b597-1b0c-170e-689a232e42b3','4a2edd07-e3a6-8d14-37f2-d1bdaef5ed68','2d8ded7e-6d10-8f3c-cd53-e1ef6c624df3','eed683c6-5d08-d133-2920-3e410217e906','0478673c-557f-d8b0-89f8-ad31e229789e','14789945-c88c-677a-1f2b-43474c4f7810','3a08a9f7-dcd4-3a09-9238-99cffafb6d0f','b073d0ee-017d-e3c6-f59f-6f388d024ff0','d260dd64-4ba6-dcb2-2e09-01c8430a4518','8953b465-c5cb-5793-52bf-cf4b1a08b22e','2a5aef83-e256-03c1-5ddd-b946ecdcf206','f4323076-c2b4-cbc3-6260-188b3de2a9b3','54425780-3847-e4eb-d2e4-00073dbda0ea','32a60134-2c5d-1152-2c55-bf97f1ded41e','1677eb6e-6564-6b67-398b-450ba606be2b','62ce52db-82c3-caf0-d630-62b33cc088fa','e1379e7b-3031-3b66-59db-3205048923ce','d2f671ab-9b8a-2caa-25ad-580f318f8a18','28ce5f6f-e3ae-38ba-4969-7a391e207565','bda5ea40-7f33-f28b-5d1e-be85d35e7d76','8005432b-1862-6d84-10ca-07733e5dbaa5','fb199761-f6fc-a8dd-daf5-412280032195','4f962a28-22f0-79da-fea5-7e3b2424259c','26678738-d63f-6192-353d-c5a2a3b7a0e2','da1e5d74-7f35-0721-c2a7-cef81632eedd','90e7fa79-0f7e-4827-5514-6d41e5c6791d','2b57a61b-d94f-ce57-1b05-1003e311def4','ca0c1ba6-ee6e-3587-258a-92583ba623c7','d2efa7d5-f07b-a4dd-6f54-38db8780d512','5d0ba029-7f2a-ec9a-567c-b1a4e9fe22a3','e735f3d1-2ee8-147c-91d3-83a8767d695b','e426b27e-2534-d091-4c88-21a8d07472a8','6e09e0e5-34ad-dd9c-ace9-5a9bdc5a6af0','d2c64df9-712a-128a-5ad4-45284637a5f9','fd3612c1-a24b-bed5-9109-a09aed79188a','a1c251a1-c780-71fb-61c4-8e41bc3130c2','de89167d-7bbe-c857-e3a8-add97d9dfe5a','cfe26b65-e59b-6f8f-2cb4-f6acb52397bc','c1281562-3c36-7591-b963-21ec16d109bd','38ba2ed9-45aa-24a9-f8d1-50a96714b1cf','747d018d-6674-25bc-a184-cc284fddca29','fe5863b5-c4c8-04af-5e2b-ab9e4d625303','7e989773-01f2-c9b2-2274-070c0fe81f85','0c00d9ba-649d-7703-a810-cc91ad82c677','a34f8151-3e68-7e23-a971-8368b101c57f');
insert into public.oral_question_options (id, question_id, position, text, is_correct) values
('601eec4e-bd30-4f4f-cfda-6c09e936468a', '7042245e-0595-0be6-8d6e-6d6e15f1bad9', 1, '360°', false),
('2f188e6c-2b9a-d444-25d9-c2235ef71d6a', '7042245e-0595-0be6-8d6e-6d6e15f1bad9', 2, '90°', false),
('f1f7f5ed-8c8f-5f30-d17e-b5cd1a95e7e3', '7042245e-0595-0be6-8d6e-6d6e15f1bad9', 3, '270°', false),
('b15eb6fe-5623-a507-5885-55dcebe2b1a4', '7042245e-0595-0be6-8d6e-6d6e15f1bad9', 4, '180°', true),
('4a08f021-5d80-3a5d-d3a1-ac02d02b9c1c', '560ed8ae-387b-6948-fc95-ece42d8c1f9b', 1, '(n − 1) · 180°', false),
('1471251e-c989-8d60-caff-f45f0dd12a58', '560ed8ae-387b-6948-fc95-ece42d8c1f9b', 2, 'n · 180°', false),
('d042b799-61f0-9a3a-0f52-3e1a3c69a2c3', '560ed8ae-387b-6948-fc95-ece42d8c1f9b', 3, '(n − 2) · 360°', false),
('8a11293d-1c63-bf36-2edd-4240e09b3ddd', '560ed8ae-387b-6948-fc95-ece42d8c1f9b', 4, '(n − 2) · 180°', true),
('f99075f3-e2b3-b171-82bb-bb9dfa5d4282', 'cc1c1425-fb53-eeb1-f4cf-c151be0d67bf', 1, 'n(n − 1) / 2', false),
('82699298-fd10-88da-b920-1e08278c84a9', 'cc1c1425-fb53-eeb1-f4cf-c151be0d67bf', 2, 'n(n − 2) / 2', false),
('14f5397e-1350-8e87-cd6c-3e0f16120936', 'cc1c1425-fb53-eeb1-f4cf-c151be0d67bf', 3, 'n(n − 3)', false),
('14d60979-79bf-45b7-0ff7-94309be400e0', 'cc1c1425-fb53-eeb1-f4cf-c151be0d67bf', 4, 'n(n − 3) / 2', true),
('c9ef4258-9d69-0185-c195-04c5f444222d', '7e44eeb8-08f7-665b-05f0-ae8da29a9416', 1, 'Egy csúcsot a szemközti oldal felezőpontjával összekötő szakasz', false),
('f0321004-7cf9-9bc0-1326-0edb7d2d538f', '7e44eeb8-08f7-665b-05f0-ae8da29a9416', 2, 'Egy csúcsból a szemközti oldalra bocsátott merőleges', false),
('85f36145-e05e-4bd3-02b0-b0159edf9cde', '7e44eeb8-08f7-665b-05f0-ae8da29a9416', 3, 'Egy szög szögfelezője', false),
('194523ce-85f7-9fd6-e6fd-457c1ee3ec6a', '7e44eeb8-08f7-665b-05f0-ae8da29a9416', 4, 'Két oldal felezőpontját összekötő szakasz', true),
('ddbb5a4a-3289-e808-4ce9-7348d721fb17', '80ac531c-c913-8c6c-3a02-f6d8ece39d31', 1, 'Merőleges a harmadik oldalra, és vele egyenlő hosszú', false),
('daa5a064-b168-7d01-3a46-d67c4c5d485c', '80ac531c-c913-8c6c-3a02-f6d8ece39d31', 2, 'Párhuzamos a harmadik oldallal, és annak kétszerese', false),
('52529c2b-1a38-0347-a991-b8af895a5026', '80ac531c-c913-8c6c-3a02-f6d8ece39d31', 3, 'Felezi a háromszög területét, de nem párhuzamos az oldallal', false),
('e9ee13d1-d9d5-c8ed-d4df-1d85af542411', '80ac531c-c913-8c6c-3a02-f6d8ece39d31', 4, 'Párhuzamos a harmadik oldallal, és annak fele hosszú', true),
('8d60bdd6-201f-3e22-a457-a19fead521d6', 'f61431d0-f02c-f46e-e2ca-04e88439d644', 1, 'Egy csúcsból a szemközti oldalra bocsátott merőleges', false),
('385d103f-719c-3ab4-f648-6d5faedd5a61', 'f61431d0-f02c-f46e-e2ca-04e88439d644', 2, 'Az oldalfelező merőleges', false),
('def7d196-2b3e-1c9e-fa51-c7636fb8b01a', 'f61431d0-f02c-f46e-e2ca-04e88439d644', 3, 'Egy csúcsot a szemközti oldal felezőpontjával összekötő szakasz', true),
('ac062f8b-3dc6-4336-6adc-58c9ba8aede6', 'f61431d0-f02c-f46e-e2ca-04e88439d644', 4, 'Két oldal felezőpontját összekötő szakasz', false),
('53cc5160-0f6e-60ef-e08c-79415f9b5f61', 'ee652572-87dd-f7ad-e7ff-056d8556e055', 1, 'A csúcstól számítva 1 : 2 arányban', false),
('191fe5e6-9a03-9004-cd65-e137830a9fe0', 'ee652572-87dd-f7ad-e7ff-056d8556e055', 2, 'A csúcstól számítva 2 : 1 arányban', true),
('190c10da-96f4-da27-f2f1-e48a0c247186', 'ee652572-87dd-f7ad-e7ff-056d8556e055', 3, 'A csúcstól számítva 1 : 1 arányban', false),
('a5320804-58e9-b018-4fb2-82b67f53a795', 'ee652572-87dd-f7ad-e7ff-056d8556e055', 4, 'A csúcstól számítva 3 : 1 arányban', false),
('d797e8ea-734c-6a09-561d-ed41868b1153', '1ea4aed6-dceb-58aa-7856-be805bf68484', 1, 'A magasságvonalak metszéspontja', false),
('daf074dc-2fd8-4027-0ebf-8773f88e83ec', '1ea4aed6-dceb-58aa-7856-be805bf68484', 2, 'A súlyvonalak metszéspontja', false),
('5f7c466a-85b1-beb7-d738-1e9c960ff8ae', '1ea4aed6-dceb-58aa-7856-be805bf68484', 3, 'Az oldalfelező merőlegesek metszéspontja', true),
('a5ab2bf3-7b9d-ebb4-8b44-5bf3dc1341e5', '1ea4aed6-dceb-58aa-7856-be805bf68484', 4, 'A szögfelezők metszéspontja', false),
('d48279a9-a421-c97a-16d1-90130077a473', '77addc45-30b5-31d4-0a3a-42c9f14a0bc6', 1, 'Az oldalfelező merőlegesek metszéspontja', false),
('411760ba-bbd7-3118-45a7-8d3754a1fb06', '77addc45-30b5-31d4-0a3a-42c9f14a0bc6', 2, 'A magasságvonalak metszéspontja', false),
('c4543efc-0bf5-261b-c4cb-37985cb2467f', '77addc45-30b5-31d4-0a3a-42c9f14a0bc6', 3, 'A súlyvonalak metszéspontja', false),
('a6b14bf5-0777-e127-c371-c9f1e0ee3982', '77addc45-30b5-31d4-0a3a-42c9f14a0bc6', 4, 'A belső szögfelezők metszéspontja', true),
('6b737146-5115-dcbc-c5dd-71e54e831bcb', '1f4166e7-35a0-4c87-6225-216e4f0da702', 1, 'A félkörív kerületi szöge derékszög', true),
('cc6faab4-1de0-6b92-2a43-38e703366090', '1f4166e7-35a0-4c87-6225-216e4f0da702', 2, 'A félkörív kerületi szöge 60°', false),
('75c580bb-da72-7aa2-f22f-de7dacabd470', '1f4166e7-35a0-4c87-6225-216e4f0da702', 3, 'Az átmérő a kör leghosszabb húrja', false),
('6cd78ede-941f-d764-431f-2278f344cc44', '1f4166e7-35a0-4c87-6225-216e4f0da702', 4, 'A kerületi szög a középponti szög kétszerese', false),
('4c21d325-fb8f-df93-0e44-6d312b117f11', '64069c10-008c-37f9-12c8-43b32d5eb169', 1, 'A kör középpontját összekötjük a harmadik csúccsal: két egyenlő szárú háromszög keletkezik, szögeik α és β, így 2α + 2β = 180°, azaz α + β = 90°', true),
('82314765-a61d-cad0-d72f-4dcf781d2959', '64069c10-008c-37f9-12c8-43b32d5eb169', 2, 'A kör középpontját összekötjük a harmadik csúccsal: két egyenlő szárú háromszög keletkezik, szögeik α és β, így α + β = 180°', false),
('5eb05c20-0a25-7c25-d261-32461b8ef079', '64069c10-008c-37f9-12c8-43b32d5eb169', 3, 'A szögfelezőtétel alapján', false),
('3a1a13cc-1bd0-26a5-6a39-b5f9cbbc1ca3', '64069c10-008c-37f9-12c8-43b32d5eb169', 4, 'A Pitagorasz-tétel megfordításával, az átmérő hosszából', false),
('cc56ee3f-49f0-a945-6d31-d10a992180dc', 'a2565c6f-17b8-4036-692b-89311a5aa228', 1, 'Az azonos ívhez tartozó kerületi szög a középponti szög kétszerese', false),
('ac35ef1e-ecbb-4744-2a4c-38aacfc8ea35', 'a2565c6f-17b8-4036-692b-89311a5aa228', 2, 'Az azonos ívhez tartozó kerületi és középponti szög egyenlő', false),
('c2e5f561-6e2e-5e2c-60ef-ffba6979628c', 'a2565c6f-17b8-4036-692b-89311a5aa228', 3, 'Az azonos ívhez tartozó középponti szög a kerületi szög négyzete', false),
('59fc4bd4-1ec4-34b6-ef28-62f6a79d524e', 'a2565c6f-17b8-4036-692b-89311a5aa228', 4, 'Az azonos ívhez tartozó középponti szög a kerületi szög kétszerese', true),
('2edf7489-aed4-7841-5609-5acf21d3cbb7', 'f6d58fd2-b597-1b0c-170e-689a232e42b3', 1, 'Konvex négyszög akkor húrnégyszög, ha oldalai egyenlők', false),
('1bce7b5e-c8bc-f46d-eeac-578b6a711d25', 'f6d58fd2-b597-1b0c-170e-689a232e42b3', 2, 'Konvex négyszög akkor húrnégyszög, ha szemközti szögeinek összege 180°', true),
('679e9ef1-7ee3-e637-4e41-8ccbc14f6b55', 'f6d58fd2-b597-1b0c-170e-689a232e42b3', 3, 'Konvex négyszög akkor húrnégyszög, ha szomszédos szögeinek összege 180°', false),
('189e76c9-767e-afa6-fb06-173dd84735e4', 'f6d58fd2-b597-1b0c-170e-689a232e42b3', 4, 'Konvex négyszög akkor húrnégyszög, ha átlói egyenlők', false),
('1d920c20-001d-9eec-b25e-000ca0d6263c', '4a2edd07-e3a6-8d14-37f2-d1bdaef5ed68', 1, 'Konvex négyszög akkor érintőnégyszög, ha a szemközti szögek összege 180°', false),
('51933c3f-973c-a1b0-152d-b0c69309336f', '4a2edd07-e3a6-8d14-37f2-d1bdaef5ed68', 2, 'Konvex négyszög akkor érintőnégyszög, ha átlói merőlegesek', false),
('65cc8c64-d213-607a-b188-91e057a57876', '4a2edd07-e3a6-8d14-37f2-d1bdaef5ed68', 3, 'Konvex négyszög akkor érintőnégyszög, ha minden oldala egyenlő', false),
('0367a3f2-3d43-b46b-23f0-cc2a951f9d95', '4a2edd07-e3a6-8d14-37f2-d1bdaef5ed68', 4, 'Konvex négyszög akkor érintőnégyszög, ha a szemközti oldalak összege egyenlő', true),
('fff43365-caea-5ea7-7c93-4837c39b2d71', '2d8ded7e-6d10-8f3c-cd53-e1ef6c624df3', 1, 'Derékszögű háromszögben a befogók négyzetének összege az átfogó négyzete', true),
('7dabea84-5c07-6784-d242-41e601e93d06', '2d8ded7e-6d10-8f3c-cd53-e1ef6c624df3', 2, 'Derékszögű háromszögben a befogók összege az átfogó', false),
('facf5485-74f7-a793-9dea-00a1d40e529d', '2d8ded7e-6d10-8f3c-cd53-e1ef6c624df3', 3, 'Derékszögű háromszögben az átfogó a befogók szorzata', false),
('ca33cad2-6da6-7331-c792-8ed2ca10047a', '2d8ded7e-6d10-8f3c-cd53-e1ef6c624df3', 4, 'Derékszögű háromszögben a befogók négyzetének különbsége az átfogó négyzete', false),
('451d4b2e-ef97-d6e7-90e7-84b5b146693f', 'eed683c6-5d08-d133-2920-3e410217e906', 1, 'A c oldalú négyzetet felbontjuk két a oldalú és két b oldalú négyzetre', false),
('24752824-1db6-7b24-b850-5caefffc1268', 'eed683c6-5d08-d133-2920-3e410217e906', 2, 'Az (a + b) oldalú négyzetet felbontjuk négy a, b, c háromszögre és egy c oldalú négyzetre: (a + b)² = 4 · ab/2 + c², innen a² + b² = c²', true),
('89604f40-9952-ee17-e317-6b5ede589625', 'eed683c6-5d08-d133-2920-3e410217e906', 3, 'Az (a + b) oldalú négyzetet felbontjuk négy a, b, c háromszögre és egy c oldalú négyzetre: (a + b)² = 4 · ab + c², innen a² + b² = c² − 2ab', false),
('a4553adf-cf91-89dd-8394-6a724feb9173', 'eed683c6-5d08-d133-2920-3e410217e906', 4, 'Az a · b területű téglalapot felbontjuk két háromszögre', false),
('1e68a54b-7a72-fc59-958f-3f47c08c3ad6', '0478673c-557f-d8b0-89f8-ad31e229789e', 1, 'Az átfogóhoz tartozó magasság négyzete az átfogó két szeletének szorzata: m² = p · q', true),
('6fcf7471-af62-5cb4-eda4-65762dbb8968', '0478673c-557f-d8b0-89f8-ad31e229789e', 2, 'Az átfogóhoz tartozó magasság az átfogó két szeletének összege', false),
('424c351a-8ca7-0d3e-00aa-15bf4afad5c4', '0478673c-557f-d8b0-89f8-ad31e229789e', 3, 'Az átfogóhoz tartozó magasság négyzete az átfogó négyzetének fele', false),
('158a26aa-1297-34dd-e6c0-8d355ddeb7f4', '0478673c-557f-d8b0-89f8-ad31e229789e', 4, 'Az átfogóhoz tartozó magasság egyenlő a befogók szorzatával', false),
('21e0bae9-c28f-bca9-cdef-3a18877ad8c5', '14789945-c88c-677a-1f2b-43474c4f7810', 1, 'Egy befogó egyenlő az átfogó és a vetületének szorzatával', false),
('553e7a26-7ce6-73d8-a637-6fc8c856969e', '14789945-c88c-677a-1f2b-43474c4f7810', 2, 'Egy befogó négyzete egyenlő az átfogó négyzetének és a magasságnak a szorzatával', false),
('bf239d72-cbb4-9b49-263a-57f2d05b3a97', '14789945-c88c-677a-1f2b-43474c4f7810', 3, 'Egy befogó négyzete egyenlő az átfogó és a befogó átfogóra eső vetületének szorzatával: a² = c · p', true),
('00aa1a2d-138c-9e66-5831-db9ede31e0e6', '14789945-c88c-677a-1f2b-43474c4f7810', 4, 'Egy befogó négyzete egyenlő az átfogó és a másik befogó vetületének szorzatával', false),
('0183dde9-73b3-03fd-ad88-a8e7664dfee6', '3a08a9f7-dcd4-3a09-9238-99cffafb6d0f', 1, 'A belső szögfelező a szemközti oldalt a szomszédos oldalak szorzatában osztja', false),
('ecf8a416-b190-61a5-f310-a72330bece92', '3a08a9f7-dcd4-3a09-9238-99cffafb6d0f', 2, 'A belső szögfelező a szemközti oldalt a szomszédos oldalak arányában osztja', true),
('2191e36b-1a8b-59e6-7bf0-b8ec9572eecd', '3a08a9f7-dcd4-3a09-9238-99cffafb6d0f', 3, 'A belső szögfelező a szemközti oldalt felezi', false),
('de44dc05-0dd6-97bc-fbb5-d05d3abc2528', '3a08a9f7-dcd4-3a09-9238-99cffafb6d0f', 4, 'A belső szögfelező merőleges a szemközti oldalra', false),
('9673dd1b-12b1-5450-fad6-a37af1bd2343', 'b073d0ee-017d-e3c6-f59f-6f388d024ff0', 1, 'Területük aránya a hasonlósági arány', false),
('80f293b1-026d-9455-fb27-229c46083035', 'b073d0ee-017d-e3c6-f59f-6f388d024ff0', 2, 'Területük aránya a hasonlósági arány köbe', false),
('7773be12-9dc3-08c4-1a24-ab69a5b57576', 'b073d0ee-017d-e3c6-f59f-6f388d024ff0', 3, 'Területük aránya a hasonlósági arány gyöke', false),
('c9120187-4345-b38b-0bbf-b712a7d7755f', 'b073d0ee-017d-e3c6-f59f-6f388d024ff0', 4, 'Területük aránya a hasonlósági arány négyzete', true),
('8afd3e80-4493-1410-9cd6-bc7a53ebf369', 'd260dd64-4ba6-dcb2-2e09-01c8430a4518', 1, 'Ha kerületük egyenlő', false),
('c473432f-3fba-f3b7-32f2-3270409757f1', 'd260dd64-4ba6-dcb2-2e09-01c8430a4518', 2, 'Ha megfelelő szögeik páronként egyenlők', true),
('70ab04e3-7c89-11ef-6b12-c75a437b828a', 'd260dd64-4ba6-dcb2-2e09-01c8430a4518', 3, 'Ha megfelelő oldalaik összege egyenlő', false),
('7b976989-40c9-f373-6711-1339c538e42d', 'd260dd64-4ba6-dcb2-2e09-01c8430a4518', 4, 'Ha területük egyenlő', false),
('62fdca94-c81d-faa3-efcf-3a6ac62b1dbc', '8953b465-c5cb-5793-52bf-cf4b1a08b22e', 1, 'T = (a + m) / 2', false),
('5f379cda-2a13-89df-ebb4-332a2a7a01f9', '8953b465-c5cb-5793-52bf-cf4b1a08b22e', 2, 'T = a² · m / 2', false),
('dfd1a7f7-3876-3c99-710a-7c8c25873f9b', '8953b465-c5cb-5793-52bf-cf4b1a08b22e', 3, 'T = a · m / 2', true),
('35446259-9f94-fcbd-bc76-916006d67b36', '8953b465-c5cb-5793-52bf-cf4b1a08b22e', 4, 'T = a · m', false),
('ea7bcd22-5783-2c90-e63e-a2324794db2b', '2a5aef83-e256-03c1-5ddd-b946ecdcf206', 1, 'T = (a + c) · m / 2', true),
('90ffa8dc-630a-b5a4-2dbf-4b9f783800de', '2a5aef83-e256-03c1-5ddd-b946ecdcf206', 2, 'T = a · c · m / 2', false),
('a4987c93-d7e8-9439-2428-f65238200deb', '2a5aef83-e256-03c1-5ddd-b946ecdcf206', 3, 'T = (a + c) · m', false),
('f45c3236-7c3f-258f-7d6a-c1a4aa6c1aa5', '2a5aef83-e256-03c1-5ddd-b946ecdcf206', 4, 'T = (a − c) · m / 2', false),
('377e5090-42fe-fce3-b234-f4c9366bccf5', 'f4323076-c2b4-cbc3-6260-188b3de2a9b3', 1, 'T = a · m', true),
('a9c60106-2c85-a3fe-5be8-a609636d1c7b', 'f4323076-c2b4-cbc3-6260-188b3de2a9b3', 2, 'T = a · m / 2', false),
('a456c0ba-2401-1b5a-c16a-12f62614587e', 'f4323076-c2b4-cbc3-6260-188b3de2a9b3', 3, 'T = a · b', false),
('f04f1b5c-0942-839a-4afa-3f9826161120', 'f4323076-c2b4-cbc3-6260-188b3de2a9b3', 4, 'T = (a + b) · m / 2', false),
('dafb2ea4-9d46-0956-5d72-9661883e4766', '54425780-3847-e4eb-d2e4-00073dbda0ea', 1, 'T = e · f / 2', true),
('a56ea3b8-824b-644e-0845-a2fea1d1f12f', '54425780-3847-e4eb-d2e4-00073dbda0ea', 2, 'T = e · f', false),
('9daa2965-498c-e28d-2ab4-0f4094d575bb', '54425780-3847-e4eb-d2e4-00073dbda0ea', 3, 'T = (e + f) / 2', false),
('b03979d3-58a3-8f81-eee2-32d40dd1c498', '54425780-3847-e4eb-d2e4-00073dbda0ea', 4, 'T = e² · f / 2', false),
('0dfd4dd0-8c70-4764-ccda-b67a4f0f6162', '32a60134-2c5d-1152-2c55-bf97f1ded41e', 1, 'T = a² · √3 / 2', false),
('a974bb11-25c1-116b-6e84-f35dc1190d8a', '32a60134-2c5d-1152-2c55-bf97f1ded41e', 2, 'T = a² / 4', false),
('1e3528f1-d896-3f0e-aafd-363652dfa26f', '32a60134-2c5d-1152-2c55-bf97f1ded41e', 3, 'T = a · √3 / 4', false),
('2322b765-ba6e-79e4-ed30-abddec896a44', '32a60134-2c5d-1152-2c55-bf97f1ded41e', 4, 'T = a² · √3 / 4', true),
('4fbb909b-b11f-dbaf-f770-e05b42884b88', '1677eb6e-6564-6b67-398b-450ba606be2b', 1, '135°', false),
('5d9d0a4b-8bb7-0c10-8bf0-79858b411dae', '1677eb6e-6564-6b67-398b-450ba606be2b', 2, '60°', false),
('cac21551-0437-1588-b435-cd59971a8285', '1677eb6e-6564-6b67-398b-450ba606be2b', 3, '120°', true),
('b62cb2d3-1bce-488a-1afc-c7c43a6a4061', '1677eb6e-6564-6b67-398b-450ba606be2b', 4, '108°', false),
('9adfe170-ffda-b4c0-2da7-1d2e29a37bac', '62ce52db-82c3-caf0-d630-62b33cc088fa', 1, 'T = 6 · a² · √3 / 4', true),
('f286b640-24e5-1fe0-619f-9478a488110f', '62ce52db-82c3-caf0-d630-62b33cc088fa', 2, 'T = 6 · a² / 4', false),
('6ef835d1-4828-7999-6f24-2b02540af940', '62ce52db-82c3-caf0-d630-62b33cc088fa', 3, 'T = a² · √3 / 4', false),
('4211d49e-32ab-6968-2682-f9bbcfdeba32', '62ce52db-82c3-caf0-d630-62b33cc088fa', 4, 'T = 6 · a² · √3 / 2', false),
('42fbb6d5-67ac-d29f-0988-f7e0b51288d9', 'e1379e7b-3031-3b66-59db-3205048923ce', 1, 'K = πr és T = 2πr²', false),
('fb977efb-3cb5-4296-9a02-ef0413bd5bd2', 'e1379e7b-3031-3b66-59db-3205048923ce', 2, 'K = 2πr és T = 2πr²', false),
('948321ee-2716-4234-516b-63ccd83e2eab', 'e1379e7b-3031-3b66-59db-3205048923ce', 3, 'K = πr² és T = 2πr', false),
('6edfb132-229d-8dee-4c62-e3fe8d00ef1d', 'e1379e7b-3031-3b66-59db-3205048923ce', 4, 'K = 2πr és T = πr²', true),
('91ca81ab-73e4-1a82-dc62-c67b0e0286bc', 'd2f671ab-9b8a-2caa-25ad-580f318f8a18', 1, 'i = r · α', true),
('6269e4d0-14ab-eb20-180a-c205c04954fd', 'd2f671ab-9b8a-2caa-25ad-580f318f8a18', 2, 'i = r² · α', false),
('1be3d5db-cfc6-c1b1-f7bb-8017bbb02cb5', 'd2f671ab-9b8a-2caa-25ad-580f318f8a18', 3, 'i = r · α / 2', false),
('7fe7888e-a56d-73e0-f7b0-c0f419148c16', 'd2f671ab-9b8a-2caa-25ad-580f318f8a18', 4, 'i = 2π · r · α', false),
('fc657db5-d87b-61d7-c416-87149df6230d', '28ce5f6f-e3ae-38ba-4969-7a391e207565', 1, 'T = r² · α / 2', true),
('b6909b41-e2a7-7818-676e-145f4412391e', '28ce5f6f-e3ae-38ba-4969-7a391e207565', 2, 'T = r · α', false),
('b12323c8-cb76-96c9-7893-a2043aeab7d2', '28ce5f6f-e3ae-38ba-4969-7a391e207565', 3, 'T = r² · α', false),
('0e99c6af-f63a-fc06-caed-05cd179e98e0', '28ce5f6f-e3ae-38ba-4969-7a391e207565', 4, 'T = π · r² · α', false),
('91f5fcbc-910c-23df-74f9-9fd434f8c4e0', 'bda5ea40-7f33-f28b-5d1e-be85d35e7d76', 1, '3π cm²', false),
('00684697-4346-d755-7c98-21143f43e8b7', 'bda5ea40-7f33-f28b-5d1e-be85d35e7d76', 2, '36π cm²', false),
('ec381888-9b9c-70d9-88c1-3905433521fb', 'bda5ea40-7f33-f28b-5d1e-be85d35e7d76', 3, '6π cm²', true),
('9a9a9e90-5735-9ebb-d80b-b24d1dd77332', 'bda5ea40-7f33-f28b-5d1e-be85d35e7d76', 4, '12π cm²', false),
('19fe45ed-d128-dc35-f7d6-d4b07495716d', '8005432b-1862-6d84-10ca-07733e5dbaa5', 1, 'T = r² · (α − sin α) / 2', true),
('f3480e97-5e22-47ca-10f3-c35744ec891c', '8005432b-1862-6d84-10ca-07733e5dbaa5', 2, 'T = r² · (α + sin α) / 2', false),
('2cc830e0-1b1b-09b7-f642-da8f4d567311', '8005432b-1862-6d84-10ca-07733e5dbaa5', 3, 'T = r² · α / 2', false),
('14de4009-95d2-59cc-0b8a-18666bc58416', '8005432b-1862-6d84-10ca-07733e5dbaa5', 4, 'T = r² · sin α / 2', false),
('b68ebd45-4903-0bb1-5a15-5cc99b8fd813', 'fb199761-f6fc-a8dd-daf5-412280032195', 1, 'P-ből két szelő a körből AB és CD húrt metsz ki: PA · PC = PB · PD', false),
('a169c5a7-87cb-1f17-0238-4a49c3d356eb', 'fb199761-f6fc-a8dd-daf5-412280032195', 2, 'P-ből két szelő a körből AB és CD húrt metsz ki: PA² = PC · PD', false),
('0778ad3d-6ea0-2e57-3f5a-28ed06c273c6', 'fb199761-f6fc-a8dd-daf5-412280032195', 3, 'P-ből két szelő a körből AB és CD húrt metsz ki: PA · PB = PC · PD', true),
('8130a17e-57cc-8bd5-00a2-a5fe0b6b5860', 'fb199761-f6fc-a8dd-daf5-412280032195', 4, 'P-ből két szelő a körből AB és CD húrt metsz ki: PA + PB = PC + PD', false),
('cd721160-4e1f-64c6-5c7b-e1b50007988d', '4f962a28-22f0-79da-fea5-7e3b2424259c', 1, 't² = PA + PB', false),
('a5b814f0-740d-dbc6-d331-a93a21d845f6', '4f962a28-22f0-79da-fea5-7e3b2424259c', 2, 't = PA · PB', false),
('123240d5-bb2c-5c0d-f5c9-fb0084cd0453', '4f962a28-22f0-79da-fea5-7e3b2424259c', 3, 'Ha P-ből az érintő hossza t, és a szelő a kört A és B pontban metszi, akkor t² = PA · PB', true),
('8c5d704e-3dd8-21b3-9b0c-773c60231b8c', '4f962a28-22f0-79da-fea5-7e3b2424259c', 4, 't = PA + PB', false),
('c3cba256-aa72-be96-7859-85bd9561b3b3', '26678738-d63f-6192-353d-c5a2a3b7a0e2', 1, 'Ha az AA₁, BB₁, CC₁ szakaszok egy pontban metszik egymást, akkor AC₁ · BA₁ · CB₁ = 1', false),
('3bf47f90-42e5-205d-d1a2-ea9223f1b0d9', '26678738-d63f-6192-353d-c5a2a3b7a0e2', 2, 'A magasságvonalak mindig egy pontban metszik egymást', false),
('3e49c33a-9f6a-a02a-d7cd-de2198e1a71a', '26678738-d63f-6192-353d-c5a2a3b7a0e2', 3, 'Ha az AA₁, BB₁, CC₁ szakaszok egy pontban metszik egymást, akkor (AC₁/C₁B) · (BA₁/A₁C) · (CB₁/B₁A) = 1', true),
('f4aab71e-b077-8f68-a516-a1da180ab35c', '26678738-d63f-6192-353d-c5a2a3b7a0e2', 4, 'Ha az AA₁, BB₁, CC₁ szakaszok egy pontban metszik egymást, akkor (AC₁/C₁B) + (BA₁/A₁C) + (CB₁/B₁A) = 1', false),
('8189d264-c0a3-ff5a-933f-3f0d2b119f5b', 'da1e5d74-7f35-0721-c2a7-cef81632eedd', 1, 'A három oldalfelező merőleges metszéspontja', false),
('8d301f3c-a0ea-0ea9-a5f8-7fadd920b45b', 'da1e5d74-7f35-0721-c2a7-cef81632eedd', 2, 'A három magasságvonal metszéspontja', true),
('bf21741b-5971-f003-9a11-7eb562ba4379', 'da1e5d74-7f35-0721-c2a7-cef81632eedd', 3, 'A három súlyvonal metszéspontja', false),
('cc303eef-a6f5-e943-f775-3a6985af87ce', 'da1e5d74-7f35-0721-c2a7-cef81632eedd', 4, 'A három szögfelező metszéspontja', false),
('5df2a7af-1555-68db-354d-ab7c593db12f', '90e7fa79-0f7e-4827-5514-6d41e5c6791d', 1, 'A súlypont mindig a magasságpont és a körülírt kör középpontja közötti felezőpont', false),
('16abc12b-1a76-0306-c6a3-b4281c708f86', '90e7fa79-0f7e-4827-5514-6d41e5c6791d', 2, 'A körülírt kör középpontja, a súlypont és a magasságpont egy egyenesen van', true),
('498c979c-b63e-3c81-eb0f-3ea35d1c5056', '90e7fa79-0f7e-4827-5514-6d41e5c6791d', 3, 'A beírt kör középpontja, a súlypont és a magasságpont egy egyenesen van', false),
('75b84a6f-a1c7-0139-9e56-77639dc386ff', '90e7fa79-0f7e-4827-5514-6d41e5c6791d', 4, 'A körülírt és a beírt kör középpontja egybeesik', false),
('472bcd4d-446a-4813-a6ec-f5443bd768fd', '2b57a61b-d94f-ce57-1b05-1003e311def4', 1, 'Olyan hozzárendelést, amely a síkon a távolságot megőrzi', true),
('98bc5abd-b1f7-8cbd-9422-173b9c4e73d9', '2b57a61b-d94f-ce57-1b05-1003e311def4', 2, 'Olyan hozzárendelést, amely az arányokat megőrzi', false),
('1534fa31-58ef-22ab-5a5a-255b4c4d4443', '2b57a61b-d94f-ce57-1b05-1003e311def4', 3, 'Olyan hozzárendelést, amely a területet megkétszerezi', false),
('ffc7d2e9-5119-7893-7b4f-789171981a49', '2b57a61b-d94f-ce57-1b05-1003e311def4', 4, 'Olyan hozzárendelést, amely a síkot egy pontba viszi', false),
('490b8def-9198-a945-0934-9c83fae03e0c', 'ca0c1ba6-ee6e-3587-258a-92583ba623c7', 1, 'Olyan hozzárendelést, amely a szögeket megduplázza', false),
('cca46c88-c1f9-a01a-7489-d7141f49d212', 'ca0c1ba6-ee6e-3587-258a-92583ba623c7', 2, 'Olyan hozzárendelést, amelyben egy O pont körül a távolságok λ-szorosára változnak', true),
('a67173db-17fc-8957-3838-cdcba1b6a875', 'ca0c1ba6-ee6e-3587-258a-92583ba623c7', 3, 'Olyan hozzárendelést, amely a távolságokat megtartja', false),
('25894282-638f-3c48-7f3f-30a54525a58c', 'ca0c1ba6-ee6e-3587-258a-92583ba623c7', 4, 'Olyan hozzárendelést, amely minden pontot egy egyenesre vet', false),
('57206b65-d9d8-c629-93ca-c4489b4717c0', 'd2efa7d5-f07b-a4dd-6f54-38db8780d512', 1, 'Három', false),
('2cd5ddd4-3e9c-d1c4-7371-5e8be3386266', 'd2efa7d5-f07b-a4dd-6f54-38db8780d512', 2, 'Öt', false),
('f7da8e33-71e9-6968-025b-3e6bbd88bf09', 'd2efa7d5-f07b-a4dd-6f54-38db8780d512', 3, 'Kettő', false),
('72644f20-b7d1-b87c-6410-9eb2763f0ff1', 'd2efa7d5-f07b-a4dd-6f54-38db8780d512', 4, 'Négy', true),
('0fc0a027-d3e3-d154-9256-21f6d4ba2d07', '5d0ba029-7f2a-ec9a-567c-b1a4e9fe22a3', 1, 'Bármely két oldal összege nagyobb a harmadiknál', true),
('62063d75-50bd-8366-d10f-090071b4b095', '5d0ba029-7f2a-ec9a-567c-b1a4e9fe22a3', 2, 'Bármely két oldal különbsége nagyobb a harmadiknál', false),
('cbaf69c1-340e-9e51-7b37-fd56eaaaa083', '5d0ba029-7f2a-ec9a-567c-b1a4e9fe22a3', 3, 'Bármely két oldal szorzata nagyobb a harmadiknál', false),
('6da3f086-88c8-12d9-ddbe-041a2e41677e', '5d0ba029-7f2a-ec9a-567c-b1a4e9fe22a3', 4, 'Az oldalak összege nagyobb 180°-nál', false),
('8b27bed5-8bce-32cd-f89c-ad59137e0917', 'e735f3d1-2ee8-147c-91d3-83a8767d695b', 1, '120°', false),
('5c531195-95f6-94f9-d1a0-60d4e854ddeb', 'e735f3d1-2ee8-147c-91d3-83a8767d695b', 2, '150°', false),
('59cd3e53-aa70-1f57-1212-a9655309d5b2', 'e735f3d1-2ee8-147c-91d3-83a8767d695b', 3, '108°', false),
('1caf1e75-09ac-847c-650d-8638937a4a9a', 'e735f3d1-2ee8-147c-91d3-83a8767d695b', 4, '135°', true),
('2f1928f5-b8a9-e3a2-3ddc-651ec18123a8', 'e426b27e-2534-d091-4c88-21a8d07472a8', 1, '24', false),
('b3126188-4af3-e1d4-12a2-849835e16834', 'e426b27e-2534-d091-4c88-21a8d07472a8', 2, '28', false),
('1c6732df-2165-9f8b-09dc-7c380875d1b7', 'e426b27e-2534-d091-4c88-21a8d07472a8', 3, '16', false),
('54809a99-9b75-ea92-7cee-90d63a14da32', 'e426b27e-2534-d091-4c88-21a8d07472a8', 4, '20', true),
('3a66dde7-f630-63f8-75a6-3d753e8115ff', '6e09e0e5-34ad-dd9c-ace9-5a9bdc5a6af0', 1, '15', false),
('f2ca72e0-2e8b-966c-d91c-5ef1745305ba', '6e09e0e5-34ad-dd9c-ace9-5a9bdc5a6af0', 2, '13', true),
('5fd871f1-429c-91aa-7494-ab7500e61618', '6e09e0e5-34ad-dd9c-ace9-5a9bdc5a6af0', 3, '17', false),
('6104fe12-5cc7-49de-e6bd-36eb5bf83c32', '6e09e0e5-34ad-dd9c-ace9-5a9bdc5a6af0', 4, '7', false),
('d9c37190-c931-627e-ff8c-7c39e62f87fb', 'd2c64df9-712a-128a-5ad4-45284637a5f9', 1, '26', false),
('bbd83d8e-a06f-a9cd-eb00-c085833706b0', 'd2c64df9-712a-128a-5ad4-45284637a5f9', 2, '6,5', true),
('08219e8e-dbb4-2505-9437-aeb6fd96fdb7', 'd2c64df9-712a-128a-5ad4-45284637a5f9', 3, '13', false),
('e091e0da-0f8a-1b71-b578-481d81bff1cc', 'd2c64df9-712a-128a-5ad4-45284637a5f9', 4, '3,25', false),
('be9d1558-a6b6-a769-224f-ef1f58836c75', 'fd3612c1-a24b-bed5-9109-a09aed79188a', 1, 'Kerület 14, terület 48', false),
('a40ad182-8175-b90d-7403-e4ded50ae5f8', 'fd3612c1-a24b-bed5-9109-a09aed79188a', 2, 'Kerület 20, terület 48', false),
('938a4aca-418f-50cd-561b-3a56465253a9', 'fd3612c1-a24b-bed5-9109-a09aed79188a', 3, 'Kerület 28, terület 24', false),
('f62f68dd-d584-1d55-905c-01491eac80f3', 'fd3612c1-a24b-bed5-9109-a09aed79188a', 4, 'Kerület 20, terület 24', true),
('325fbb4e-699f-1682-04d4-0f70355f0007', 'a1c251a1-c780-71fb-61c4-8e41bc3130c2', 1, 'A kerületi és középponti szögek tételéből közvetlenül', false),
('56b1011d-3715-0a7c-22c1-dcc301bbc4a5', 'a1c251a1-c780-71fb-61c4-8e41bc3130c2', 2, 'A egyik csúcson át párhuzamost húzunk a szemközti oldallal; a váltószögek miatt a három szög egy egyenesszöget (180°) alkot', true),
('add0e59a-9c57-7523-034f-20d696e63777', 'a1c251a1-c780-71fb-61c4-8e41bc3130c2', 3, 'A csúcson át merőlegest húzunk a szemközti oldalra; a két derékszög összege 180°', false),
('5569b603-379f-389d-4290-77eda2c3257c', 'a1c251a1-c780-71fb-61c4-8e41bc3130c2', 4, 'A háromszöget két egyenlő szárú háromszögre bontjuk, és szögeik összege 360°', false),
('eec232eb-5ddf-d5b6-f884-f033bb85164e', 'de89167d-7bbe-c857-e3a8-add97d9dfe5a', 1, 'A háromszög és a középvonal által levágott kis háromszög hasonló (közös szög, arány 1 : 2), így a megfelelő oldalak aránya is 1 : 2 és a megfelelő szögek egyenlők', true),
('e12ab28e-82d7-f29c-2a33-3d06c2529134', 'de89167d-7bbe-c857-e3a8-add97d9dfe5a', 2, 'A középvonal és a harmadik oldal egyenlő hosszú, mert mindkettő átmérő', false),
('79989787-d912-3ed6-b8a8-2c55e50d48d5', 'de89167d-7bbe-c857-e3a8-add97d9dfe5a', 3, 'A középvonal merőleges a harmadik oldalra, mert felezi azt', false),
('602fb2e2-8ad0-bb8b-bc54-6542806ac394', 'de89167d-7bbe-c857-e3a8-add97d9dfe5a', 4, 'A középvonal a háromszög súlyvonala, ezért felezi a harmadik oldalt', false),
('ae0ffb51-87bb-12d4-28ae-613f6d53218b', 'cfe26b65-e59b-6f8f-2cb4-f6acb52397bc', 1, 'A középponti szög mindig 180°, a kerületi szög 90°', false),
('748734bd-396c-9c99-da25-ba3a75fcdc02', 'cfe26b65-e59b-6f8f-2cb4-f6acb52397bc', 2, 'A kerületi szög csúcsát a középponttal összekötve két egyenlő szárú háromszög keletkezik, a külső szögtétel szerint a középponti szög a két alapszögpár összege, azaz a kerületi szög kétszerese', true),
('9bf154ca-4955-5b80-cd4d-80cbb1fe9700', 'cfe26b65-e59b-6f8f-2cb4-f6acb52397bc', 3, 'A kerületi szög csúcsát a középponttal összekötve két derékszögű háromszög keletkezik, ezért a középponti szög 90°', false),
('d9c8e165-b63e-ffc1-963e-5353520aba52', 'cfe26b65-e59b-6f8f-2cb4-f6acb52397bc', 4, 'A kerületi szöget kétszer megmérjük, az eredmény a középponti szög', false),
('3785954d-a592-4360-f5ea-94285c7c8351', 'c1281562-3c36-7591-b963-21ec16d109bd', 1, 'A szemközti szögek egyenlők, mert a négyszög szimmetrikus', false),
('de7e3ecd-e927-2032-b3a4-b943d8c78b0f', 'c1281562-3c36-7591-b963-21ec16d109bd', 2, 'A négyszög belső szögeinek összege 180°', false),
('3bedc415-a003-c1f4-d835-b862d8f12438', 'c1281562-3c36-7591-b963-21ec16d109bd', 3, 'A szemközti szögek egymás váltószögei', false),
('d2d41e2f-b41d-9a20-acc7-bc1b8cd94fb6', 'c1281562-3c36-7591-b963-21ec16d109bd', 4, 'A két szemközti szög két, egymást 360°-ra kiegészítő ívhez tartozó kerületi szög; ezek fele-fele, így összegük 180°', true),
('f88bf6fb-bca8-49ca-cbf2-56cec7dc0c27', '38ba2ed9-45aa-24a9-f8d1-50a96714b1cf', 1, 'A magasságvonalak a háromszög szögfelezői, ezért metszik egymást egy pontban', false),
('dc7492db-1020-2317-f22f-d5701fb9073b', '38ba2ed9-45aa-24a9-f8d1-50a96714b1cf', 2, 'A magasságvonalak mind a súlypontot érintik', false),
('dfd42c73-ea3e-b3aa-d059-474b026393ab', '38ba2ed9-45aa-24a9-f8d1-50a96714b1cf', 3, 'A magasságvonalak egyenlő hosszúak, ezért metszik egymást', false),
('791011d8-dfa1-0c12-55bd-278d546ebc9c', '38ba2ed9-45aa-24a9-f8d1-50a96714b1cf', 4, 'A csúcsokon át a szemközti oldalakkal párhuzamost húzunk; a magasságvonalak az így kapott nagy háromszög oldalfelező merőlegesei, amelyek egy pontban (a körülírt kör középpontjában) metszik egymást', true),
('3b564776-128f-12a7-3f26-a1eb2020964d', '747d018d-6674-25bc-a184-cc284fddca29', 1, 'A szögfelező mindig felezi a szemközti oldalt', false),
('439c4b49-2519-6c53-7a08-2c602eedc439', '747d018d-6674-25bc-a184-cc284fddca29', 2, 'A szögfelező hossza egyenlő a magassággal', false),
('ee3148fb-f79b-7765-6c49-769189cfbc2e', '747d018d-6674-25bc-a184-cc284fddca29', 3, 'A szögfelezőt a szemközti oldalon túl párhuzamosan eltoljuk egy csúcson átmenő egyenesig, és hasonló háromszögeket használunk az aránypárhoz', true),
('1216bd24-29e2-45f4-d24b-11bf98874218', '747d018d-6674-25bc-a184-cc284fddca29', 4, 'A szögfelező derékszögű háromszögeket alkot, és Pitagorasz-tételt használunk', false),
('d575c8df-8c57-10d1-0d8e-8c31d7c64a72', 'fe5863b5-c4c8-04af-5e2b-ab9e4d625303', 1, 'A súlyvonal a befogók számtani közepe', false),
('24584bd4-244f-0256-92e5-7aa69745cc26', 'fe5863b5-c4c8-04af-5e2b-ab9e4d625303', 2, 'A háromszög Thalész-köre az átfogó mint átmérő fölött áll; a derékszögű csúcs a körön van, az átfogó felezőpontja a középpont, így a súlyvonal a sugár', true),
('13b5dc1f-7111-de86-3c4b-353b0130ca20', 'fe5863b5-c4c8-04af-5e2b-ab9e4d625303', 3, 'A súlyvonal egybeesik a magassággal', false),
('3bc7cc2e-939b-ecf1-76af-f9108f258d62', 'fe5863b5-c4c8-04af-5e2b-ab9e4d625303', 4, 'A súlyvonal és az átfogó párhuzamos', false),
('8ca3dfbe-98a6-b700-fb83-f006790df9f4', '7e989773-01f2-c9b2-2274-070c0fe81f85', 1, 'A koszinusztételből közvetlenül', false),
('0735e8c5-4c80-738d-40a4-f0de8ff86e5e', '7e989773-01f2-c9b2-2274-070c0fe81f85', 2, 'A kör egy átmérőjét az a oldal egyik végpontjából húzzuk; Thalész tétele és az azonos ívhez tartozó kerületi szögek miatt a / (2R) = sin α', true),
('46de2bbd-0d2d-cde5-1b56-f4cb032e1481', '7e989773-01f2-c9b2-2274-070c0fe81f85', 3, 'A kör egy átmérőjét az a oldal egyik végpontjából húzzuk; így a · 2R = sin α', false),
('586c003f-ce39-84dc-c59a-59380e9665bf', '7e989773-01f2-c9b2-2274-070c0fe81f85', 4, 'A magasság és az átfogó hányadosából, R = m / sin α', false),
('578d818f-13d5-4a5a-0901-e5ac4751c833', '0c00d9ba-649d-7703-a810-cc91ad82c677', 1, 'A szögfelezők metszéspontja egybeesik a súlyponttal', false),
('44206a16-c4a3-0292-5938-53690322f7aa', '0c00d9ba-649d-7703-a810-cc91ad82c677', 2, 'A háromszög területe a három oldal szorzata', false),
('6f9719c4-7980-2c96-a3fc-677557fce9a4', '0c00d9ba-649d-7703-a810-cc91ad82c677', 3, 'Ha egy egyenes metszi a háromszög oldalait (vagy meghosszabbításait) A₁, B₁, C₁ pontokban, akkor (AC₁/C₁B) · (BA₁/A₁C) · (CB₁/B₁A) = 1 (előjeles hosszakkal −1)', true),
('7194c033-1ebf-5802-4bc2-e5013035f83c', '0c00d9ba-649d-7703-a810-cc91ad82c677', 4, 'Három egyenes mindig egy pontban metszi egymást', false),
('0712bc30-c7a2-6b1d-2df4-237ff24c71ed', 'a34f8151-3e68-7e23-a971-8368b101c57f', 1, 'Az oldalfelező pontok egy egyenesen vannak', false),
('c98ed149-c4a0-3c70-2320-d7634a521ad0', 'a34f8151-3e68-7e23-a971-8368b101c57f', 2, 'A háromszög három csúcsa egy körön van', false),
('4973ff64-cacf-8b4f-62bf-b7b88423fe8d', 'a34f8151-3e68-7e23-a971-8368b101c57f', 3, 'A beírt kör érinti a körülírt kört', false),
('97d467b0-c971-0215-45cc-83462b6e1718', 'a34f8151-3e68-7e23-a971-8368b101c57f', 4, 'Az oldalfelező pontok, a magasságok talppontjai és a csúcsokat a magasságponttal összekötő szakaszok felezőpontjai egy körön vannak', true);
insert into public.oral_topics (slug, name, description, sort_order) values ('tergeometria', 'Térgeometria', 'Testek felszíne és térfogata, szögek, szabályos testek, forgástestek, hasonlóság térben.', 9)
on conflict (slug) do update set name = excluded.name, description = excluded.description, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '5d533039-1e27-d333-fbad-03c3301fed13', id, 'fogalom', 'Mit nevezünk szabályos testnek (platóni testnek)?', null, 'Pontosan öt ilyen test létezik: tetraéder, kocka, oktaéder, dodekaéder, ikozaéder.', 1 from public.oral_topics where slug = 'tergeometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '5fe01a75-41d7-3daa-acc8-fa5d238a3430', id, 'tetel', 'Hány szabályos test (platóni test) létezik?', null, 'Tetraéder, kocka (hexaéder), oktaéder, dodekaéder és ikozaéder.', 2 from public.oral_topics where slug = 'tergeometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '8badfcac-9776-f9ee-51cd-5014c9154694', id, 'tetel', 'Mit mond ki az Euler-féle poliédertétel konvex testre?', null, 'Kockánál C = 8, É = 12, L = 6, tehát 8 − 12 + 6 = 2.', 3 from public.oral_topics where slug = 'tergeometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'a96c7e7a-dc05-849d-3665-cb32c97a935e', id, 'keplet', 'Mennyi egy kocka felszíne és térfogata, ha éle a?', null, 'A kocka 6 négyzetlapból áll, mindegyiknek a² a területe.', 4 from public.oral_topics where slug = 'tergeometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'aa23aabd-4dc9-ee9d-16da-78325f1a8b9d', id, 'keplet', 'Mennyi a kocka testátlója a él esetén?', null, 'Az alap átlója a√2, a testátló √(a² + 2a²) = a√3.', 5 from public.oral_topics where slug = 'tergeometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'c4dae136-dbf0-04cf-63f3-9dfaa875a9ba', id, 'keplet', 'Mennyi a kocka lapátlója a él esetén?', null, 'Pitagorasz-tétel a lap oldalaira: √(a² + a²) = a√2.', 6 from public.oral_topics where slug = 'tergeometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '49f92dd2-d549-291e-b41e-686b1a07a566', id, 'keplet', 'Mennyi a téglatest testátlója, ha élei a, b, c?', null, 'A Pitagorasz-tételt kétszer alkalmazzuk.', 7 from public.oral_topics where slug = 'tergeometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '25c60b06-d4c7-4c5b-1eb4-355bf0dfe049', id, 'keplet', 'Mennyi a téglatest felszíne és térfogata?', null, 'A téglatest hat lapja három egybevágó párt alkot.', 8 from public.oral_topics where slug = 'tergeometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '795793e6-b633-194d-c8e0-96a05ae3d600', id, 'keplet', 'Mi a hasáb térfogata?', null, 'A Tₐ az alap területe, m a magasság.', 9 from public.oral_topics where slug = 'tergeometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '65bec964-d461-c64e-16b9-0c9c555521cd', id, 'keplet', 'Mi a gúla térfogata?', null, 'A gúla térfogata az azonos alapú és magasságú hasáb harmada.', 10 from public.oral_topics where slug = 'tergeometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '4f8a673e-8ec0-8d81-f81d-f2fa78ee185c', id, 'keplet', 'Mennyi a négyzet alapú egyenes gúla térfogata, ha az alapél 6 és a magasság 4?', null, 'V = 6² · 4 / 3 = 48.', 11 from public.oral_topics where slug = 'tergeometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '37860afb-3f9a-8554-32fe-90e47963c5cc', id, 'keplet', 'Mi a henger térfogata és palástjának területe?', null, 'A palást kiterített téglalap, oldalai 2πr és m.', 12 from public.oral_topics where slug = 'tergeometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '279a0e7c-86ea-8e8b-5f48-7ab40cdf252e', id, 'keplet', 'Mi a henger felszíne?', null, 'A felszín = 2 alapkör + palást = 2πr² + 2πrm.', 13 from public.oral_topics where slug = 'tergeometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '7db19e18-a69f-377a-4e1a-33cd8edaecf0', id, 'keplet', 'Mi a kúp térfogata?', null, 'A kúp térfogata az azonos alapú és magasságú henger harmada.', 14 from public.oral_topics where slug = 'tergeometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '7c843db9-9045-0c31-295c-f16b2c0a9619', id, 'keplet', 'Mi a kúp palástjának területe (l az alkotó)?', null, 'A kiterített palást r sugarú ív és l sugarú körcikk.', 15 from public.oral_topics where slug = 'tergeometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '684acc12-1f4c-c6a4-1509-37dfa486b54a', id, 'keplet', 'Mi a kúp felszíne?', null, 'A felszín = alapkör + palást = πr² + πrl.', 16 from public.oral_topics where slug = 'tergeometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '4815c610-45b4-a3ea-94cf-5af737a0da1a', id, 'keplet', 'Mennyi az alkotó hossza, ha a kúp sugara 3 és magassága 4?', null, 'l = √(r² + m²) = √(9 + 16) = 5.', 17 from public.oral_topics where slug = 'tergeometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '2ac565e8-172a-035b-4e7d-18371e241aa8', id, 'keplet', 'Mi a gömb térfogata?', null, 'A gömb térfogata (4/3)πr³.', 18 from public.oral_topics where slug = 'tergeometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '7fe8bb54-899d-5823-95fe-8bead043a955', id, 'keplet', 'Mi a gömb felszíne?', null, 'A gömb felszíne a főkör területének négyszerese.', 19 from public.oral_topics where slug = 'tergeometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '32ab7ce1-bf45-d326-3e68-4b67d1b015ea', id, 'keplet', 'Mennyi egy 3 egység sugarú gömb térfogata?', null, 'V = 4π · 27 / 3 = 36π.', 20 from public.oral_topics where slug = 'tergeometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'fb541a16-dac0-3e6b-62d5-1b5b2d9e4722', id, 'keplet', 'Mi a csonkakúp térfogata (R, r az alapkörök sugara, m a magasság)?', null, 'Ha r = 0, kúp térfogatát kapjuk, R = r esetén pedig a henger térfogatát.', 21 from public.oral_topics where slug = 'tergeometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'b94ad71e-095a-13e2-5988-ad769138a156', id, 'keplet', 'Mi a csonkagúla térfogata (T₁, T₂ az alapok területe, m a magasság)?', null, 'Ha T₂ = 0, akkor a gúla térfogatát kapjuk.', 22 from public.oral_topics where slug = 'tergeometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '8a763cd8-5422-286a-c38c-0524d2aa4b9d', id, 'fogalom', 'Mit nevezünk egyenes hasábnak?', null, 'Az egyenes hasáb oldallapjai téglalapok.', 23 from public.oral_topics where slug = 'tergeometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '21f6e5f7-435e-43b3-7e52-9c6b3ee29815', id, 'fogalom', 'Mit nevezünk szabályos gúlának?', null, 'A szabályos gúla oldallapjai egybevágó egyenlő szárú háromszögek.', 24 from public.oral_topics where slug = 'tergeometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'd17c217d-cda1-7526-ffed-9ec43769a408', id, 'fogalom', 'Mi két kitérő egyenes?', null, 'Kitérő egyenesek nem fekszenek közös síkban.', 25 from public.oral_topics where slug = 'tergeometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'fbcc5cb7-0218-cdf0-b52d-7b7e6b2ef0bc', id, 'fogalom', 'Mit nevezünk egy egyenes és egy sík hajlásszögének?', null, 'A hajlásszög a megfelelő szögek közül a legkisebb.', 26 from public.oral_topics where slug = 'tergeometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '1dbec569-dfb7-75a8-c538-6b02492b3137', id, 'fogalom', 'Mit nevezünk két sík hajlásszögének?', null, 'Két síknak a közös élére merőleges síkmetszetekben vett szögét mérjük.', 27 from public.oral_topics where slug = 'tergeometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '6dc2ff45-0bfc-533c-eccf-5e7e15a02e2f', id, 'tetel', 'Mikor merőleges egy egyenes egy síkra?', null, 'Elég két, metsző egyenesre való merőlegesség.', 28 from public.oral_topics where slug = 'tergeometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '5e96f430-2dfa-21b9-86ba-781a50c1c2a9', id, 'tetel', 'Mit állít a három merőleges tétele?', null, 'A három merőleges tétele a szögek és távolságok számolását segíti.', 29 from public.oral_topics where slug = 'tergeometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '4c3dd1aa-da94-0d22-9844-37bd27548cba', id, 'keplet', 'Mennyi a szabályos tetraéder (a élű) magassága?', null, 'A magasság az alap súlypontjából induló merőleges: m = √(a² − (a√3/3)²) = a√6/3.', 30 from public.oral_topics where slug = 'tergeometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'e84b3bba-2800-deec-ba37-2257aef050cb', id, 'keplet', 'Mennyi a szabályos tetraéder (a élű) térfogata?', null, 'V = Tₐ · m / 3 = (a²√3/4) · (a√6/3) / 3 = a³√2/12.', 31 from public.oral_topics where slug = 'tergeometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'de08a489-95ec-75cd-e4c1-4cc4f636151b', id, 'keplet', 'Hány csúcsa, éle és lapja van a kockának?', null, 'Az Euler-tétel: 8 − 12 + 6 = 2.', 32 from public.oral_topics where slug = 'tergeometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'e871adad-1152-f782-eb4f-58dc7b7a6ecb', id, 'keplet', 'Hány csúcsa, éle és lapja van az oktaédernek?', null, 'Az oktaéder nyolc szabályos háromszög lapból áll. Euler: 6 − 12 + 8 = 2.', 33 from public.oral_topics where slug = 'tergeometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '19319f8b-8731-55a3-ed47-6a7d77bf3515', id, 'keplet', 'Hogyan változik a térfogat, ha a testet λ arányban nagyítjuk?', null, 'A hosszak λ-szorosra, a felszín λ²-szeresére, a térfogat λ³-szorosára változik.', 34 from public.oral_topics where slug = 'tergeometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '24e46efa-a046-d866-3fd7-3b5164a79394', id, 'keplet', 'Hogyan változik a felszín, ha a testet λ arányban nagyítjuk?', null, 'A felszín két hosszúság szorzata jellegű mennyiség.', 35 from public.oral_topics where slug = 'tergeometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '0069bed9-dc5f-36e4-2093-7625fecfec62', id, 'keplet', 'Mennyi a gömbbe írt kocka éle, ha a gömb sugara R?', null, 'A kocka testátlója a gömb átmérője: a√3 = 2R.', 36 from public.oral_topics where slug = 'tergeometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '7248f115-9303-7f77-0269-fd16155f1fb7', id, 'keplet', 'Mennyi a kockába írt gömb sugara, ha a kocka éle a?', null, 'A beírt gömb átmérője egyenlő a kocka élével.', 37 from public.oral_topics where slug = 'tergeometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'aab7a2ce-ac04-b435-5408-c3f2bc8150ec', id, 'keplet', 'Mi a gömbsüveg térfogata (m magasság, R gömbsugár)?', null, 'Gömbsüveg: gömb egy síkkal elmetszett kisebb része.', 38 from public.oral_topics where slug = 'tergeometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '1ad01357-3727-895e-0b78-4b5f02db2aaa', id, 'keplet', 'Mi a gömbsüveg felszíne (palástja) (m magasság, R gömbsugár)?', null, 'A gömbsüveg palástja a gömb felszínének m/(2R)-ed része.', 39 from public.oral_topics where slug = 'tergeometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '981f34bd-c42f-47f4-6d68-d90b82834573', id, 'bizonyitas', 'Hogyan indokolható, hogy a háromszög alapú gúla térfogata az azonos alapú és magasságú hasáb térfogatának harmada?', null, 'A felbontásban a három gúla közös csúcsa a hasáb egyik csúcsa, és páronként egyenlő alapterületű, egyenlő magasságú gúlák adódnak.', 40 from public.oral_topics where slug = 'tergeometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '249e0c04-1c0b-7231-3383-cac81d6a8608', id, 'bizonyitas', 'Hogyan bizonyítható a gömb térfogata a Cavalieri-elvvel?', null, 'A h magasságban a félgömb metszete π(R² − h²), a kivágott kúpos henger gyűrűjéé ugyanennyi. A félgömb térfogata tehát a henger és a kúp térfogatának különbsége.', 41 from public.oral_topics where slug = 'tergeometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'c7483244-aac7-d678-37a1-c29905b6f50b', id, 'keplet', 'Egy szabályos háromoldalú gúla alapéle 6, oldaléle 5. Mennyi a gúla magassága?', null, 'Az alapháromszög súlypontja a csúcstól 2√3 távolságra van, így m = √(25 − 12) = √13.', 42 from public.oral_topics where slug = 'tergeometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'f6c47dcb-7c1d-9c5a-bae2-5db224a1eeb8', id, 'fogalom', 'Mi a forgástest?', null, 'Forgástest például a henger, a kúp és a gömb.', 43 from public.oral_topics where slug = 'tergeometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'b9a31d96-c6f1-69e6-be94-6335a7754326', id, 'keplet', 'Milyen forgástestet kapunk, ha egy derékszögű háromszöget az egyik befogója körül forgatunk?', null, 'A forgástengely a magasság, a másik befogó az alapkör sugara.', 44 from public.oral_topics where slug = 'tergeometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'd92c1bce-3002-59cf-1ec6-16f8137849f1', id, 'keplet', 'Milyen forgástestet kapunk, ha egy téglalapot az egyik oldala körül forgatunk?', null, 'A szemközti oldal a palást alkotója, az érintkező oldalak az alapkörök sugarai.', 45 from public.oral_topics where slug = 'tergeometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '1161e3cc-eeae-43ec-cfda-69ce13f28a56', id, 'bizonyitas', 'Hogyan bizonyítható, hogy a kocka testátlója a√3?', null, 'A Pitagorasz-tétel kétszeri alkalmazása.', 46 from public.oral_topics where slug = 'tergeometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '129a23ed-575d-bfad-ab98-5b26559cd66e', id, 'bizonyitas', 'Hogyan bizonyítható az Euler-poliédertétel kockára?', null, 'Kockánál egyszerű számlálással ellenőrizhető.', 47 from public.oral_topics where slug = 'tergeometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '80c26909-caaf-d72e-ff5a-e5b2f64546a8', id, 'bizonyitas', 'Hogyan bizonyítható, hogy a henger palástja kiterítve téglalap, területe 2πrm?', null, 'A téglalap egyik oldala az alapkör kerülete.', 48 from public.oral_topics where slug = 'tergeometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'd11ffd90-1455-f809-ca54-3ec9cb1c082b', id, 'bizonyitas', 'Hogyan bizonyítható, hogy a kúp palástjának területe πrl?', null, 'A körcikk területe az ívhossz és a sugár szorzatának fele.', 49 from public.oral_topics where slug = 'tergeometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '08fed48c-c4b0-27c0-3b42-2bbfcf3eea57', id, 'bizonyitas', 'Hogyan bizonyítható, hogy a gömb felszíne 4πr²?', null, 'Egyúttal megfelel a térfogat r szerinti deriváltjának: (4πr³/3)′ = 4πr².', 50 from public.oral_topics where slug = 'tergeometria'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
delete from public.oral_question_options where question_id in ('5d533039-1e27-d333-fbad-03c3301fed13','5fe01a75-41d7-3daa-acc8-fa5d238a3430','8badfcac-9776-f9ee-51cd-5014c9154694','a96c7e7a-dc05-849d-3665-cb32c97a935e','aa23aabd-4dc9-ee9d-16da-78325f1a8b9d','c4dae136-dbf0-04cf-63f3-9dfaa875a9ba','49f92dd2-d549-291e-b41e-686b1a07a566','25c60b06-d4c7-4c5b-1eb4-355bf0dfe049','795793e6-b633-194d-c8e0-96a05ae3d600','65bec964-d461-c64e-16b9-0c9c555521cd','4f8a673e-8ec0-8d81-f81d-f2fa78ee185c','37860afb-3f9a-8554-32fe-90e47963c5cc','279a0e7c-86ea-8e8b-5f48-7ab40cdf252e','7db19e18-a69f-377a-4e1a-33cd8edaecf0','7c843db9-9045-0c31-295c-f16b2c0a9619','684acc12-1f4c-c6a4-1509-37dfa486b54a','4815c610-45b4-a3ea-94cf-5af737a0da1a','2ac565e8-172a-035b-4e7d-18371e241aa8','7fe8bb54-899d-5823-95fe-8bead043a955','32ab7ce1-bf45-d326-3e68-4b67d1b015ea','fb541a16-dac0-3e6b-62d5-1b5b2d9e4722','b94ad71e-095a-13e2-5988-ad769138a156','8a763cd8-5422-286a-c38c-0524d2aa4b9d','21f6e5f7-435e-43b3-7e52-9c6b3ee29815','d17c217d-cda1-7526-ffed-9ec43769a408','fbcc5cb7-0218-cdf0-b52d-7b7e6b2ef0bc','1dbec569-dfb7-75a8-c538-6b02492b3137','6dc2ff45-0bfc-533c-eccf-5e7e15a02e2f','5e96f430-2dfa-21b9-86ba-781a50c1c2a9','4c3dd1aa-da94-0d22-9844-37bd27548cba','e84b3bba-2800-deec-ba37-2257aef050cb','de08a489-95ec-75cd-e4c1-4cc4f636151b','e871adad-1152-f782-eb4f-58dc7b7a6ecb','19319f8b-8731-55a3-ed47-6a7d77bf3515','24e46efa-a046-d866-3fd7-3b5164a79394','0069bed9-dc5f-36e4-2093-7625fecfec62','7248f115-9303-7f77-0269-fd16155f1fb7','aab7a2ce-ac04-b435-5408-c3f2bc8150ec','1ad01357-3727-895e-0b78-4b5f02db2aaa','981f34bd-c42f-47f4-6d68-d90b82834573','249e0c04-1c0b-7231-3383-cac81d6a8608','c7483244-aac7-d678-37a1-c29905b6f50b','f6c47dcb-7c1d-9c5a-bae2-5db224a1eeb8','b9a31d96-c6f1-69e6-be94-6335a7754326','d92c1bce-3002-59cf-1ec6-16f8137849f1','1161e3cc-eeae-43ec-cfda-69ce13f28a56','129a23ed-575d-bfad-ab98-5b26559cd66e','80c26909-caaf-d72e-ff5a-e5b2f64546a8','d11ffd90-1455-f809-ca54-3ec9cb1c082b','08fed48c-c4b0-27c0-3b42-2bbfcf3eea57');
insert into public.oral_question_options (id, question_id, position, text, is_correct) values
('b2b16d14-04b8-e826-4c3f-3a9b7f2b1136', '5d533039-1e27-d333-fbad-03c3301fed13', 1, 'Olyan testet, amelynek minden lapja négyzet', false),
('8c1d57ec-89ad-d381-22fa-536213d8ee60', '5d533039-1e27-d333-fbad-03c3301fed13', 2, 'Olyan testet, amelynek minden éle egyenlő hosszú', false),
('a2ac1d96-3511-5807-fb92-1a64169b7e3b', '5d533039-1e27-d333-fbad-03c3301fed13', 3, 'Olyan testet, amelynek lapjai háromszögek', false),
('e5430b87-2e9b-efd9-71d2-a94b19870ed3', '5d533039-1e27-d333-fbad-03c3301fed13', 4, 'Olyan konvex testet, amelynek lapjai egybevágó szabályos sokszögek, és minden csúcsban ugyanannyi él találkozik', true),
('16514e93-9f12-22c6-5906-9724cc5ecb24', '5fe01a75-41d7-3daa-acc8-fa5d238a3430', 1, 'Öt', true),
('575ebdfc-4af6-790c-9a53-7f80efb6cfa3', '5fe01a75-41d7-3daa-acc8-fa5d238a3430', 2, 'Négy', false),
('dc9a6a7c-50ad-a54e-b192-bde30c6dd536', '5fe01a75-41d7-3daa-acc8-fa5d238a3430', 3, 'Hat', false),
('ee400db0-18c9-dc59-de2c-56c073008b0b', '5fe01a75-41d7-3daa-acc8-fa5d238a3430', 4, 'Végtelen sok', false),
('c3560ea8-6932-e274-fa7a-7071e03125c6', '8badfcac-9776-f9ee-51cd-5014c9154694', 1, 'C + É + L = 2', false),
('6853561c-4bd8-6578-4749-55731a99857e', '8badfcac-9776-f9ee-51cd-5014c9154694', 2, 'C − É − L = 2', false),
('02beedfc-72ae-fa93-827f-e67a33218ed7', '8badfcac-9776-f9ee-51cd-5014c9154694', 3, 'C + L − É = 0', false),
('f32ab27a-f825-f4aa-f1a6-2147fa42ba8f', '8badfcac-9776-f9ee-51cd-5014c9154694', 4, 'A csúcsok, élek és lapok száma között: C − É + L = 2', true),
('e10dca92-5d75-2c74-3d97-f66f0b0abc49', 'a96c7e7a-dc05-849d-3665-cb32c97a935e', 1, 'A = 4a² és V = a³', false),
('3b2a8736-2653-066b-9680-7fe9c92ae47e', 'a96c7e7a-dc05-849d-3665-cb32c97a935e', 2, 'A = 6a² és V = 3a', false),
('f0a29888-0db7-e064-ae0a-0cc67813fb01', 'a96c7e7a-dc05-849d-3665-cb32c97a935e', 3, 'A = 6a és V = a³', false),
('6ac3d41c-07fc-b5f5-1a44-55bf9b618c35', 'a96c7e7a-dc05-849d-3665-cb32c97a935e', 4, 'A = 6a² és V = a³', true),
('b239559f-c9df-9d17-87a9-52fe6559e35c', 'aa23aabd-4dc9-ee9d-16da-78325f1a8b9d', 1, 'a√3', true),
('d849994e-f428-d13c-87df-9c36d64e64c0', 'aa23aabd-4dc9-ee9d-16da-78325f1a8b9d', 2, 'a√2', false),
('03459480-92ec-26b7-c99a-e808339ceaed', 'aa23aabd-4dc9-ee9d-16da-78325f1a8b9d', 3, '2a', false),
('ac97b47a-4a89-9ea0-cfae-a1ccbfa3bd1b', 'aa23aabd-4dc9-ee9d-16da-78325f1a8b9d', 4, 'a/√3', false),
('6bb2cbe0-e59e-c929-72b1-5c2936e40203', 'c4dae136-dbf0-04cf-63f3-9dfaa875a9ba', 1, 'a√3', false),
('3a6ce086-25ef-21b0-d7d1-5da7450f5825', 'c4dae136-dbf0-04cf-63f3-9dfaa875a9ba', 2, '2a', false),
('900e98bb-c056-c2f0-3e7b-907dee7dbf8c', 'c4dae136-dbf0-04cf-63f3-9dfaa875a9ba', 3, 'a/√2', false),
('978857b4-b5cd-905f-9108-be3ab51b945f', 'c4dae136-dbf0-04cf-63f3-9dfaa875a9ba', 4, 'a√2', true),
('3e990c49-2d1c-5f63-208a-38e7bc90a672', '49f92dd2-d549-291e-b41e-686b1a07a566', 1, '√(a² + b² + c²)', true),
('f7647ab6-fff1-2961-172a-5acf0e86146a', '49f92dd2-d549-291e-b41e-686b1a07a566', 2, 'a + b + c', false),
('8f4be18b-01a1-6c8c-165b-6af5d2616169', '49f92dd2-d549-291e-b41e-686b1a07a566', 3, '√(a + b + c)', false),
('f4320a25-4e87-300c-7a77-b16ee8a2037e', '49f92dd2-d549-291e-b41e-686b1a07a566', 4, '√(a² + b²) + c', false),
('e4794699-ed99-6883-44db-a05a536ba4ac', '25c60b06-d4c7-4c5b-1eb4-355bf0dfe049', 1, 'A = ab + bc + ac és V = abc', false),
('30b4aa31-e1ac-20b5-0b13-888eecbf2bc2', '25c60b06-d4c7-4c5b-1eb4-355bf0dfe049', 2, 'A = 2(a + b + c) és V = abc', false),
('7ebf6c9f-997f-57f0-ae94-6d0327be95a8', '25c60b06-d4c7-4c5b-1eb4-355bf0dfe049', 3, 'A = 2(ab + bc + ac) és V = a + b + c', false),
('1aeabf29-9842-4abb-7b95-1c9085f5a64b', '25c60b06-d4c7-4c5b-1eb4-355bf0dfe049', 4, 'A = 2(ab + bc + ac) és V = abc', true),
('73399969-26c0-1e6c-ba58-f6b005950da7', '795793e6-b633-194d-c8e0-96a05ae3d600', 1, 'V = Tₐ + m', false),
('1ad3f493-a273-b4c1-36b2-80e1a0bef379', '795793e6-b633-194d-c8e0-96a05ae3d600', 2, 'V = 2Tₐ · m', false),
('4ee3373e-3722-74a2-c43a-b92788f9c6f9', '795793e6-b633-194d-c8e0-96a05ae3d600', 3, 'V = Tₐ · m', true),
('37b922da-5e21-65da-8c07-c32e90ca59f8', '795793e6-b633-194d-c8e0-96a05ae3d600', 4, 'V = Tₐ · m / 3', false),
('b57933bf-0256-5b17-2928-0c3cd177476b', '65bec964-d461-c64e-16b9-0c9c555521cd', 1, 'V = Tₐ · m / 2', false),
('ff894bb3-d01a-d342-7df4-7990a0b45ab3', '65bec964-d461-c64e-16b9-0c9c555521cd', 2, 'V = (Tₐ + m) / 3', false),
('bfe24b4a-ca3f-f51f-50e5-a8962ee89d93', '65bec964-d461-c64e-16b9-0c9c555521cd', 3, 'V = Tₐ · m / 3', true),
('08348e71-2c3f-2b19-4fe9-fa183e4e9044', '65bec964-d461-c64e-16b9-0c9c555521cd', 4, 'V = Tₐ · m', false),
('ea265efc-5db7-76f2-495e-ee8d4d37bd3d', '4f8a673e-8ec0-8d81-f81d-f2fa78ee185c', 1, '24', false),
('e6f41ce1-51f4-604a-f5b0-fc8a06be7fae', '4f8a673e-8ec0-8d81-f81d-f2fa78ee185c', 2, '72', false),
('98dd8cb8-4c08-303d-b37a-67024ae78268', '4f8a673e-8ec0-8d81-f81d-f2fa78ee185c', 3, '48', true),
('87ecde09-0982-57bb-e26b-9aa428c17956', '4f8a673e-8ec0-8d81-f81d-f2fa78ee185c', 4, '144', false),
('532f0ed9-dbca-78da-7aaa-7d801415a1c3', '37860afb-3f9a-8554-32fe-90e47963c5cc', 1, 'V = πr²m és P = 2πrm', true),
('1b0e9375-b1a9-55db-4890-3c0b08b1f3ef', '37860afb-3f9a-8554-32fe-90e47963c5cc', 2, 'V = πr²m és P = πrm', false),
('4f198c74-b7c2-7bb8-29e9-edb055570887', '37860afb-3f9a-8554-32fe-90e47963c5cc', 3, 'V = πrm és P = 2πr²', false),
('3028be70-d16d-810f-1373-ab1beda364fd', '37860afb-3f9a-8554-32fe-90e47963c5cc', 4, 'V = 2πrm és P = πr²m', false),
('3026ed15-5da2-2098-7103-fb0bf34f074a', '279a0e7c-86ea-8e8b-5f48-7ab40cdf252e', 1, 'A = 2πr + 2πrm', false),
('71db7916-a6b1-9958-5c82-2096404f78a0', '279a0e7c-86ea-8e8b-5f48-7ab40cdf252e', 2, 'A = 2πr(r + m)', true),
('6e1b871e-ab24-13b7-98ac-542dc8f0b137', '279a0e7c-86ea-8e8b-5f48-7ab40cdf252e', 3, 'A = πr(r + m)', false),
('aba9a453-8aee-9635-3078-d8ef882af551', '279a0e7c-86ea-8e8b-5f48-7ab40cdf252e', 4, 'A = 2πr²m', false),
('b88759ff-c2cd-2357-1321-7dc147e97d84', '7db19e18-a69f-377a-4e1a-33cd8edaecf0', 1, 'V = πrm / 3', false),
('6be77f56-b2a0-b7fe-8215-9df0391feef8', '7db19e18-a69f-377a-4e1a-33cd8edaecf0', 2, 'V = πr² · l / 3', false),
('a40f6639-2e7e-c3c8-8d33-1d90cdeb5d00', '7db19e18-a69f-377a-4e1a-33cd8edaecf0', 3, 'V = πr²m / 3', true),
('a03f8db7-0c8c-d53b-66ed-1461ea9c0c2b', '7db19e18-a69f-377a-4e1a-33cd8edaecf0', 4, 'V = πr²m', false),
('4ecc2f99-4cb6-b10f-7097-0d658258a028', '7c843db9-9045-0c31-295c-f16b2c0a9619', 1, 'P = πl²', false),
('947f531f-2eba-bada-02f8-e8266d86867e', '7c843db9-9045-0c31-295c-f16b2c0a9619', 2, 'P = πrl', true),
('6b231c4f-e75b-abde-2b0e-dfff686b0462', '7c843db9-9045-0c31-295c-f16b2c0a9619', 3, 'P = 2πrl', false),
('6fc1da80-3e5a-07c7-bee0-1875ca4d9788', '7c843db9-9045-0c31-295c-f16b2c0a9619', 4, 'P = πr²l', false),
('22182f48-f20d-079d-0467-be68107ba58f', '684acc12-1f4c-c6a4-1509-37dfa486b54a', 1, 'A = πr(r + l)', true),
('cff400b6-4c39-a967-3518-830dd19bbfc7', '684acc12-1f4c-c6a4-1509-37dfa486b54a', 2, 'A = πr(r + m)', false),
('d4718874-0111-8b92-3c7f-01b0e9722bd5', '684acc12-1f4c-c6a4-1509-37dfa486b54a', 3, 'A = 2πr(r + l)', false),
('b1a17d51-4b0e-195c-0d8c-d5f3c39e00f7', '684acc12-1f4c-c6a4-1509-37dfa486b54a', 4, 'A = πr² + 2πrl', false),
('ca79765a-6d29-8724-7bcb-444a7404a17e', '4815c610-45b4-a3ea-94cf-5af737a0da1a', 1, '5', true),
('0f4d5fd8-03ed-6fe9-8138-bcd3566d1d18', '4815c610-45b4-a3ea-94cf-5af737a0da1a', 2, '7', false),
('7bdd8bbf-daee-d23c-14a4-d188dde1f737', '4815c610-45b4-a3ea-94cf-5af737a0da1a', 3, '√7', false),
('7c6848fb-7fdb-0c11-6a8e-f0b81c902d7e', '4815c610-45b4-a3ea-94cf-5af737a0da1a', 4, '12', false),
('21cfb031-872a-0bf7-1aa2-e6cf7bb1927c', '2ac565e8-172a-035b-4e7d-18371e241aa8', 1, 'V = 4πr³', false),
('0be35d60-dc0c-387b-5e99-c209b58b928d', '2ac565e8-172a-035b-4e7d-18371e241aa8', 2, 'V = πr³ / 3', false),
('27ae65f2-12b8-28d8-a5e4-285939c751a3', '2ac565e8-172a-035b-4e7d-18371e241aa8', 3, 'V = 4πr³ / 3', true),
('3734bd46-9b36-5316-198c-66f5f982ddae', '2ac565e8-172a-035b-4e7d-18371e241aa8', 4, 'V = 4πr² / 3', false),
('42e89e90-5f6c-ddf4-228e-fd63d0ce301c', '7fe8bb54-899d-5823-95fe-8bead043a955', 1, 'A = 2πr²', false),
('ebea3fa4-7067-d8b6-2d38-e323d29e888f', '7fe8bb54-899d-5823-95fe-8bead043a955', 2, 'A = 4πr³ / 3', false),
('d7bb1f2d-31fa-1051-3c9e-90f3fac9bc14', '7fe8bb54-899d-5823-95fe-8bead043a955', 3, 'A = πr²', false),
('2535d112-b3b7-25f9-b08e-11f706bcbdd1', '7fe8bb54-899d-5823-95fe-8bead043a955', 4, 'A = 4πr²', true),
('bd8362e2-ea62-a8a0-9c51-b73bb9c093c0', '32ab7ce1-bf45-d326-3e68-4b67d1b015ea', 1, '36π', true),
('ab6f59c6-979b-44d8-e298-5b2acf83285b', '32ab7ce1-bf45-d326-3e68-4b67d1b015ea', 2, '12π', false),
('766a6682-4755-6e16-a417-1bcb9d336017', '32ab7ce1-bf45-d326-3e68-4b67d1b015ea', 3, '108π', false),
('362086ee-09aa-85c0-1bf4-3caa041b2579', '32ab7ce1-bf45-d326-3e68-4b67d1b015ea', 4, '27π', false),
('4e01fafc-d39f-bae2-bc52-d7fc3bd50bf6', 'fb541a16-dac0-3e6b-62d5-1b5b2d9e4722', 1, 'V = πm(R² + r²) / 3', false),
('5f0bccfb-d172-3261-fa03-585a1a0722a7', 'fb541a16-dac0-3e6b-62d5-1b5b2d9e4722', 2, 'V = πm(R + r)² / 3', false),
('661d5605-c614-600e-148a-f07e2a76b0ac', 'fb541a16-dac0-3e6b-62d5-1b5b2d9e4722', 3, 'V = πm(R² + Rr + r²)', false),
('53f0ff92-6ebf-f000-1ac4-89f7000faae7', 'fb541a16-dac0-3e6b-62d5-1b5b2d9e4722', 4, 'V = πm(R² + Rr + r²) / 3', true),
('9c9759f9-4574-6d8d-39eb-ef873d9f0d04', 'b94ad71e-095a-13e2-5988-ad769138a156', 1, 'V = m(T₁ + √(T₁T₂) + T₂) / 3', true),
('7442a91c-1e7f-b3f4-bef9-995704bf889b', 'b94ad71e-095a-13e2-5988-ad769138a156', 2, 'V = m(T₁ + T₂) / 3', false),
('9f6ce586-d85e-d48e-4e4c-38aa1f6eaf73', 'b94ad71e-095a-13e2-5988-ad769138a156', 3, 'V = m(T₁ + T₂) / 2', false),
('c09a76bc-8a2b-d016-c71d-858434a31120', 'b94ad71e-095a-13e2-5988-ad769138a156', 4, 'V = m(T₁ + √(T₁T₂) + T₂)', false),
('0310cee2-6a89-4b7f-d0e1-99b5d3a4c40a', '8a763cd8-5422-286a-c38c-0524d2aa4b9d', 1, 'Olyan hasábot, amelynek alaplapja szabályos sokszög', false),
('60f88583-82dc-b25a-d098-1437ddb8b14e', '8a763cd8-5422-286a-c38c-0524d2aa4b9d', 2, 'Olyan hasábot, amelynek minden éle egyenlő', false),
('258714c0-bfe4-29b2-05fd-b9df3f903146', '8a763cd8-5422-286a-c38c-0524d2aa4b9d', 3, 'Olyan hasábot, amelynek minden lapja téglalap', false),
('56a073b3-0683-bdc8-9e3a-85d267ad4d74', '8a763cd8-5422-286a-c38c-0524d2aa4b9d', 4, 'Olyan hasábot, amelynek oldalélei merőlegesek az alaplapra', true),
('4e1aec44-7a31-35fa-93ea-267d20399784', '21f6e5f7-435e-43b3-7e52-9c6b3ee29815', 1, 'Olyan gúlát, amelynek oldallapjai derékszögű háromszögek', false),
('34894244-88bf-86d9-db2b-8985bd3e3826', '21f6e5f7-435e-43b3-7e52-9c6b3ee29815', 2, 'Olyan gúlát, amelynek alapja szabályos sokszög, és a csúcs vetülete az alap középpontja', true),
('2ef23aed-cf37-c95f-ff3a-5a446eda45b5', '21f6e5f7-435e-43b3-7e52-9c6b3ee29815', 3, 'Olyan gúlát, amelynek minden éle egyenlő', false),
('9932c81e-9bdd-4ab9-3d40-ad7ee5b9d11d', '21f6e5f7-435e-43b3-7e52-9c6b3ee29815', 4, 'Olyan gúlát, amelynek alapja négyzet', false),
('0c1bcf15-26aa-012a-d66d-ee5f2d5b66c6', 'd17c217d-cda1-7526-ffed-9ec43769a408', 1, 'Olyan egyenesek, amelyek egy síkban vannak', false),
('d894eb59-22c6-66cf-2571-ea477a63a574', 'd17c217d-cda1-7526-ffed-9ec43769a408', 2, 'Olyan egyenesek, amelyeknek nincs közös pontjuk és nem párhuzamosak', true),
('e9301b39-236b-282e-3ec9-2701f2d37971', 'd17c217d-cda1-7526-ffed-9ec43769a408', 3, 'Olyan egyenesek, amelyek metszik egymást', false),
('2432de34-9bd2-5852-c8b4-f94366141918', 'd17c217d-cda1-7526-ffed-9ec43769a408', 4, 'Olyan egyenesek, amelyek merőlegesek egymásra', false),
('4e7738d5-ebc8-1ded-b0db-95b2455cbe01', 'fbcc5cb7-0218-cdf0-b52d-7b7e6b2ef0bc', 1, 'Az egyenes és a sík egy tetszőleges egyenese által bezárt szöget', false),
('99f0bd35-0f0b-cc30-3ee5-e023b7053128', 'fbcc5cb7-0218-cdf0-b52d-7b7e6b2ef0bc', 2, 'Az egyenes és a sík metszéspontjában mért derékszöget', false),
('d929a9ad-ba6e-bbf8-4d9b-0d0874a21aa4', 'fbcc5cb7-0218-cdf0-b52d-7b7e6b2ef0bc', 3, 'Az egyenes és a síkra vett merőleges vetülete által bezárt szöget', true),
('424cd896-697a-d0f5-f07c-54ecaac41a74', 'fbcc5cb7-0218-cdf0-b52d-7b7e6b2ef0bc', 4, 'Az egyenes és a sík normálvektora által bezárt szöget', false),
('7672dc47-fd15-032a-9ce6-52f8ec8c9dd3', '1dbec569-dfb7-75a8-c538-6b02492b3137', 1, 'A két sík metszésvonalának és egy sík egyenesének szögét', false),
('5fe1ab06-2ce8-aec4-a5c5-ce4910c6322e', '1dbec569-dfb7-75a8-c538-6b02492b3137', 2, 'A két sík egy-egy tetszőleges egyenese által bezárt szöget', false),
('a0f9fd63-d40c-e109-ab19-023c2280d385', '1dbec569-dfb7-75a8-c538-6b02492b3137', 3, 'A metszésvonalukra merőleges síkmetszet két egyenese által bezárt szöget', true),
('2c56b0d3-e00d-51f8-43f7-46eb99b32c37', '1dbec569-dfb7-75a8-c538-6b02492b3137', 4, 'A két sík normálvektorainak különbségét', false),
('741c518b-2952-67bd-1faa-6b4066f2f6ff', '6dc2ff45-0bfc-533c-eccf-5e7e15a02e2f', 1, 'Ha párhuzamos a sík egy egyenesével', false),
('bee70f2c-191d-26ea-e7d3-397571b524f6', '6dc2ff45-0bfc-533c-eccf-5e7e15a02e2f', 2, 'Ha a síkot metszi', false),
('38208951-fe04-e54a-8485-039d0ada3a48', '6dc2ff45-0bfc-533c-eccf-5e7e15a02e2f', 3, 'Ha merőleges a sík két különböző irányú egyenesére', true),
('726056ef-fe9e-400b-4c94-e3fae1bc8bfe', '6dc2ff45-0bfc-533c-eccf-5e7e15a02e2f', 4, 'Ha merőleges a sík egy egyenesére', false),
('418cc331-35a9-9867-696e-79dadd40b9d8', '5e96f430-2dfa-21b9-86ba-781a50c1c2a9', 1, 'A merőleges és a párhuzamos egyenes ugyanazt jelenti', false),
('3765aaf6-b5fe-f0e6-c0cc-d463812596ea', '5e96f430-2dfa-21b9-86ba-781a50c1c2a9', 2, 'Ha egy egyenes merőleges egy síkra, és a sík egy egyenesére merőleges, akkor a vetületére is merőleges', true),
('faeccc37-bdfc-9449-397d-5721eadbd839', '5e96f430-2dfa-21b9-86ba-781a50c1c2a9', 3, 'Három egyenes mindig merőleges egymásra', false),
('ee873068-1eb1-1255-2cc4-4e5db3fec1a7', '5e96f430-2dfa-21b9-86ba-781a50c1c2a9', 4, 'Három sík mindig egy pontban metszi egymást', false),
('5c1c95bd-bb23-ba23-fa86-1ba75aac95e6', '4c3dd1aa-da94-0d22-9844-37bd27548cba', 1, 'a · √3 / 2', false),
('a0f846a7-84ea-49b0-be3e-2232eeb2d38b', '4c3dd1aa-da94-0d22-9844-37bd27548cba', 2, 'a · √2', false),
('5f6d3b44-1799-003e-c3e7-82b73b84c5e6', '4c3dd1aa-da94-0d22-9844-37bd27548cba', 3, 'a / 3', false),
('2369dbec-0d0e-72ea-31ca-99d208c445f0', '4c3dd1aa-da94-0d22-9844-37bd27548cba', 4, 'a · √(2/3)', true),
('a18cd8a1-ef6e-f33e-de8b-6d3ac5d28ff8', 'e84b3bba-2800-deec-ba37-2257aef050cb', 1, 'a³√3 / 12', false),
('0de10549-1827-dbf2-457f-e36583193014', 'e84b3bba-2800-deec-ba37-2257aef050cb', 2, 'a³ / 6', false),
('a52832ec-1a46-8da7-c2be-b73f48be3132', 'e84b3bba-2800-deec-ba37-2257aef050cb', 3, 'a³√2 / 6', false),
('ee3e46b6-56d1-a0d0-efa1-24a1090963e9', 'e84b3bba-2800-deec-ba37-2257aef050cb', 4, 'a³√2 / 12', true),
('fb3f7239-63a1-88ca-4d2b-aeb765b9a342', 'de08a489-95ec-75cd-e4c1-4cc4f636151b', 1, '8 csúcs, 6 él, 12 lap', false),
('4de53295-6ac6-31e9-089f-c5af2e1ff7ee', 'de08a489-95ec-75cd-e4c1-4cc4f636151b', 2, '12 csúcs, 8 él, 6 lap', false),
('704340eb-3910-c8e9-af36-d4a9d90550f2', 'de08a489-95ec-75cd-e4c1-4cc4f636151b', 3, '8 csúcs, 12 él, 6 lap', true),
('35143168-65e1-e6b7-8eed-2b734c3339e9', 'de08a489-95ec-75cd-e4c1-4cc4f636151b', 4, '6 csúcs, 12 él, 8 lap', false),
('07a66699-c19f-9aa5-1f34-eb9c5a291b55', 'e871adad-1152-f782-eb4f-58dc7b7a6ecb', 1, '6 csúcs, 8 él, 12 lap', false),
('f3aa4022-7ce8-5643-1586-6288f834a815', 'e871adad-1152-f782-eb4f-58dc7b7a6ecb', 2, '4 csúcs, 6 él, 4 lap', false),
('a49d2657-9ad4-77f6-a1a6-03c8dcfcecc0', 'e871adad-1152-f782-eb4f-58dc7b7a6ecb', 3, '6 csúcs, 12 él, 8 lap', true),
('7fb1277b-1529-02a1-c4b0-32e9a2ad2a2c', 'e871adad-1152-f782-eb4f-58dc7b7a6ecb', 4, '8 csúcs, 12 él, 6 lap', false),
('ee10f433-85a2-61d0-31c5-5a328e7a7730', '19319f8b-8731-55a3-ed47-6a7d77bf3515', 1, 'λ²-szeresére', false),
('530f54eb-eeab-e548-4124-7350eceb46bd', '19319f8b-8731-55a3-ed47-6a7d77bf3515', 2, 'λ⁴-szeresére', false),
('7f5ce498-fb3a-235f-44d4-95b6334b2275', '19319f8b-8731-55a3-ed47-6a7d77bf3515', 3, 'λ³-szorosára', true),
('56da6972-67ca-7060-fbe7-001c65e89043', '19319f8b-8731-55a3-ed47-6a7d77bf3515', 4, 'λ-szorosára', false),
('4092f241-5006-191c-3c85-d5f65fe6e9ac', '24e46efa-a046-d866-3fd7-3b5164a79394', 1, '2λ-szorosára', false),
('29da66c0-cbc6-c956-e28a-121cee37bc19', '24e46efa-a046-d866-3fd7-3b5164a79394', 2, 'λ²-szeresére', true),
('b2125f9d-6dc0-f79e-dc15-c66ba9e5ed9a', '24e46efa-a046-d866-3fd7-3b5164a79394', 3, 'λ-szorosára', false),
('b0cab1f5-da1d-0409-5978-a23fadc263b9', '24e46efa-a046-d866-3fd7-3b5164a79394', 4, 'λ³-szorosára', false),
('e247022f-5768-47a4-7e5f-25e4ea139d37', '0069bed9-dc5f-36e4-2093-7625fecfec62', 1, '2R / √3', true),
('f66776cf-b9dc-5fdf-1300-a3ae1f969def', '0069bed9-dc5f-36e4-2093-7625fecfec62', 2, 'R√3', false),
('162b1a3c-e53b-e47f-1ed8-f4ca7f520278', '0069bed9-dc5f-36e4-2093-7625fecfec62', 3, 'R / √3', false),
('50d18191-4461-e5e2-836b-e0c2e29c93aa', '0069bed9-dc5f-36e4-2093-7625fecfec62', 4, '2R√3', false),
('990bff4c-8f60-7616-e8be-8158199e2f6f', '7248f115-9303-7f77-0269-fd16155f1fb7', 1, 'a√3 / 2', false),
('247678a4-da19-c9ce-eea3-6495d32a6fb6', '7248f115-9303-7f77-0269-fd16155f1fb7', 2, 'a√2 / 2', false),
('04c5ec4e-c122-e589-5f4f-62bf9b773cb1', '7248f115-9303-7f77-0269-fd16155f1fb7', 3, 'a / 3', false),
('221e5194-55de-7835-c3a3-c6b23de76b71', '7248f115-9303-7f77-0269-fd16155f1fb7', 4, 'a / 2', true),
('d5d67034-044a-d872-953a-e54e5416e94f', 'aab7a2ce-ac04-b435-5408-c3f2bc8150ec', 1, 'V = πm²(R − m) / 3', false),
('f5fa155a-a534-0fae-3553-6f201adb08b3', 'aab7a2ce-ac04-b435-5408-c3f2bc8150ec', 2, 'V = 2πR²m / 3', false),
('3eaccc7e-dda0-973f-bcee-4cb1ea6e9795', 'aab7a2ce-ac04-b435-5408-c3f2bc8150ec', 3, 'V = πm²(3R − m) / 3', true),
('136f365a-d2b3-4984-6903-67bbeed3c2de', 'aab7a2ce-ac04-b435-5408-c3f2bc8150ec', 4, 'V = πm(3R − m) / 3', false),
('704415dc-268e-27b3-6176-b8368467aef8', '1ad01357-3727-895e-0b78-4b5f02db2aaa', 1, 'P = 2πR²m', false),
('904e6e22-9ed0-bd08-bbf7-11c08756929e', '1ad01357-3727-895e-0b78-4b5f02db2aaa', 2, 'P = 4πRm', false),
('63547b5e-6148-5ac1-ed8f-9a478bee7a2d', '1ad01357-3727-895e-0b78-4b5f02db2aaa', 3, 'P = 2πRm', true),
('e858961e-da02-ed49-451a-de2dd74ec85c', '1ad01357-3727-895e-0b78-4b5f02db2aaa', 4, 'P = πRm', false),
('7a484190-f264-2f13-a69a-e813d9bad91a', '981f34bd-c42f-47f4-6d68-d90b82834573', 1, 'A hasábot három, egyenlő térfogatú háromszög alapú gúlára bontjuk, mert az egyenlő alapterületű és magasságú gúlák térfogata egyenlő', true),
('36500f3b-475e-ea96-910b-412430f99c87', '981f34bd-c42f-47f4-6d68-d90b82834573', 2, 'A hasábot két, egyenlő térfogatú háromszög alapú gúlára bontjuk, mert az egyenlő alapterületű és magasságú gúlák térfogata egyenlő', false),
('37428ca8-e3bb-24cb-4d3d-db2d6f7ab096', '981f34bd-c42f-47f4-6d68-d90b82834573', 3, 'A hasábot négy, egyenlő térfogatú háromszög alapú gúlára bontjuk, mert az egyenlő alapterületű és magasságú gúlák térfogata egyenlő', false),
('1c094782-e808-cd69-f2a4-d28eb3ab0054', '981f34bd-c42f-47f4-6d68-d90b82834573', 4, 'A hasábot három, egyenlő felszínű gúlára bontjuk, mert az egyenlő alapterületű gúlák felszíne egyenlő', false),
('61b4debd-d696-86db-b0b3-dc401f89b3d1', '249e0c04-1c0b-7231-3383-cac81d6a8608', 1, 'A félgömböt az R sugarú, R magas hengerből kivágott kúppal hasonlítjuk össze: azonos magasságban a metszetek területe megegyezik, így V(félgömb) = πR³ + πR³/3 = 4πR³/3', false),
('efd2ada6-0b0f-0205-fdae-f32596c1e561', '249e0c04-1c0b-7231-3383-cac81d6a8608', 2, 'A félgömböt az R sugarú, R magas kúppal hasonlítjuk össze: azonos magasságban a metszetek területe megegyezik, így V(félgömb) = πR³/3', false),
('b318f805-b7f1-5c32-0dbc-145fe576b1a1', '249e0c04-1c0b-7231-3383-cac81d6a8608', 3, 'A félgömböt az R sugarú, R magas hengerből kivágott kúppal hasonlítjuk össze: azonos magasságban a metszetek területe megegyezik, így V(félgömb) = πR³ − πR³/3 = 2πR³/3', true),
('ef3d075c-fe4f-291c-75f4-e2a488a8556f', '249e0c04-1c0b-7231-3383-cac81d6a8608', 4, 'A félgömböt az R sugarú, R magas hengerrel hasonlítjuk össze: azonos magasságban a metszetek területe megegyezik, így V(félgömb) = πR³', false),
('02b37b53-350c-27b9-fa2c-a35db6f2efac', 'c7483244-aac7-d678-37a1-c29905b6f50b', 1, '5', false),
('5a7250e2-1cfd-07a4-797f-ba588688abd7', 'c7483244-aac7-d678-37a1-c29905b6f50b', 2, '4', false),
('d29a91e6-35ad-9442-cb8e-39c9bf57a9bf', 'c7483244-aac7-d678-37a1-c29905b6f50b', 3, '√13', true),
('124d6c5c-470a-238d-36f7-7b39444610a1', 'c7483244-aac7-d678-37a1-c29905b6f50b', 4, '√19', false),
('74f8eec8-c1eb-5c39-ad58-ade8eb98c92e', 'f6c47dcb-7c1d-9c5a-bae2-5db224a1eeb8', 1, 'Egy síkidom egyenes körül való körbeforgatásával keletkező test', true),
('78bbc94e-9bb4-a8f1-d78b-17a9c9c40d20', 'f6c47dcb-7c1d-9c5a-bae2-5db224a1eeb8', 2, 'Olyan test, amelynek minden lapja kör', false),
('78b63f33-095c-2f0d-5b16-49dd7a15464c', 'f6c47dcb-7c1d-9c5a-bae2-5db224a1eeb8', 3, 'Olyan test, amely gömbbe írható', false),
('064f6366-4601-2e9e-3b4d-a7e3549d6256', 'f6c47dcb-7c1d-9c5a-bae2-5db224a1eeb8', 4, 'Olyan test, amelynek keresztmetszete négyzet', false),
('6c6a6e61-1601-4326-40b1-188c0e7d8981', 'b9a31d96-c6f1-69e6-be94-6335a7754326', 1, 'Kúpot', true),
('7115eda6-224e-d42d-ba7c-228260a8ea23', 'b9a31d96-c6f1-69e6-be94-6335a7754326', 2, 'Hengert', false),
('dced9627-f79f-1367-03a2-057ca3644841', 'b9a31d96-c6f1-69e6-be94-6335a7754326', 3, 'Gömböt', false),
('ce6f6c11-1223-c799-24a2-d1aeeb84b83e', 'b9a31d96-c6f1-69e6-be94-6335a7754326', 4, 'Csonkakúpot', false),
('e9f3b0d9-2e83-442c-2b26-a67b7b6beb25', 'd92c1bce-3002-59cf-1ec6-16f8137849f1', 1, 'Csonkakúpot', false),
('50eef81c-b6e1-101e-044c-03bedc5820f2', 'd92c1bce-3002-59cf-1ec6-16f8137849f1', 2, 'Hengert', true),
('d25478c5-ceb2-d16d-f9c6-dfa4e1126fcf', 'd92c1bce-3002-59cf-1ec6-16f8137849f1', 3, 'Kúpot', false),
('b13a0cc2-1f01-8397-dbf1-a299518068a0', 'd92c1bce-3002-59cf-1ec6-16f8137849f1', 4, 'Gömböt', false),
('703e88d3-7ae3-2337-4d23-64a707569d08', '1161e3cc-eeae-43ec-cfda-69ce13f28a56', 1, 'A testátló az él és a lapátló összege', false),
('c6288ad6-4873-423a-84dd-69fdf31bd620', '1161e3cc-eeae-43ec-cfda-69ce13f28a56', 2, 'Az alap lapátlója a√2 (Pitagorasz), erre és a kocka élére merőleges derékszögű háromszögben a testátló √(2a² + a²) = a√3', true),
('5d98cde4-eef3-5ee1-b655-c9483e4e37a6', '1161e3cc-eeae-43ec-cfda-69ce13f28a56', 3, 'Az alap lapátlója a√3, a testátló a√2', false),
('0c54096c-104d-f0b3-d46c-d6a62f654ccc', '1161e3cc-eeae-43ec-cfda-69ce13f28a56', 4, 'A testátló az él háromszorosa, 3a', false),
('d503d0d4-68eb-3e0a-43f9-604c481b095f', '129a23ed-575d-bfad-ab98-5b26559cd66e', 1, 'A kocka 6 lapjának számát elosztjuk a csúcsok számával', false),
('8ce538a3-fb4b-f38c-1ab1-137f322238f0', '129a23ed-575d-bfad-ab98-5b26559cd66e', 2, 'A kocka éleit négyzetre emeljük és összeadjuk', false),
('813511aa-e06d-ded6-6d06-36d83c4ef0f9', '129a23ed-575d-bfad-ab98-5b26559cd66e', 3, 'Csak tetraéderre igaz, kockára nem', false),
('8d447d05-759f-c9ea-597e-a63ae40a057c', '129a23ed-575d-bfad-ab98-5b26559cd66e', 4, 'Megszámoljuk: 8 csúcs, 12 él, 6 lap, és 8 − 12 + 6 = 2', true),
('a565aaf6-18c3-eca3-460b-b4c476de19fd', '80c26909-caaf-d72e-ff5a-e5b2f64546a8', 1, 'A palást kört alkot, területe πr²', false),
('bae19ed4-7ebb-765f-a043-cbb628494857', '80c26909-caaf-d72e-ff5a-e5b2f64546a8', 2, 'A kiterített palást háromszög, területe πrm', false),
('e4a58a60-182c-bdfe-bdc7-e1ac3719d73f', '80c26909-caaf-d72e-ff5a-e5b2f64546a8', 3, 'A palást területe 2π(r + m)', false),
('9530aac5-0d6b-2ceb-af3f-8b577bea36d4', '80c26909-caaf-d72e-ff5a-e5b2f64546a8', 4, 'Az alapkör kerülete 2πr, a magasság m, a kiterített palást 2πr · m területű téglalap', true),
('1605a5a6-84c4-5d45-29e2-9cbaf4bbe631', 'd11ffd90-1455-f809-ca54-3ec9cb1c082b', 1, 'A kiterített palást r sugarú kör, területe πr²', false),
('01a4b145-c9ae-47d5-2f92-1207fa05a87b', 'd11ffd90-1455-f809-ca54-3ec9cb1c082b', 2, 'A kiterített palást téglalap, területe 2πrl', false),
('fc012039-a7af-54a9-9a45-9d572b41d79a', 'd11ffd90-1455-f809-ca54-3ec9cb1c082b', 3, 'A kiterített palást háromszög, területe rl/2', false),
('0c195a31-cd39-6733-3a4e-801189077341', 'd11ffd90-1455-f809-ca54-3ec9cb1c082b', 4, 'A kiterített palást l sugarú, 2πr ívhosszú körcikk; területe (1/2) · l · 2πr = πrl', true),
('7b81ab17-1d9b-5200-4bcb-b1279aaf262e', '08fed48c-c4b0-27c0-3b42-2bbfcf3eea57', 1, 'A gömbfelszín a főkör területének kétszerese', false),
('a80d15a4-95a9-7eaa-92c4-2aa53190bd7a', '08fed48c-c4b0-27c0-3b42-2bbfcf3eea57', 2, 'A gömbfelszín a főkör területéből, πr²-ből kapható 2-vel szorzással', false),
('1dbfd871-3efa-3f2c-7778-d46ad4c2859a', '08fed48c-c4b0-27c0-3b42-2bbfcf3eea57', 3, 'A gömbfelszín a henger palástja', false),
('189bf59d-e895-e953-cce8-8624434b0e61', '08fed48c-c4b0-27c0-3b42-2bbfcf3eea57', 4, 'A gömbfelszín a gömbsüveg palástjának (2πRm) képletéből, teljes gömbre m = 2R helyettesítéssel adódik: 4πR²', true);
insert into public.oral_topics (slug, name, description, sort_order) values ('koordinatageometria-vektorok', 'Koordinátageometria és vektorok', 'Pontok, egyenesek, körök, kúpszeletek, vektorműveletek és skaláris szorzat.', 10)
on conflict (slug) do update set name = excluded.name, description = excluded.description, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '0cb2e9b5-3476-1008-325f-8dd3b352a81d', id, 'fogalom', 'Hogyan számítjuk ki az A(x₁; y₁) és B(x₂; y₂) pontok távolságát?', null, 'A Pitagorasz-tételből adódik a derékszögű háromszög átfogójaként.', 1 from public.oral_topics where slug = 'koordinatageometria-vektorok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '659be672-99f6-90b3-df1d-47bbb8733081', id, 'keplet', 'Mi az A(x₁; y₁) és B(x₂; y₂) pontok által meghatározott szakasz felezőpontja?', null, 'A felezőpont koordinátái a végpontok koordinátáinak számtani közepei.', 2 from public.oral_topics where slug = 'koordinatageometria-vektorok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'c9fa9fc5-f336-b494-d971-1286c145afb6', id, 'keplet', 'Mi az A(x₁; y₁), B(x₂; y₂), C(x₃; y₃) pontok által alkotott háromszög súlypontja?', null, 'A súlypont koordinátái a csúcsok koordinátáinak számtani közepei.', 3 from public.oral_topics where slug = 'koordinatageometria-vektorok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '0b5e9c83-8544-37f8-9e80-4cdb6270fbec', id, 'keplet', 'Hogyan számítjuk az AB szakaszt k : l arányban osztó pont koordinátáit (A-tól számítva)?', null, 'Az osztópont az A-hoz közelebb esik, ha k kisebb, ezért az A koordinátáját l-lel súlyozzuk.', 4 from public.oral_topics where slug = 'koordinatageometria-vektorok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'caa649d4-623d-77ee-dacd-2a7fd51150d2', id, 'fogalom', 'Mi a meredekség fogalma?', null, 'A függőleges egyeneseknek nincs meredekségük.', 5 from public.oral_topics where slug = 'koordinatageometria-vektorok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '3b10643b-b7e1-eda6-5eba-cc34e0962442', id, 'keplet', 'Mi az egyenes iránytangenses egyenlete?', null, 'Az m a meredekség, a b az y tengelyen levágott szakasz.', 6 from public.oral_topics where slug = 'koordinatageometria-vektorok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '3556738e-2b5c-9e58-2d1c-f2a6a3ae9e7f', id, 'keplet', 'Mi a P₀(x₀; y₀) ponton átmenő, m meredekségű egyenes egyenlete?', null, 'A meredekség definíciójából adódik.', 7 from public.oral_topics where slug = 'koordinatageometria-vektorok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'fdc1262b-4429-2b0a-b3cd-ce539dca1dca', id, 'keplet', 'Mi az n(A; B) normálvektorú egyenes egyenlete, ha P₀(x₀; y₀) rajta van?', null, 'Az egyenes pontjaira P₀P merőleges n-re, azaz n · P₀P = 0.', 8 from public.oral_topics where slug = 'koordinatageometria-vektorok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '520b0df8-8da5-2f8c-90f5-0bbd12e7fe1d', id, 'keplet', 'Mi az egyenes egyenlete, ha normálvektora (3; 4) és átmegy a P(1; 2) ponton?', null, '3 · 1 + 4 · 2 = 11.', 9 from public.oral_topics where slug = 'koordinatageometria-vektorok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '989faa84-ba2b-6189-37c1-b194bed5ce74', id, 'keplet', 'Mi az ax + by + c = 0 egyenesre merőleges egyenes meredeksége, ha az eredeti meredeksége m ≠ 0?', null, 'Merőleges egyenesek meredekségének szorzata −1.', 10 from public.oral_topics where slug = 'koordinatageometria-vektorok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '3252ee7c-abda-abd2-d358-6130ec139d7b', id, 'keplet', 'Mi két párhuzamos egyenes meredekségére igaz?', null, 'A párhuzamos egyenesek iránytangense megegyezik.', 11 from public.oral_topics where slug = 'koordinatageometria-vektorok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'ecbb2b85-031e-c33d-4898-fcda389d7f41', id, 'keplet', 'Mi az ax + by + c = 0 egyenes és a P(x₀; y₀) pont távolsága?', null, 'A normálvektor irányában mért távolságot számoljuk.', 12 from public.oral_topics where slug = 'koordinatageometria-vektorok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '34fc8301-92e1-8126-b774-b03c541cafc6', id, 'keplet', 'Mennyi az origó távolsága a 3x + 4y − 10 = 0 egyenestől?', null, '|−10| / √(9 + 16) = 10/5 = 2.', 13 from public.oral_topics where slug = 'koordinatageometria-vektorok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'cb2e19f7-2bd6-f663-6d36-76ae24deb5a5', id, 'fogalom', 'Mi a kör egyenlete, ha középpontja K(u; v), sugara r?', null, 'A kör pontjai a középponttól r távolságra vannak.', 14 from public.oral_topics where slug = 'koordinatageometria-vektorok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'a7dec78d-ed21-05f7-2db6-61f67cf809f1', id, 'keplet', 'Mi a kör középpontja és sugara az x² + y² − 2x + 4y − 20 = 0 egyenlet esetén?', null, 'Teljes négyzetté alakítás: (x − 1)² + (y + 2)² = 25.', 15 from public.oral_topics where slug = 'koordinatageometria-vektorok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '7104a086-6089-8cae-ca5e-f94f85cc9b3f', id, 'keplet', 'Mi az x² + y² = 25 körhöz a (3; 4) pontban húzott érintő egyenlete?', null, 'Az érintő merőleges a sugárra: x₀x + y₀y = r².', 16 from public.oral_topics where slug = 'koordinatageometria-vektorok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'b8353c23-264b-517c-ea20-29864faa9a4a', id, 'keplet', 'Hogyan döntjük el, hogy egy egyenes és egy kör hány közös pontot tartalmaz?', null, 'Ha d < r, akkor két metszéspont van, d = r esetén egy (érintés), d > r esetén nincs közös pont.', 17 from public.oral_topics where slug = 'koordinatageometria-vektorok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '8886f80b-a3c8-6df2-dcbd-154e332c6716', id, 'fogalom', 'Mi az ellipszis definíciója?', null, 'Az állandó összeg 2a, ahol a a nagytengely fele.', 18 from public.oral_topics where slug = 'koordinatageometria-vektorok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '821a8ede-fa42-9cb9-a17e-05e5504b3de6', id, 'keplet', 'Mi az x²/a² + y²/b² = 1 (a > b > 0) ellipszis fókuszpontjainak távolsága az origótól?', null, 'A fókuszpontok (±c; 0), ahol c² = a² − b².', 19 from public.oral_topics where slug = 'koordinatageometria-vektorok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '79e6d9fa-3f95-df8a-8afb-3acedb41a369', id, 'keplet', 'Mi az x²/25 + y²/9 = 1 ellipszis fókusztávolsága az origótól (c)?', null, 'c = √(25 − 9) = 4.', 20 from public.oral_topics where slug = 'koordinatageometria-vektorok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '0c0fcf1b-2f5a-f90e-031d-5f013a47143f', id, 'fogalom', 'Mi a hiperbola definíciója?', null, 'Az állandó különbség 2a.', 21 from public.oral_topics where slug = 'koordinatageometria-vektorok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'ae57c44b-4c15-0cd9-b963-d5626e9b10ca', id, 'keplet', 'Mi az x²/a² − y²/b² = 1 hiperbola fókuszpontjainak távolsága az origótól?', null, 'A fókuszpontok (±c; 0), ahol c² = a² + b².', 22 from public.oral_topics where slug = 'koordinatageometria-vektorok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '35782bff-0a5b-00e0-767d-966f6da8fc9a', id, 'fogalom', 'Mi a parabola definíciója?', null, 'A parabola csúcsa a fókusz és a vezéregyenes között félúton van.', 23 from public.oral_topics where slug = 'koordinatageometria-vektorok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '246f99cb-2be2-41a0-38e6-1245ee73c8d5', id, 'keplet', 'Mi az y² = 2px parabola fókuszpontja?', null, 'A vezéregyenes x = −p/2, a fókusz a tengelyen p/2-nél van.', 24 from public.oral_topics where slug = 'koordinatageometria-vektorok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'a7abe01b-9e44-e5a8-594c-c980a49cce9e', id, 'fogalom', 'Mi a vektor fogalma?', null, 'A vektor nagyságát abszolút értékkel jelöljük.', 25 from public.oral_topics where slug = 'koordinatageometria-vektorok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '3f5a60df-1b59-0627-f3df-15c6ac091cbe', id, 'keplet', 'Mi az a(a₁; a₂) vektor hossza?', null, 'A Pitagorasz-tételből adódik.', 26 from public.oral_topics where slug = 'koordinatageometria-vektorok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'f2170f31-a18a-fbe0-fb0e-4da2374fb7a1', id, 'keplet', 'Mi az a(a₁; a₂) és b(b₁; b₂) vektorok skaláris szorzata?', null, 'Koordinátás alak. Szorzat hossza és az általuk bezárt szög koszinusza is felírható: |a| · |b| · cos φ.', 27 from public.oral_topics where slug = 'koordinatageometria-vektorok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '5920007c-aa43-1c4a-84d5-35f0e7f2702e', id, 'keplet', 'Mi a két vektor skaláris szorzatának geometriai jelentése?', null, 'φ a két vektor által bezárt szög.', 28 from public.oral_topics where slug = 'koordinatageometria-vektorok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '5c9c3c94-b358-8647-2771-19d4b8d4bbc1', id, 'tetel', 'Mikor merőleges két (nem nulla) vektor egymásra?', null, 'cos 90° = 0, ezért a · b = 0.', 29 from public.oral_topics where slug = 'koordinatageometria-vektorok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '2ea17c9a-6010-ab1b-5dc5-d5394770c86c', id, 'keplet', 'Mennyi az a(3; 4) és b(−4; 3) vektorok skaláris szorzata?', null, '3 · (−4) + 4 · 3 = 0, tehát merőlegesek.', 30 from public.oral_topics where slug = 'koordinatageometria-vektorok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'd3e0396f-a1d4-5124-762c-b575030c6209', id, 'keplet', 'Mikor kollineáris két vektor?', null, 'Kollineáris vektorok koordinátái arányosak.', 31 from public.oral_topics where slug = 'koordinatageometria-vektorok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '7562558f-b773-497a-fc98-acdafc720e3d', id, 'keplet', 'Mi az AB vektor, ha A(x₁; y₁) és B(x₂; y₂)?', null, 'A végpont koordinátáiból levonjuk a kezdőpont koordinátáit.', 32 from public.oral_topics where slug = 'koordinatageometria-vektorok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '5f660f51-fe5e-6534-d96c-688c167fe2ac', id, 'keplet', 'Mivel egyenlő AB + BC (vektorok)?', null, 'Háromszög-szabály vektorok összeadására.', 33 from public.oral_topics where slug = 'koordinatageometria-vektorok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '97a8e9a9-c4b8-2601-e7a1-71dffce1a61b', id, 'keplet', 'Hogyan számítjuk két egyenes hajlásszögét a meredekségekből (m₁ ≠ −1/m₂)?', null, 'A tg(α − β) összegzési képletből, az α és β irányszögekből.', 34 from public.oral_topics where slug = 'koordinatageometria-vektorok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'd4f6d9c8-da8d-a0f8-c1c8-ddd123804fd0', id, 'keplet', 'Mi a parabola y = ax² + bx + c alakú egyenletéből a csúcs x koordinátája?', null, 'A parabola szimmetriatengelye a gyökök számtani közepén átmenő függőleges egyenes.', 35 from public.oral_topics where slug = 'koordinatageometria-vektorok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'e2285149-9c6b-9a30-b451-a5d0a5111fba', id, 'keplet', 'Milyen alakzatot ír le az |x| + |y| = 1 egyenlet?', null, 'A négy szakasz a négy síknegyedben húzódik, csúcsai (±1; 0) és (0; ±1).', 36 from public.oral_topics where slug = 'koordinatageometria-vektorok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'f713441d-aa26-28c7-6440-3688f38e7d28', id, 'keplet', 'Hány metszéspontja van az y = x² parabolának és az y = x + 2 egyenesnek?', null, 'x² − x − 2 = 0, D = 9 > 0, gyökök 2 és −1.', 37 from public.oral_topics where slug = 'koordinatageometria-vektorok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'a4ab4a40-6487-8c97-82ca-903c809721da', id, 'keplet', 'Mi az y = 2x + 3 egyenessel párhuzamos, a P(1; 1) ponton átmenő egyenes egyenlete?', null, 'Párhuzamos egyenes meredeksége is 2, y − 1 = 2(x − 1).', 38 from public.oral_topics where slug = 'koordinatageometria-vektorok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '2eb25b88-2515-5cbc-f964-6c5c0f821f4e', id, 'keplet', 'Mi az y = 2x + 3 egyenesre merőleges, a P(1; 1) ponton átmenő egyenes egyenlete?', null, 'Merőleges egyenes meredeksége −1/2, y − 1 = −(x − 1)/2.', 39 from public.oral_topics where slug = 'koordinatageometria-vektorok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '4853b713-3c25-3945-0eb2-236dabcb8943', id, 'tetel', 'Mit állít a háromszög-egyenlőtlenség vektorokra?', null, 'A háromszög-egyenlőtlenség vektorokra.', 40 from public.oral_topics where slug = 'koordinatageometria-vektorok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '37df0c92-0a44-4371-962a-84be650f8529', id, 'bizonyitas', 'Hogyan vezethető le a koordinátás távolságképlet?', null, 'A derékszögű háromszög befogói a két pont koordinátáinak különbségei, így a Pitagorasz-tétel adja a távolságot.', 41 from public.oral_topics where slug = 'koordinatageometria-vektorok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '0c32ba97-7742-5c5c-7900-af75fe14dd8d', id, 'bizonyitas', 'Hogyan bizonyítható, hogy két vektor merőleges, ha skaláris szorzatuk 0?', null, 'A koszinusz akkor nulla, ha a szög 90°.', 42 from public.oral_topics where slug = 'koordinatageometria-vektorok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '905895b0-f81a-4328-7c35-fc57ea9c6159', id, 'keplet', 'Mi a P(2; 3) pont tükörképe az x tengelyre?', null, 'Az x tengelyre tükrözve az y koordináta előjelet vált.', 43 from public.oral_topics where slug = 'koordinatageometria-vektorok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'a540cac3-258a-0f39-d483-fca337956ab2', id, 'keplet', 'Mi a P(2; 3) pont tükörképe az origóra?', null, 'Az origóra tükrözve mindkét koordináta előjelet vált.', 44 from public.oral_topics where slug = 'koordinatageometria-vektorok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'f8d2b8af-7e14-3760-f924-da58db58e106', id, 'keplet', 'Mi a P(2; 3) pont tükörképe az y = x egyenesre?', null, 'Az y = x-re tükrözve a koordináták felcserélődnek.', 45 from public.oral_topics where slug = 'koordinatageometria-vektorok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '611c4aa5-77aa-5914-4a77-b035c3bb6e36', id, 'keplet', 'Mi az (x − 2)² + (y + 3)² = 16 kör középpontja és sugara?', null, 'A kör egyenletéből a középpont koordinátái (u; v), a sugár √16.', 46 from public.oral_topics where slug = 'koordinatageometria-vektorok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'f04b182c-cb00-caf1-2334-0e64df4da897', id, 'keplet', 'Mi a kör egyenlete, ha középpontja K(1; −2) és átmegy a P(4; 2) ponton?', null, 'A sugár KP = √(9 + 16) = 5.', 47 from public.oral_topics where slug = 'koordinatageometria-vektorok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '7f90198a-49bb-d962-0733-f657f5fcba4f', id, 'keplet', 'Hol metszi az y = 2x − 4 egyenes a koordinátatengelyeket?', null, 'y = 0-nál x = 2, x = 0-nál y = −4.', 48 from public.oral_topics where slug = 'koordinatageometria-vektorok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '45d39220-252d-2540-4aee-05ea1f048b55', id, 'keplet', 'Mi az A(1; 2), B(3; 6) pontokon átmenő egyenes meredeksége?', null, '(6 − 2) / (3 − 1) = 2.', 49 from public.oral_topics where slug = 'koordinatageometria-vektorok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'd34155d9-6907-e16a-2971-9575855817c9', id, 'keplet', 'Mi a háromszög területe, ha A(0; 0), B(4; 0), C(0; 3)?', null, 'Derékszögű háromszög, befogói 4 és 3, T = 4 · 3 / 2.', 50 from public.oral_topics where slug = 'koordinatageometria-vektorok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '7f29f8d4-bbaf-6d4d-9ecc-5c95e58591ce', id, 'keplet', 'Mi az x² + y² = 9 körhöz a (0; 3) pontban húzott érintő egyenlete?', null, 'Az érintő merőleges a sugárra, és a pont az y tengelyen van.', 51 from public.oral_topics where slug = 'koordinatageometria-vektorok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '73a2512f-b7be-c6b9-da68-eb1c7d7e34db', id, 'keplet', 'Hány közös pontja van az x² + y² = 4 körnek és az y = x + 4 egyenesnek?', null, 'A kör középpontjának távolsága az egyenestől 4/√2 ≈ 2,83 > 2.', 52 from public.oral_topics where slug = 'koordinatageometria-vektorok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'fb18c4e5-31c1-76f5-e617-4d091f0628d7', id, 'keplet', 'Mi az x²/9 + y²/4 = 1 ellipszis nagytengelyének hossza?', null, 'a = 3, a nagytengely hossza 2a = 6.', 53 from public.oral_topics where slug = 'koordinatageometria-vektorok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '58a67613-3fc8-73c9-f9ce-9ea1dbc7b469', id, 'keplet', 'Mi az y² = 8x parabola fókuszpontja?', null, '2p = 8, p = 4, F(p/2; 0) = (2; 0).', 54 from public.oral_topics where slug = 'koordinatageometria-vektorok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '5b664d2a-5aa2-d53e-e8b7-6f741cb3eef0', id, 'keplet', 'Mi az x²/16 − y²/9 = 1 hiperbola aszimptotáinak egyenlete?', null, 'Az aszimptoták meredeksége ±b/a = ±3/4.', 55 from public.oral_topics where slug = 'koordinatageometria-vektorok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'f72aa62c-8103-1c1f-c67b-7659f4867c71', id, 'keplet', 'Mennyi az a(1; 2) és b(3; −1) vektorok skaláris szorzata?', null, '1 · 3 + 2 · (−1) = 1.', 56 from public.oral_topics where slug = 'koordinatageometria-vektorok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '366c920e-f691-6fe1-3b3b-c897e93c2b1a', id, 'keplet', 'Mennyi az a(3; 4) vektor hossza és egységvektora?', null, '|a| = 5, az egységvektor a/|a|.', 57 from public.oral_topics where slug = 'koordinatageometria-vektorok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'cb91e7fc-56f7-296d-d7ef-c25d1c206704', id, 'keplet', 'Milyen szöget zár be a(1; 0) és b(1; 1) vektor?', null, 'cos φ = (1 · 1) / (1 · √2) = √2/2.', 58 from public.oral_topics where slug = 'koordinatageometria-vektorok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '67bf3666-5ec6-4961-a76e-aaf46ab4bf53', id, 'tetel', 'Mikor merőleges két egyenes, ha meredekségük m₁ és m₂ (egyik sem függőleges)?', null, 'A normálvektorok skaláris szorzata 0.', 59 from public.oral_topics where slug = 'koordinatageometria-vektorok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'c65d792e-fb05-5f01-1b30-8fda35ca35b7', id, 'bizonyitas', 'Hogyan vezethető le a kör egyenlete?', null, 'A távolságképletből indulunk: √((x − u)² + (y − v)²) = r.', 60 from public.oral_topics where slug = 'koordinatageometria-vektorok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '9cd2ff8b-b226-d3bd-705c-89eae9fddff6', id, 'bizonyitas', 'Hogyan bizonyítható, hogy a háromszög súlypontja a súlyvonalakat 2 : 1 arányban osztja (koordinátákkal)?', null, 'Az osztópont koordinátáit a k : l arányú osztás képletéből kapjuk.', 61 from public.oral_topics where slug = 'koordinatageometria-vektorok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
delete from public.oral_question_options where question_id in ('0cb2e9b5-3476-1008-325f-8dd3b352a81d','659be672-99f6-90b3-df1d-47bbb8733081','c9fa9fc5-f336-b494-d971-1286c145afb6','0b5e9c83-8544-37f8-9e80-4cdb6270fbec','caa649d4-623d-77ee-dacd-2a7fd51150d2','3b10643b-b7e1-eda6-5eba-cc34e0962442','3556738e-2b5c-9e58-2d1c-f2a6a3ae9e7f','fdc1262b-4429-2b0a-b3cd-ce539dca1dca','520b0df8-8da5-2f8c-90f5-0bbd12e7fe1d','989faa84-ba2b-6189-37c1-b194bed5ce74','3252ee7c-abda-abd2-d358-6130ec139d7b','ecbb2b85-031e-c33d-4898-fcda389d7f41','34fc8301-92e1-8126-b774-b03c541cafc6','cb2e19f7-2bd6-f663-6d36-76ae24deb5a5','a7dec78d-ed21-05f7-2db6-61f67cf809f1','7104a086-6089-8cae-ca5e-f94f85cc9b3f','b8353c23-264b-517c-ea20-29864faa9a4a','8886f80b-a3c8-6df2-dcbd-154e332c6716','821a8ede-fa42-9cb9-a17e-05e5504b3de6','79e6d9fa-3f95-df8a-8afb-3acedb41a369','0c0fcf1b-2f5a-f90e-031d-5f013a47143f','ae57c44b-4c15-0cd9-b963-d5626e9b10ca','35782bff-0a5b-00e0-767d-966f6da8fc9a','246f99cb-2be2-41a0-38e6-1245ee73c8d5','a7abe01b-9e44-e5a8-594c-c980a49cce9e','3f5a60df-1b59-0627-f3df-15c6ac091cbe','f2170f31-a18a-fbe0-fb0e-4da2374fb7a1','5920007c-aa43-1c4a-84d5-35f0e7f2702e','5c9c3c94-b358-8647-2771-19d4b8d4bbc1','2ea17c9a-6010-ab1b-5dc5-d5394770c86c','d3e0396f-a1d4-5124-762c-b575030c6209','7562558f-b773-497a-fc98-acdafc720e3d','5f660f51-fe5e-6534-d96c-688c167fe2ac','97a8e9a9-c4b8-2601-e7a1-71dffce1a61b','d4f6d9c8-da8d-a0f8-c1c8-ddd123804fd0','e2285149-9c6b-9a30-b451-a5d0a5111fba','f713441d-aa26-28c7-6440-3688f38e7d28','a4ab4a40-6487-8c97-82ca-903c809721da','2eb25b88-2515-5cbc-f964-6c5c0f821f4e','4853b713-3c25-3945-0eb2-236dabcb8943','37df0c92-0a44-4371-962a-84be650f8529','0c32ba97-7742-5c5c-7900-af75fe14dd8d','905895b0-f81a-4328-7c35-fc57ea9c6159','a540cac3-258a-0f39-d483-fca337956ab2','f8d2b8af-7e14-3760-f924-da58db58e106','611c4aa5-77aa-5914-4a77-b035c3bb6e36','f04b182c-cb00-caf1-2334-0e64df4da897','7f90198a-49bb-d962-0733-f657f5fcba4f','45d39220-252d-2540-4aee-05ea1f048b55','d34155d9-6907-e16a-2971-9575855817c9','7f29f8d4-bbaf-6d4d-9ecc-5c95e58591ce','73a2512f-b7be-c6b9-da68-eb1c7d7e34db','fb18c4e5-31c1-76f5-e617-4d091f0628d7','58a67613-3fc8-73c9-f9ce-9ea1dbc7b469','5b664d2a-5aa2-d53e-e8b7-6f741cb3eef0','f72aa62c-8103-1c1f-c67b-7659f4867c71','366c920e-f691-6fe1-3b3b-c897e93c2b1a','cb91e7fc-56f7-296d-d7ef-c25d1c206704','67bf3666-5ec6-4961-a76e-aaf46ab4bf53','c65d792e-fb05-5f01-1b30-8fda35ca35b7','9cd2ff8b-b226-d3bd-705c-89eae9fddff6');
insert into public.oral_question_options (id, question_id, position, text, is_correct) values
('a7ef4dfb-d1f5-e72d-5802-9dbd245c8e9d', '0cb2e9b5-3476-1008-325f-8dd3b352a81d', 1, '|x₂ − x₁| + |y₂ − y₁|', false),
('56ef873e-b349-6e4c-26ed-73ad1306b1c1', '0cb2e9b5-3476-1008-325f-8dd3b352a81d', 2, '√(x₂² − x₁² + y₂² − y₁²)', false),
('da98af1d-e028-f4f1-42a1-1694a5780c74', '0cb2e9b5-3476-1008-325f-8dd3b352a81d', 3, '√((x₂ − x₁)² + (y₂ − y₁)²)', true),
('d872ed10-9213-0c6e-115a-5c744146f0b4', '0cb2e9b5-3476-1008-325f-8dd3b352a81d', 4, '(x₂ − x₁)² + (y₂ − y₁)²', false),
('69a8336b-a504-dbc7-fa3a-0bc76ea4bfa1', '659be672-99f6-90b3-df1d-47bbb8733081', 1, '((x₁ + x₂)/2; (y₁ + y₂)/2)', true),
('80b7fa47-0410-5ff2-296b-642f96168219', '659be672-99f6-90b3-df1d-47bbb8733081', 2, '((x₂ − x₁)/2; (y₂ − y₁)/2)', false),
('18c6edf1-dab2-29f7-50a9-5dfc6226ec47', '659be672-99f6-90b3-df1d-47bbb8733081', 3, '(x₁ + x₂; y₁ + y₂)', false),
('ed698aaa-2d30-c6db-1f85-23054a53ca32', '659be672-99f6-90b3-df1d-47bbb8733081', 4, '((x₁ · x₂)/2; (y₁ · y₂)/2)', false),
('f6f1b496-b807-a001-22ae-e4f6cee6f874', 'c9fa9fc5-f336-b494-d971-1286c145afb6', 1, '((x₁ · x₂ · x₃)/3; (y₁ · y₂ · y₃)/3)', false),
('a8080d74-6356-ce27-d11c-0e2bbe792690', 'c9fa9fc5-f336-b494-d971-1286c145afb6', 2, '((x₁ + x₂ + x₃)/3; (y₁ + y₂ + y₃)/3)', true),
('9f8ed0d7-520f-ec38-a3f0-085839ddbbee', 'c9fa9fc5-f336-b494-d971-1286c145afb6', 3, '((x₁ + x₂ + x₃)/2; (y₁ + y₂ + y₃)/2)', false),
('667645f8-c8a7-b3da-1b9f-bcc6c0777c78', 'c9fa9fc5-f336-b494-d971-1286c145afb6', 4, '(x₁ + x₂ + x₃; y₁ + y₂ + y₃)', false),
('e483f674-ebe3-4169-3415-8411955350e3', '0b5e9c83-8544-37f8-9e80-4cdb6270fbec', 1, '((l · x₁ + k · x₂) / (k − l); (l · y₁ + k · y₂) / (k − l))', false),
('8e6e3660-0072-efac-791e-c3506094b624', '0b5e9c83-8544-37f8-9e80-4cdb6270fbec', 2, '((x₁ + x₂) / (k + l); (y₁ + y₂) / (k + l))', false),
('9318946c-5e62-e715-521b-651c737b64ad', '0b5e9c83-8544-37f8-9e80-4cdb6270fbec', 3, '((l · x₁ + k · x₂) / (k + l); (l · y₁ + k · y₂) / (k + l))', true),
('3381b5e3-6f03-77d1-b050-7bad21ad20e9', '0b5e9c83-8544-37f8-9e80-4cdb6270fbec', 4, '((k · x₁ + l · x₂) / (k + l); (k · y₁ + l · y₂) / (k + l))', false),
('d7f293dc-4361-5289-b45b-2952ce1f915b', 'caa649d4-623d-77ee-dacd-2a7fd51150d2', 1, 'Az egyenes és az x tengely metszéspontja', false),
('1b36fefd-f269-a55d-2f6e-2a26fe27127d', 'caa649d4-623d-77ee-dacd-2a7fd51150d2', 2, 'Az egyenes irányszögének tangense: m = (y₂ − y₁) / (x₂ − x₁)', true),
('a3b09bbc-b57b-9a7e-011d-6b70481ef5a9', 'caa649d4-623d-77ee-dacd-2a7fd51150d2', 3, 'Az egyenes irányszögének szinusza', false),
('1470fa33-7b46-8aad-6caa-5d51bf585dfe', 'caa649d4-623d-77ee-dacd-2a7fd51150d2', 4, 'Az egyenes irányszögének koszinusza', false),
('4a1304c6-a73c-091a-3b8a-b87f2c15a0d7', '3b10643b-b7e1-eda6-5eba-cc34e0962442', 1, 'y = m + bx', false),
('0e797f36-3fe1-58aa-58bd-3095affa2f4d', '3b10643b-b7e1-eda6-5eba-cc34e0962442', 2, 'y − m = bx', false),
('78caef11-b357-8bb1-393c-028bca05bb8b', '3b10643b-b7e1-eda6-5eba-cc34e0962442', 3, 'y = b / mx', false),
('4a408d15-a9f0-94c9-2cc4-69ec95d2cb73', '3b10643b-b7e1-eda6-5eba-cc34e0962442', 4, 'y = mx + b', true),
('a00ed32b-5168-07d3-0792-d4ecffe497c9', '3556738e-2b5c-9e58-2d1c-f2a6a3ae9e7f', 1, 'y − y₀ = m(x + x₀)', false),
('a2f4212d-61d7-c20a-c822-6e5a606878da', '3556738e-2b5c-9e58-2d1c-f2a6a3ae9e7f', 2, 'y − x₀ = m(x − y₀)', false),
('017475ff-8490-859f-4e94-926889915cfc', '3556738e-2b5c-9e58-2d1c-f2a6a3ae9e7f', 3, 'y − y₀ = m(x − x₀)', true),
('73c33383-282a-acac-743b-767d5810cca9', '3556738e-2b5c-9e58-2d1c-f2a6a3ae9e7f', 4, 'y + y₀ = m(x + x₀)', false),
('a8f2c6b9-94c8-09c9-0207-0096be8503e0', 'fdc1262b-4429-2b0a-b3cd-ce539dca1dca', 1, 'Ax + By = Ax₀ + By₀', true),
('97dd4060-2d85-7f8f-390e-40e5aa1a4ce1', 'fdc1262b-4429-2b0a-b3cd-ce539dca1dca', 2, 'Ax − By = Ax₀ − By₀', false),
('9dbdef40-9529-7fc4-84a6-a8c6f33ed8fe', 'fdc1262b-4429-2b0a-b3cd-ce539dca1dca', 3, 'Ax + By = A + B', false),
('c3c56800-8d51-361f-3cee-bcb6438cb8e4', 'fdc1262b-4429-2b0a-b3cd-ce539dca1dca', 4, 'Ax + By = x₀ + y₀', false),
('d4fe9697-6365-f95f-3091-630834f517f9', '520b0df8-8da5-2f8c-90f5-0bbd12e7fe1d', 1, '4x + 3y = 10', false),
('1b090232-2beb-fbf1-5b78-4b3c45a7ed9d', '520b0df8-8da5-2f8c-90f5-0bbd12e7fe1d', 2, '3x + 4y = 11', true),
('598034d2-0ccb-11bb-2452-002318ff8f26', '520b0df8-8da5-2f8c-90f5-0bbd12e7fe1d', 3, '3x + 4y = 7', false),
('dcfb9847-7ce1-bb38-338b-3d22ae3887d6', '520b0df8-8da5-2f8c-90f5-0bbd12e7fe1d', 4, '3x − 4y = −5', false),
('3b8a3a16-ac00-7802-73d4-86bf8abd735a', '989faa84-ba2b-6189-37c1-b194bed5ce74', 1, 'm', false),
('6d63c43b-0e2d-c128-81f0-bef7ce9bd896', '989faa84-ba2b-6189-37c1-b194bed5ce74', 2, '−1/m', true),
('297b2069-9da4-c3fd-cb51-7c53bb559484', '989faa84-ba2b-6189-37c1-b194bed5ce74', 3, '1/m', false),
('047750de-4e02-cdf4-b72e-f901d62c746b', '989faa84-ba2b-6189-37c1-b194bed5ce74', 4, '−m', false),
('57c4e5fd-d193-7f11-1808-b5c65beca363', '3252ee7c-abda-abd2-d358-6130ec139d7b', 1, 'Szorzatuk −1', false),
('652a7486-8983-4131-29c1-9c7c7154bc37', '3252ee7c-abda-abd2-d358-6130ec139d7b', 2, 'Összegük 0', false),
('14401014-ca9b-cc46-f912-01c514f7e244', '3252ee7c-abda-abd2-d358-6130ec139d7b', 3, 'Különbségük 1', false),
('01172c54-41e4-b88c-f613-9ea54dedeaa0', '3252ee7c-abda-abd2-d358-6130ec139d7b', 4, 'Egyenlők', true),
('c6f09cdd-564f-1c0a-b92e-113d5aa8f713', 'ecbb2b85-031e-c33d-4898-fcda389d7f41', 1, '(ax₀ + by₀ + c) / √(a² + b²)', false),
('f2d4ba4a-63ee-72ab-eb0b-487361a18ef3', 'ecbb2b85-031e-c33d-4898-fcda389d7f41', 2, '|ax₀ + by₀ + c| / (a² + b²)', false),
('93c54c4b-7487-79d4-a2a3-69baf435335a', 'ecbb2b85-031e-c33d-4898-fcda389d7f41', 3, '|ax₀ + by₀ + c| / √(a + b)', false),
('53c363fc-4491-512c-2761-ecf136cd482a', 'ecbb2b85-031e-c33d-4898-fcda389d7f41', 4, '|ax₀ + by₀ + c| / √(a² + b²)', true),
('386e1024-d7c0-b6d2-07ee-f12602e814ce', '34fc8301-92e1-8126-b774-b03c541cafc6', 1, '10', false),
('e26d4918-0020-e287-68c7-4be754ff93ab', '34fc8301-92e1-8126-b774-b03c541cafc6', 2, '10/7', false),
('e7cbc8ae-db84-8e0c-5601-4bdf96015e4d', '34fc8301-92e1-8126-b774-b03c541cafc6', 3, '5/2', false),
('bead8f22-388f-90e4-45d8-651a714806e1', '34fc8301-92e1-8126-b774-b03c541cafc6', 4, '2', true),
('1ff21da2-8ffd-7b11-f185-8799a0ed58e3', 'cb2e19f7-2bd6-f663-6d36-76ae24deb5a5', 1, '(x + u)² + (y + v)² = r²', false),
('ff4aad16-09d4-672e-01e8-7b01b496ab54', 'cb2e19f7-2bd6-f663-6d36-76ae24deb5a5', 2, '(x − u)² + (y − v)² = r', false),
('9e3207e8-702b-f9a0-6311-30798b21c717', 'cb2e19f7-2bd6-f663-6d36-76ae24deb5a5', 3, 'x² + y² = r²', false),
('8cfe6bda-b5d7-1a94-5e59-80ab5ecbefba', 'cb2e19f7-2bd6-f663-6d36-76ae24deb5a5', 4, '(x − u)² + (y − v)² = r²', true),
('86febb19-4583-3ef6-26dc-8b907ff161cd', 'a7dec78d-ed21-05f7-2db6-61f67cf809f1', 1, 'K(1; 2), r = 5', false),
('07060670-3443-530a-9b23-142ed1671cf6', 'a7dec78d-ed21-05f7-2db6-61f67cf809f1', 2, 'K(1; −2), r = 5', true),
('c6643282-9317-689e-782b-8f630f210ed2', 'a7dec78d-ed21-05f7-2db6-61f67cf809f1', 3, 'K(−1; 2), r = 5', false),
('524f691d-c9ad-e962-b556-e4d2624a544c', 'a7dec78d-ed21-05f7-2db6-61f67cf809f1', 4, 'K(1; −2), r = 25', false),
('4f4b11c9-25cd-b0eb-daf8-ce088da4f757', '7104a086-6089-8cae-ca5e-f94f85cc9b3f', 1, '3x − 4y = 25', false),
('ecd30318-07fc-7329-f4a9-3fcd09114936', '7104a086-6089-8cae-ca5e-f94f85cc9b3f', 2, '3x + 4y = 5', false),
('747e98ea-c4a4-08e7-a695-43892ceb550c', '7104a086-6089-8cae-ca5e-f94f85cc9b3f', 3, '3x + 4y = 25', true),
('c848bbf2-b238-e4e7-51c4-e733185d83ea', '7104a086-6089-8cae-ca5e-f94f85cc9b3f', 4, '4x + 3y = 25', false),
('cbc54bda-f8a0-57d4-793d-8bb830571a47', 'b8353c23-264b-517c-ea20-29864faa9a4a', 1, 'A kör sugarát az egyenes meredekségével hasonlítjuk', false),
('e635f6a9-c8e8-0dd6-fb08-9b4d519cf5ea', 'b8353c23-264b-517c-ea20-29864faa9a4a', 2, 'A kör területét az egyenes hosszával hasonlítjuk', false),
('5cdfbb30-b8da-1bce-2462-35dba74382d7', 'b8353c23-264b-517c-ea20-29864faa9a4a', 3, 'Az egyenes meredekségét 1-gyel hasonlítjuk', false),
('0ec57743-9a90-b2f5-56b9-aa13398a0dcc', 'b8353c23-264b-517c-ea20-29864faa9a4a', 4, 'A kör középpontjának az egyeneshez mért távolságát r-rel hasonlítjuk össze', true),
('a02c4055-01dc-1db7-a8e5-73c0278427cc', '8886f80b-a3c8-6df2-dcbd-154e332c6716', 1, 'Azon pontok halmaza, amelyeknek két adott ponttól (fókuszpont) mért távolságösszege állandó', true),
('6f91e76d-d517-553b-8eeb-dcd28bb1fd97', '8886f80b-a3c8-6df2-dcbd-154e332c6716', 2, 'Azon pontok halmaza, amelyeknek két adott ponttól mért távolságkülönbsége állandó', false),
('625ea568-6472-4b52-d9cd-c2d81db93a3f', '8886f80b-a3c8-6df2-dcbd-154e332c6716', 3, 'Azon pontok halmaza, amelyek egy ponttól és egy egyenestől egyenlő távolságra vannak', false),
('e626c08b-f710-1181-adf2-1ada614c1fd5', '8886f80b-a3c8-6df2-dcbd-154e332c6716', 4, 'Azon pontok halmaza, amelyek egy ponttól állandó távolságra vannak', false),
('d3bc826b-7be8-959c-7774-068cbd2fb03e', '821a8ede-fa42-9cb9-a17e-05e5504b3de6', 1, 'c = √(a² − b²)', true),
('2af8cfeb-06c7-49a5-8089-dbad801b9c44', '821a8ede-fa42-9cb9-a17e-05e5504b3de6', 2, 'c = √(a² + b²)', false),
('041abb07-8ff4-39ae-8957-1106235d8ef3', '821a8ede-fa42-9cb9-a17e-05e5504b3de6', 3, 'c = a − b', false),
('d732b6d2-6882-22c0-bab0-b67067c8c426', '821a8ede-fa42-9cb9-a17e-05e5504b3de6', 4, 'c = a + b', false),
('46a9b969-fe8d-bc66-bebc-02b7f74d930f', '79e6d9fa-3f95-df8a-8afb-3acedb41a369', 1, '16', false),
('56b9ee9e-1b18-4e7d-9481-0d3b6d9399ef', '79e6d9fa-3f95-df8a-8afb-3acedb41a369', 2, '4', true),
('bb3bab31-5422-57b7-2625-3bbdcc919659', '79e6d9fa-3f95-df8a-8afb-3acedb41a369', 3, '√34', false),
('8d4d12ce-28ce-6716-7c85-8c04da08db44', '79e6d9fa-3f95-df8a-8afb-3acedb41a369', 4, '2', false),
('d9207507-9237-76cc-6c71-bdc10968f87c', '0c0fcf1b-2f5a-f90e-031d-5f013a47143f', 1, 'Azon pontok halmaza, amelyek egy ponttól és egy egyenestől egyenlő távolságra vannak', false),
('c48d356e-f505-ab11-690c-8e9d60d08e7c', '0c0fcf1b-2f5a-f90e-031d-5f013a47143f', 2, 'Azon pontok halmaza, amelyek egy ponttól állandó távolságra vannak', false),
('b8f72394-cfe7-1a02-b24d-1ecd1383ce6d', '0c0fcf1b-2f5a-f90e-031d-5f013a47143f', 3, 'Azon pontok halmaza, amelyeknek két adott ponttól mért távolságkülönbségének abszolút értéke állandó', true),
('2ded11c3-83c9-f143-0f6b-a9cf2ea8c1fb', '0c0fcf1b-2f5a-f90e-031d-5f013a47143f', 4, 'Azon pontok halmaza, amelyeknek két adott ponttól mért távolságösszege állandó', false),
('d579cce1-fa39-da33-217d-3fc43cd2c082', 'ae57c44b-4c15-0cd9-b963-d5626e9b10ca', 1, 'c = √(a² − b²)', false),
('3741d806-4ed1-0abc-1c9d-fb561566f00b', 'ae57c44b-4c15-0cd9-b963-d5626e9b10ca', 2, 'c = a + b', false),
('0e626ff5-6df5-175d-574b-f30c98105a36', 'ae57c44b-4c15-0cd9-b963-d5626e9b10ca', 3, 'c = a − b', false),
('776847a9-c664-a39a-b35e-1e0a51748e73', 'ae57c44b-4c15-0cd9-b963-d5626e9b10ca', 4, 'c = √(a² + b²)', true),
('c81c327f-d629-401d-d30b-40bc7005f28d', '35782bff-0a5b-00e0-767d-966f6da8fc9a', 1, 'Azon pontok halmaza, amelyeknek két adott ponttól mért távolságösszege állandó', false),
('2aa7b2c3-d6f1-e979-3675-850521513cba', '35782bff-0a5b-00e0-767d-966f6da8fc9a', 2, 'Azon pontok halmaza, amelyeknek két adott ponttól mért távolságkülönbsége állandó', false),
('3ba532bf-6959-1954-1a96-dd71de5cc509', '35782bff-0a5b-00e0-767d-966f6da8fc9a', 3, 'Azon pontok halmaza, amelyek két adott egyenestől egyenlő távolságra vannak', false),
('a6396c8e-7c4a-fd8a-ef1d-59996e6a9033', '35782bff-0a5b-00e0-767d-966f6da8fc9a', 4, 'Azon pontok halmaza, amelyek egy adott ponttól (fókusz) és egy adott egyenestől (vezéregyenes) egyenlő távolságra vannak', true),
('b17e0355-600c-0f7f-ee5f-23682f93020c', '246f99cb-2be2-41a0-38e6-1245ee73c8d5', 1, 'F(p; 0)', false),
('3f9fd085-513a-927c-2505-e47f40753299', '246f99cb-2be2-41a0-38e6-1245ee73c8d5', 2, 'F(0; p/2)', false),
('f7becad7-76f5-1f9b-dceb-7740933888f9', '246f99cb-2be2-41a0-38e6-1245ee73c8d5', 3, 'F(−p/2; 0)', false),
('904cf871-f724-18a5-cd0e-7c274fafc9ec', '246f99cb-2be2-41a0-38e6-1245ee73c8d5', 4, 'F(p/2; 0)', true),
('d9cb0356-e4ea-cea6-4700-efbc890059fa', 'a7abe01b-9e44-e5a8-594c-c980a49cce9e', 1, 'Szakasz, amelynek csak hossza van', false),
('6a932f28-6a36-ff08-e315-fe9c61d0b0db', 'a7abe01b-9e44-e5a8-594c-c980a49cce9e', 2, 'Pont és egyenes párja', false),
('8fd8f6c1-eb97-452a-c8ff-b5e639937e31', 'a7abe01b-9e44-e5a8-594c-c980a49cce9e', 3, 'Két pont távolsága', false),
('b44bcf7b-553d-9118-0912-7d17d903a79e', 'a7abe01b-9e44-e5a8-594c-c980a49cce9e', 4, 'Irányított szakasz, amelyet nagysága (hossza) és iránya határoz meg', true),
('b3c949fd-fe82-787d-48cd-0d14ff80f984', '3f5a60df-1b59-0627-f3df-15c6ac091cbe', 1, '|a| = √(a₁² + a₂²)', true),
('2cd683d6-9ba3-4ea8-7d4a-1d5816e49fb6', '3f5a60df-1b59-0627-f3df-15c6ac091cbe', 2, '|a| = a₁ + a₂', false),
('3d269b31-283d-1927-559b-dcafe2486b34', '3f5a60df-1b59-0627-f3df-15c6ac091cbe', 3, '|a| = a₁² + a₂²', false),
('774b8cca-52b6-4f6c-f068-ea20d407dabc', '3f5a60df-1b59-0627-f3df-15c6ac091cbe', 4, '|a| = √(a₁² − a₂²)', false),
('3651085d-352d-db6f-cd4d-c6f165dbdf4e', 'f2170f31-a18a-fbe0-fb0e-4da2374fb7a1', 1, 'a · b = a₁b₁ + a₂b₂', true),
('715f3c23-ed90-174f-de73-53bb06adc5c6', 'f2170f31-a18a-fbe0-fb0e-4da2374fb7a1', 2, 'a · b = a₁b₂ + a₂b₁', false),
('4b461ce6-ac24-4fa3-3516-f10c1389dea5', 'f2170f31-a18a-fbe0-fb0e-4da2374fb7a1', 3, 'a · b = a₁b₂ − a₂b₁', false),
('6c3baced-a7d6-9874-4580-0cbd14fa4221', 'f2170f31-a18a-fbe0-fb0e-4da2374fb7a1', 4, 'a · b = (a₁ + b₁)(a₂ + b₂)', false),
('7223199d-7d60-f1c2-6370-03812382d48c', '5920007c-aa43-1c4a-84d5-35f0e7f2702e', 1, 'a · b = |a| · |b| · cos φ', true),
('bbf8f3f7-aded-14b0-a4a0-48d332d76f93', '5920007c-aa43-1c4a-84d5-35f0e7f2702e', 2, 'a · b = |a| · |b| · sin φ', false),
('d81dad37-88c6-3a31-b324-7f44ed3e196d', '5920007c-aa43-1c4a-84d5-35f0e7f2702e', 3, 'a · b = |a| + |b|', false),
('97740bbf-d1e4-e0da-79ab-506908fdd42e', '5920007c-aa43-1c4a-84d5-35f0e7f2702e', 4, 'a · b = |a| · |b|', false),
('79d5d2e1-308e-c334-ff42-d2b27dc52806', '5c9c3c94-b358-8647-2771-19d4b8d4bbc1', 1, 'Ha skaláris szorzatuk 0', true),
('859cbe1e-e43f-d882-e436-86ca795a099b', '5c9c3c94-b358-8647-2771-19d4b8d4bbc1', 2, 'Ha összegük 0', false),
('226816fe-b91b-ec89-5a2c-7134049e6cff', '5c9c3c94-b358-8647-2771-19d4b8d4bbc1', 3, 'Ha hosszuk egyenlő', false),
('d45d4cb7-3f8c-df5b-e656-229c6b3e6668', '5c9c3c94-b358-8647-2771-19d4b8d4bbc1', 4, 'Ha koordinátáik egyenlők', false),
('c2671a11-ea57-4854-27a1-eaff751e53fb', '2ea17c9a-6010-ab1b-5dc5-d5394770c86c', 1, '24', false),
('46ab8401-5dac-fe19-e413-7e9c8c28cd7e', '2ea17c9a-6010-ab1b-5dc5-d5394770c86c', 2, '−24', false),
('ea6a2a28-2bfb-78f3-e4e6-657428ba2e44', '2ea17c9a-6010-ab1b-5dc5-d5394770c86c', 3, '0', true),
('669f6ca2-87bd-e2ef-5216-c47164ceb1d2', '2ea17c9a-6010-ab1b-5dc5-d5394770c86c', 4, '25', false),
('6bd8eba0-3c99-d64e-8461-623a88a19a5d', 'd3e0396f-a1d4-5124-762c-b575030c6209', 1, 'Ha hosszuk egyenlő', false),
('3516aa57-6f16-08fd-0bdc-6273be6d854f', 'd3e0396f-a1d4-5124-762c-b575030c6209', 2, 'Ha összegük nullvektor', false),
('cb8ff2f7-379c-2618-7337-a53de1db42e8', 'd3e0396f-a1d4-5124-762c-b575030c6209', 3, 'Ha az egyik a másiknak skalárszorosa', true),
('2ad47d5c-c3f3-8158-c718-553460734506', 'd3e0396f-a1d4-5124-762c-b575030c6209', 4, 'Ha skaláris szorzatuk 0', false),
('84e9beb2-dbb4-90d3-835b-28d83effd260', '7562558f-b773-497a-fc98-acdafc720e3d', 1, '(x₁ + x₂; y₁ + y₂)', false),
('510e0020-0b16-bed5-9822-b9a906bd953f', '7562558f-b773-497a-fc98-acdafc720e3d', 2, '(x₂ + x₁; y₂ − y₁)', false),
('67cb5457-fe13-768d-e11e-398bbe7b2d10', '7562558f-b773-497a-fc98-acdafc720e3d', 3, '(x₂ − x₁; y₂ − y₁)', true),
('4ab35384-e0d5-7f48-5b18-856e725836aa', '7562558f-b773-497a-fc98-acdafc720e3d', 4, '(x₁ − x₂; y₁ − y₂)', false),
('b8ce8a4c-1ec2-e83d-c357-d6e5b6b33041', '5f660f51-fe5e-6534-d96c-688c167fe2ac', 1, 'BC', false),
('7d737f04-4625-626a-8190-390c7fd55bf2', '5f660f51-fe5e-6534-d96c-688c167fe2ac', 2, 'AC', true),
('39250bf9-198d-909e-09bd-e178333a2a6e', '5f660f51-fe5e-6534-d96c-688c167fe2ac', 3, 'CA', false),
('822e1673-7a27-54ef-c5ee-1bdf90f18d25', '5f660f51-fe5e-6534-d96c-688c167fe2ac', 4, 'AB − BC', false),
('42373ca9-0452-70e3-bdf5-13ab7548c457', '97a8e9a9-c4b8-2601-e7a1-71dffce1a61b', 1, 'tg φ = (m₁ − m₂) · (1 + m₁m₂)', false),
('484bea2e-232e-1cfa-3c7c-0e19eb213192', '97a8e9a9-c4b8-2601-e7a1-71dffce1a61b', 2, 'tg φ = |m₁ − m₂|', false),
('7eb4f23a-bb0d-02f0-a678-8464f942b1ac', '97a8e9a9-c4b8-2601-e7a1-71dffce1a61b', 3, 'tg φ = |(m₁ − m₂) / (1 + m₁m₂)|', true),
('1131d929-83b3-8e6b-5dac-dae6936599dc', '97a8e9a9-c4b8-2601-e7a1-71dffce1a61b', 4, 'tg φ = |(m₁ + m₂) / (1 − m₁m₂)|', false),
('869dcf17-c01b-d7dc-8dd6-a4b72b70d730', 'd4f6d9c8-da8d-a0f8-c1c8-ddd123804fd0', 1, 'x = b/(2a)', false),
('380f4d48-c259-040d-fdd2-041d8a14b18a', 'd4f6d9c8-da8d-a0f8-c1c8-ddd123804fd0', 2, 'x = −b/a', false),
('8a85618b-62de-263c-0a36-57fb371be630', 'd4f6d9c8-da8d-a0f8-c1c8-ddd123804fd0', 3, 'x = −c/(2a)', false),
('f30111e9-e12f-0767-7ed9-d75bc34784ad', 'd4f6d9c8-da8d-a0f8-c1c8-ddd123804fd0', 4, 'x = −b/(2a)', true),
('a0833131-2586-5ed6-4384-9d104bccfb71', 'e2285149-9c6b-9a30-b451-a5d0a5111fba', 1, 'Kört', false),
('1b1c026d-002c-fa93-7c7d-86c0eb8a3425', 'e2285149-9c6b-9a30-b451-a5d0a5111fba', 2, 'Négyzetet, amelynek csúcsai (±1; ±1)', false),
('ecc7e5a5-60f1-b87b-9bcf-4be5f0970c2d', 'e2285149-9c6b-9a30-b451-a5d0a5111fba', 3, 'Egyenest', false),
('0e7ebfee-4ada-fc5c-5c06-758bfeb05b6f', 'e2285149-9c6b-9a30-b451-a5d0a5111fba', 4, 'Négyzetet, amelynek csúcsai (±1; 0) és (0; ±1)', true),
('2cb6c78d-1418-41d9-d261-585577cfb2e8', 'f713441d-aa26-28c7-6440-3688f38e7d28', 1, 'Egy', false),
('f3202c15-631a-b6b2-07ae-6901ddf50ae0', 'f713441d-aa26-28c7-6440-3688f38e7d28', 2, 'Nincs', false),
('19a2bf65-57f9-82de-9632-d6ef3dd8fbfd', 'f713441d-aa26-28c7-6440-3688f38e7d28', 3, 'Három', false),
('c6ae32b4-62f9-67a2-5bed-23a8ee19c546', 'f713441d-aa26-28c7-6440-3688f38e7d28', 4, 'Kettő', true),
('17fb98dd-b641-5496-ad14-2361a576a921', 'a4ab4a40-6487-8c97-82ca-903c809721da', 1, 'y = −2x + 3', false),
('3d6b5e68-c536-f8f4-71fe-ea93b92eea41', 'a4ab4a40-6487-8c97-82ca-903c809721da', 2, 'y = 2x − 1', true),
('a0792ef2-b751-d3a1-f889-66cccf4eb895', 'a4ab4a40-6487-8c97-82ca-903c809721da', 3, 'y = 2x + 1', false),
('20c278d0-a9ea-ecfc-cde0-5f7114731078', 'a4ab4a40-6487-8c97-82ca-903c809721da', 4, 'y = −x/2 + 3/2', false),
('69203527-2470-15ed-c7a4-e8af698f3d98', '2eb25b88-2515-5cbc-f964-6c5c0f821f4e', 1, 'y = −2x + 3', false),
('14320532-fff2-0d23-6890-e061e9639ff9', '2eb25b88-2515-5cbc-f964-6c5c0f821f4e', 2, 'y = x/2 + 1/2', false),
('09a515a6-635b-ba7e-37cc-0c5b54731a65', '2eb25b88-2515-5cbc-f964-6c5c0f821f4e', 3, 'y = −x/2 + 1', false),
('864b7bd5-b774-9125-de23-b9424cda1bbf', '2eb25b88-2515-5cbc-f964-6c5c0f821f4e', 4, 'y = −x/2 + 3/2', true),
('3efa3c16-d92f-4a7c-d19b-46903b3e34b5', '4853b713-3c25-3945-0eb2-236dabcb8943', 1, '|a + b| = |a| · |b|', false),
('deb7fb8f-7d54-14f6-c104-e42737170503', '4853b713-3c25-3945-0eb2-236dabcb8943', 2, '|a + b| ≤ |a| + |b|', true),
('a9148c2d-7a9e-e9f9-565b-57a771cd8c6a', '4853b713-3c25-3945-0eb2-236dabcb8943', 3, '|a + b| = |a| + |b| mindig', false),
('2edaff27-6db6-6493-9d86-29bc0ff15946', '4853b713-3c25-3945-0eb2-236dabcb8943', 4, '|a + b| ≥ |a| + |b|', false),
('9555b9ed-961b-de2e-74a3-8f3b152ad5c5', '37df0c92-0a44-4371-962a-84be650f8529', 1, 'Az A(x₁; y₁) és B(x₂; y₂) pontokból derékszögű háromszöget szerkesztünk, befogói |x₂ − x₁| és |y₂ − y₁|, az átfogó AB, így a Pitagorasz-tétel adja az AB² = (x₂ − x₁)² + (y₂ − y₁)²-t', true),
('e3112a98-9477-bce4-b719-d23ce4da0457', '37df0c92-0a44-4371-962a-84be650f8529', 2, 'Az A(x₁; y₁) és B(x₂; y₂) pontokból derékszögű háromszöget szerkesztünk, befogói x₂ − x₁ és y₂ − y₁, az átfogó AB, így AB = (x₂ − x₁) + (y₂ − y₁)', false),
('abb8c6cc-87b6-3b83-745d-215c104cdf42', '37df0c92-0a44-4371-962a-84be650f8529', 3, 'A koszinusztétel alapján AB² = x₁² + y₁² + x₂² + y₂²', false),
('86ac4662-3a41-95dc-d5b1-4bc6a7b36694', '37df0c92-0a44-4371-962a-84be650f8529', 4, 'A szinusztétel alapján AB = x₂ − x₁', false),
('db104bb0-098f-218d-146a-a94914b7c85b', '0c32ba97-7742-5c5c-7900-af75fe14dd8d', 1, 'A skaláris szorzat |a| + |b|, és ha ez 0, akkor a két vektor ellentett', false),
('3d806c5b-64d1-70b8-0b0d-be6bb2d2a205', '0c32ba97-7742-5c5c-7900-af75fe14dd8d', 2, 'A skaláris szorzat |a||b| cos φ, és ha ez 0, akkor φ = 0°', false),
('b6cfbc1d-dfbd-9103-f58f-fe5d5e95a6b6', '0c32ba97-7742-5c5c-7900-af75fe14dd8d', 3, 'A skaláris szorzat |a||b| cos φ, és ha ez 0, akkor cos φ = 0 (a nem nulla vektoroknál), vagyis φ = 90°', true),
('f8ec341e-b98a-7ab7-3319-00cbfa4e4d9f', '0c32ba97-7742-5c5c-7900-af75fe14dd8d', 4, 'A skaláris szorzat |a||b| sin φ, és ha ez 0, akkor φ = 90°', false),
('18d7169f-24ea-cb1c-e2f9-ce3ac6b0c48a', '905895b0-f81a-4328-7c35-fc57ea9c6159', 1, '(3; 2)', false),
('d9f282d6-66a3-3ef3-0e8f-c489a8e770e2', '905895b0-f81a-4328-7c35-fc57ea9c6159', 2, '(2; −3)', true),
('69eca32f-b2c6-1f70-eb06-2ecc9df5d879', '905895b0-f81a-4328-7c35-fc57ea9c6159', 3, '(−2; 3)', false),
('ba0ccb93-0502-0df1-ba4f-4f8e905238af', '905895b0-f81a-4328-7c35-fc57ea9c6159', 4, '(−2; −3)', false),
('37e1f607-9e1a-ac23-f28d-f65d36f42e3c', 'a540cac3-258a-0f39-d483-fca337956ab2', 1, '(2; −3)', false),
('6d8cb8a5-2ec4-a25b-ad45-b1da208462e6', 'a540cac3-258a-0f39-d483-fca337956ab2', 2, '(−2; 3)', false),
('a8eb14ca-0608-a23a-d6bb-479eca3838ea', 'a540cac3-258a-0f39-d483-fca337956ab2', 3, '(3; 2)', false),
('916e435e-db5c-fb6d-9589-2f16f1aec23a', 'a540cac3-258a-0f39-d483-fca337956ab2', 4, '(−2; −3)', true),
('38553c9b-c545-52d3-bc8e-6f4514b296f4', 'f8d2b8af-7e14-3760-f924-da58db58e106', 1, '(2; −3)', false),
('fbb6729e-858a-6b41-8865-c76e59282698', 'f8d2b8af-7e14-3760-f924-da58db58e106', 2, '(−2; 3)', false),
('71a5e431-299e-64fb-18c5-6b8a3077c379', 'f8d2b8af-7e14-3760-f924-da58db58e106', 3, '(3; 2)', true),
('8b7c7dce-2e92-f6d4-9ace-798a209c8f26', 'f8d2b8af-7e14-3760-f924-da58db58e106', 4, '(−3; −2)', false),
('5c69f02d-6d89-ed72-de16-181b78814116', '611c4aa5-77aa-5914-4a77-b035c3bb6e36', 1, 'K(2; −3), r = 4', true),
('15c1f5b7-cc0c-1a5b-ff9d-eb162c5eac45', '611c4aa5-77aa-5914-4a77-b035c3bb6e36', 2, 'K(−2; 3), r = 4', false),
('a8380ed5-3278-0f11-fc43-c2ef4032a364', '611c4aa5-77aa-5914-4a77-b035c3bb6e36', 3, 'K(2; −3), r = 16', false),
('c2db189d-0b1d-08b5-f697-fcdc5a228cab', '611c4aa5-77aa-5914-4a77-b035c3bb6e36', 4, 'K(2; 3), r = 4', false),
('c0b87009-3caf-b226-a712-b19783f6af5a', 'f04b182c-cb00-caf1-2334-0e64df4da897', 1, '(x − 1)² + (y + 2)² = 5', false),
('db25ecf5-a400-cd74-af96-1efced4efa22', 'f04b182c-cb00-caf1-2334-0e64df4da897', 2, '(x − 4)² + (y − 2)² = 25', false),
('0991fe27-5dad-e997-4b66-cd8d388776c8', 'f04b182c-cb00-caf1-2334-0e64df4da897', 3, '(x − 1)² + (y + 2)² = 25', true),
('363639ad-1be2-c555-7405-2412f75b8ce2', 'f04b182c-cb00-caf1-2334-0e64df4da897', 4, '(x + 1)² + (y − 2)² = 25', false),
('d1607954-7ec5-96bf-504e-197567f4dccf', '7f90198a-49bb-d962-0733-f657f5fcba4f', 1, 'x tengelyt (2; 0), y tengelyt (0; 4)', false),
('580ad970-f3e9-b444-2994-85719844d4d0', '7f90198a-49bb-d962-0733-f657f5fcba4f', 2, 'x tengelyt (2; 0), y tengelyt (0; −4)', true),
('1b1d6469-5762-4c26-70f4-4be66ca21763', '7f90198a-49bb-d962-0733-f657f5fcba4f', 3, 'x tengelyt (−2; 0), y tengelyt (0; 4)', false),
('e91d4f76-cf71-20db-dae0-42afc50423f6', '7f90198a-49bb-d962-0733-f657f5fcba4f', 4, 'x tengelyt (4; 0), y tengelyt (0; −2)', false),
('980e31b9-237c-c944-9d07-0b32c3f5d0fd', '45d39220-252d-2540-4aee-05ea1f048b55', 1, '4', false),
('1a497c7a-52cd-cd03-1c5d-25763341800c', '45d39220-252d-2540-4aee-05ea1f048b55', 2, '−2', false),
('afd382b8-25b1-01a3-2827-6809c6fd1857', '45d39220-252d-2540-4aee-05ea1f048b55', 3, '2', true),
('60dd1017-693c-4496-8fb5-5f7712d0fedf', '45d39220-252d-2540-4aee-05ea1f048b55', 4, '1/2', false),
('e251efe2-059d-4d73-787c-4ce315366880', 'd34155d9-6907-e16a-2971-9575855817c9', 1, '12', false),
('696accc0-75b2-dce7-8d54-38318d854c1c', 'd34155d9-6907-e16a-2971-9575855817c9', 2, '7', false),
('4437ea94-0e01-8901-b8f2-8375c74e07b3', 'd34155d9-6907-e16a-2971-9575855817c9', 3, '3,5', false),
('72d98ce7-569a-87ef-9b59-f271266c032c', 'd34155d9-6907-e16a-2971-9575855817c9', 4, '6', true),
('62779a80-1770-eb57-1513-ce5e2643688c', '7f29f8d4-bbaf-6d4d-9ecc-5c95e58591ce', 1, 'y = 3', true),
('84634465-facb-4720-a489-22e95739ebd6', '7f29f8d4-bbaf-6d4d-9ecc-5c95e58591ce', 2, 'x = 3', false),
('2cbc212b-c6d3-d675-05d5-bba332a52596', '7f29f8d4-bbaf-6d4d-9ecc-5c95e58591ce', 3, 'y = −3', false),
('01dacf37-6767-fc61-3d43-38469d8ae118', '7f29f8d4-bbaf-6d4d-9ecc-5c95e58591ce', 4, 'x + y = 3', false),
('cadab6d4-6370-2c7a-dde5-69b22abb32f2', '73a2512f-b7be-c6b9-da68-eb1c7d7e34db', 1, 'Kettő', false),
('6ff03bbd-a92b-8f61-76af-e164fff11481', '73a2512f-b7be-c6b9-da68-eb1c7d7e34db', 2, 'Három', false),
('8b8113c6-b27a-c424-bf00-56c911406bac', '73a2512f-b7be-c6b9-da68-eb1c7d7e34db', 3, 'Nincs', true),
('d52da4b0-e8ff-3b05-794a-2857001ee797', '73a2512f-b7be-c6b9-da68-eb1c7d7e34db', 4, 'Egy', false),
('a0e6fb01-d452-9d08-dcc2-38ff6ffa5571', 'fb18c4e5-31c1-76f5-e617-4d091f0628d7', 1, '4', false),
('d7f6467b-657d-4c62-c6e2-87aaa4e96402', 'fb18c4e5-31c1-76f5-e617-4d091f0628d7', 2, '6', true),
('a766cd8f-4d1e-ec67-af2a-f5ea120eb590', 'fb18c4e5-31c1-76f5-e617-4d091f0628d7', 3, '3', false),
('d733c01c-b488-9290-a1bc-2f3364061c36', 'fb18c4e5-31c1-76f5-e617-4d091f0628d7', 4, '9', false),
('e3747e3c-ddab-8bfd-cfeb-dc4c4d710870', '58a67613-3fc8-73c9-f9ce-9ea1dbc7b469', 1, '(4; 0)', false),
('b3df7ff6-43a1-b9f6-1ae3-180a5e797e95', '58a67613-3fc8-73c9-f9ce-9ea1dbc7b469', 2, '(0; 2)', false),
('5668dd91-0efc-d49b-db68-f670b663500c', '58a67613-3fc8-73c9-f9ce-9ea1dbc7b469', 3, '(1; 0)', false),
('62b76c25-ce05-f236-3186-84276c6b1e51', '58a67613-3fc8-73c9-f9ce-9ea1dbc7b469', 4, '(2; 0)', true),
('22b8dab4-67eb-d7c7-1488-3f841e0b650e', '5b664d2a-5aa2-d53e-e8b7-6f741cb3eef0', 1, 'y = ±3x/4', true),
('d4c8b62c-d47d-a569-0023-001464852c92', '5b664d2a-5aa2-d53e-e8b7-6f741cb3eef0', 2, 'y = ±4x/3', false),
('e46f8cc2-61f2-8c21-34ce-f0fc0e083327', '5b664d2a-5aa2-d53e-e8b7-6f741cb3eef0', 3, 'y = ±x', false),
('abbed653-205a-4eaf-0ed0-e6f15e7e8d02', '5b664d2a-5aa2-d53e-e8b7-6f741cb3eef0', 4, 'y = ±9x/16', false),
('130fd028-0479-f44b-6e5b-971a4bf8fb66', 'f72aa62c-8103-1c1f-c67b-7659f4867c71', 1, '5', false),
('ea57e658-1a9b-73e3-fc44-b862603edd78', 'f72aa62c-8103-1c1f-c67b-7659f4867c71', 2, '−1', false),
('47f8d3b9-ec7a-72ec-8db3-7339712ed16f', 'f72aa62c-8103-1c1f-c67b-7659f4867c71', 3, '0', false),
('cee55f33-811f-1f86-34f0-598548704cbe', 'f72aa62c-8103-1c1f-c67b-7659f4867c71', 4, '1', true),
('72b3d7eb-c4fa-e8cd-5bd1-f7def86b29ad', '366c920e-f691-6fe1-3b3b-c897e93c2b1a', 1, '√7 és (3/√7; 4/√7)', false),
('61d68061-5971-684e-b753-9000e92cd611', '366c920e-f691-6fe1-3b3b-c897e93c2b1a', 2, '5 és (3/5; 4/5)', true),
('7b423b3a-8212-560c-9cbe-b27e6786c6b4', '366c920e-f691-6fe1-3b3b-c897e93c2b1a', 3, '7 és (3/7; 4/7)', false),
('4e2a0d33-0e74-97da-4579-4b1a9ba035b9', '366c920e-f691-6fe1-3b3b-c897e93c2b1a', 4, '5 és (3; 4)', false),
('2ef84a1b-3740-d440-4c61-37b8383b4f45', 'cb91e7fc-56f7-296d-d7ef-c25d1c206704', 1, '60°', false),
('12ad1209-8232-398c-f66f-9baee2febcf9', 'cb91e7fc-56f7-296d-d7ef-c25d1c206704', 2, '90°', false),
('e8a3e7e0-a68f-0d1c-3129-594cf34d9664', 'cb91e7fc-56f7-296d-d7ef-c25d1c206704', 3, '45°', true),
('8afe5b29-a11d-7088-9a1f-eeb1a37f894e', 'cb91e7fc-56f7-296d-d7ef-c25d1c206704', 4, '30°', false),
('6cbfa3e5-6c14-4880-ddfa-bfe633b77640', '67bf3666-5ec6-4961-a76e-aaf46ab4bf53', 1, 'm₁ · m₂ = −1', true),
('6a34aed3-48e6-10ce-9044-9dea73be1f8e', '67bf3666-5ec6-4961-a76e-aaf46ab4bf53', 2, 'm₁ = m₂', false),
('a69b0c5e-f8be-1060-0160-301bd233269e', '67bf3666-5ec6-4961-a76e-aaf46ab4bf53', 3, 'm₁ + m₂ = 0', false),
('5117e6f5-2e5e-074a-bad6-9552273a0770', '67bf3666-5ec6-4961-a76e-aaf46ab4bf53', 4, 'm₁ · m₂ = 1', false),
('cabdd8a7-f184-20b8-8f27-17bc088f449a', 'c65d792e-fb05-5f01-1b30-8fda35ca35b7', 1, 'A kör pontjai az origótól r távolságra vannak, így x + y = r', false),
('7b7bd0e9-82c5-47ab-d653-2eac571ef2ad', 'c65d792e-fb05-5f01-1b30-8fda35ca35b7', 2, 'A kör pontjai K-tól r² távolságra vannak, így (x − u)² + (y − v)² = r', false),
('4c6d343a-4f06-e14d-ba87-593eaceca8e6', 'c65d792e-fb05-5f01-1b30-8fda35ca35b7', 3, 'A kör pontjai a K(u; v) középponttól r távolságra vannak, így a távolságképlet négyzetre emelésével (x − u)² + (y − v)² = r²', true),
('68b05649-57bb-ca5a-0fc4-28c338fce385', 'c65d792e-fb05-5f01-1b30-8fda35ca35b7', 4, 'A kör pontjai a K(u; v) középponttól r távolságra vannak, így (x − u) + (y − v) = r', false),
('3c70b6db-cd45-a76b-a20d-a5e2a6f6f33c', '9cd2ff8b-b226-d3bd-705c-89eae9fddff6', 1, 'A súlypont minden súlyvonalat 1 : 1 arányban oszt, mert felezőpont', false),
('f4efa198-6312-8a10-8986-11fc8b9401cf', '9cd2ff8b-b226-d3bd-705c-89eae9fddff6', 2, 'A súlypont a magasságvonalak metszéspontja, így oszt 2 : 1-ben', false),
('06569324-9119-77a0-afa4-f3882b39f668', '9cd2ff8b-b226-d3bd-705c-89eae9fddff6', 3, 'A csúcsot a szemközti oldal felezőpontjával összekötő szakasz (2 : 1)-es osztópontja ((x₁ + x₂ + x₃)/3; (y₁ + y₂ + y₃)/3), ami mindhárom súlyvonalra ugyanaz', true),
('5efb1154-63ea-e2c0-8e2d-a1b98fe41a2e', '9cd2ff8b-b226-d3bd-705c-89eae9fddff6', 4, 'A súlypont a csúcsok koordinátáinak szorzata', false);
insert into public.oral_topics (slug, name, description, sort_order) values ('kombinatorika-grafok', 'Kombinatorika és gráfok', 'Permutáció, variáció, kombináció, binomiális tétel, skatulyaelv, szita, gráfelmélet.', 11)
on conflict (slug) do update set name = excluded.name, description = excluded.description, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'd11b93d2-7d57-69f7-00c9-d478151e42c8', id, 'fogalom', 'Mit jelent az n! (n faktoriális)?', null, 'Az n elem sorrendjeinek (permutációinak) a száma n!. Megállapodás szerint 0! = 1.', 1 from public.oral_topics where slug = 'kombinatorika-grafok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '47000658-df1e-ec9f-3a55-4d0d6211632d', id, 'keplet', 'Hányféleképpen lehet sorba rendezni n különböző elemet?', null, 'Az első helyre n, a másodikra n − 1 elem közül választhatunk, és így tovább.', 2 from public.oral_topics where slug = 'kombinatorika-grafok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '771d6545-e50f-8a3e-b7ae-3d6b686f967f', id, 'keplet', 'Hányféleképpen lehet sorba rendezni az A, A, B, C betűket?', null, '4! / 2! = 12, mert az A betű kétszer szerepel.', 3 from public.oral_topics where slug = 'kombinatorika-grafok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '6bfb0be4-144c-74e8-2e6d-41c097e8e337', id, 'keplet', 'Hányféleképpen rendezhető sorba n elem, ha k₁, k₂, …, kₘ egyforma van közöttük (k₁ + … + kₘ = n)?', null, 'Az ismétléses permutáció képlete.', 4 from public.oral_topics where slug = 'kombinatorika-grafok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '28a953bd-2f55-b971-1718-eced6856752f', id, 'keplet', 'Hányféleképpen választható ki n elemből k elem sorrenddel (ismétlés nélkül)?', null, 'Az első helyre n, a másodikra n − 1, … elem közül választhatunk.', 5 from public.oral_topics where slug = 'kombinatorika-grafok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '09046829-3aad-ea9b-fb82-a9b40250d9f5', id, 'keplet', 'Hányféleképpen választható ki n elemből k elem sorrend nélkül (ismétlés nélkül)?', null, 'Ez a kombináció, jelölése C(n, k) vagy (n alatt k).', 6 from public.oral_topics where slug = 'kombinatorika-grafok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '1c5c013f-dfa2-3930-883c-b0a39e025afb', id, 'keplet', 'Hányféleképpen választható ki n elemből k elem sorrenddel, ismétléssel?', null, 'Minden helyre n lehetőség közül választhatunk.', 7 from public.oral_topics where slug = 'kombinatorika-grafok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'c6b772a2-0637-93fc-70e2-38e44b20297c', id, 'keplet', 'Hányféleképpen választható ki n elemből k elem sorrend nélkül, ismétléssel?', null, 'Az ismétléses kombináció képlete.', 8 from public.oral_topics where slug = 'kombinatorika-grafok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '97b8367c-d5c6-95eb-5d15-d010cf84c5ee', id, 'keplet', 'Mennyi C(10; 3)?', null, '10 · 9 · 8 / (3 · 2 · 1) = 120.', 9 from public.oral_topics where slug = 'kombinatorika-grafok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '6dea10a1-774c-e7e8-f8dd-51ce9a625bd7', id, 'keplet', 'Mennyi 5 elem 2-es variációinak (sorrenddel, ismétlés nélkül) száma?', null, '5 · 4 = 20.', 10 from public.oral_topics where slug = 'kombinatorika-grafok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '3f421385-1422-b679-9d01-682914c7a3d2', id, 'tetel', 'Mit állít a binomiális együtthatók szimmetriatulajdonsága?', null, 'Ha kiválasztunk k elemet, a ki nem választott n − k elemet is kiválasztjuk.', 11 from public.oral_topics where slug = 'kombinatorika-grafok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '1fd3c3e7-979e-c499-571d-8b2cd8cd224c', id, 'tetel', 'Mit mond ki a Pascal-háromszög szabálya?', null, 'Minden szám a fölötte levő két szám összege.', 12 from public.oral_topics where slug = 'kombinatorika-grafok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '3575423f-b1a2-84e9-2aae-eedea3bba90e', id, 'bizonyitas', 'Hogyan bizonyítjuk a C(n, k) + C(n, k + 1) = C(n + 1, k + 1) azonosságot kombinatorikusan?', null, 'A két eset kizárja egymást, és együtt lefedi az összes választást.', 13 from public.oral_topics where slug = 'kombinatorika-grafok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '5b4f6fb2-30bd-9a77-53dc-7fa76fa0077e', id, 'tetel', 'Mit mond ki a binomiális tétel?', null, 'A kifejtésben a tagok száma n + 1, az együtthatók a Pascal-háromszög n-edik sorában szerepelnek.', 14 from public.oral_topics where slug = 'kombinatorika-grafok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'c8d0a9c5-0b50-5318-a20e-64ceafb0520f', id, 'keplet', 'Mik az (a + b)⁴ kifejtésének együtthatói?', null, 'A Pascal-háromszög 4. sora.', 15 from public.oral_topics where slug = 'kombinatorika-grafok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '67076e9f-175f-f73a-be37-b0aca72d714b', id, 'keplet', 'Mennyi a C(n, 0) + C(n, 1) + … + C(n, n) összeg?', null, 'A binomiális tételben a = b = 1 helyettesítéssel (1 + 1)ⁿ = 2ⁿ.', 16 from public.oral_topics where slug = 'kombinatorika-grafok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '2c81e291-fc62-ddef-8a6f-15b83577d6aa', id, 'bizonyitas', 'Hogyan bizonyítható, hogy egy n elemű halmaz részhalmazainak száma 2ⁿ?', null, 'A szorzási szabály: n független döntés, mindegyik 2 kimenetelű.', 17 from public.oral_topics where slug = 'kombinatorika-grafok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '970515de-b1e6-a4f2-9e36-e107bb165b3d', id, 'keplet', 'Hány 3 elemű részhalmaza van egy 7 elemű halmaznak?', null, 'C(7; 3) = 7 · 6 · 5 / 6 = 35.', 18 from public.oral_topics where slug = 'kombinatorika-grafok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '30b38317-0ee2-c354-deeb-70b35eb7b1d1', id, 'fogalom', 'Mit mond ki a szorzási szabály (a kombinatorika alapelve)?', null, 'Az összeadási szabály az, amikor különböző, egymást kizáró esetek lehetőségeit adjuk össze.', 19 from public.oral_topics where slug = 'kombinatorika-grafok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'f1f540e9-fcf1-6f0c-8bc8-26a73f696f81', id, 'tetel', 'Mit mond ki a skatulyaelv?', null, 'A skatulyaelv létezési bizonyításokban használatos.', 20 from public.oral_topics where slug = 'kombinatorika-grafok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '9d132d11-6b32-dc71-a0d2-d1514152b424', id, 'tetel', 'Mit mond ki a logikai szita (befogás-kizárás) két halmazra?', null, 'A közös elemeket kétszer számoltuk, ezért egyszer le kell vonni.', 21 from public.oral_topics where slug = 'kombinatorika-grafok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '8fa597ea-169c-b5ea-c7d1-2772526fd599', id, 'keplet', 'Hány szám van 1-től 100-ig, amely osztható 2-vel vagy 3-mal?', null, '50 + 33 − 16 = 67, ahol 16 a 6-tal osztható számok száma.', 22 from public.oral_topics where slug = 'kombinatorika-grafok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '9a7b8dfb-f7f9-01f4-bd9d-2fa5e5c77975', id, 'fogalom', 'Mi a gráf?', null, 'A gráf csúcsainak és éleinek száma jellemzi.', 23 from public.oral_topics where slug = 'kombinatorika-grafok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'f2248f2e-db98-25ea-f1d8-d2ee251a7be5', id, 'fogalom', 'Mit nevezünk egy csúcs fokszámának?', null, 'A hurokél kétszer számít.', 24 from public.oral_topics where slug = 'kombinatorika-grafok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '69618935-e2b5-8e81-a960-37252d1992bc', id, 'tetel', 'Mit mond ki a kézfogási lemma?', null, 'Minden él két csúcsot köt össze, ezért kétszer számítjuk.', 25 from public.oral_topics where slug = 'kombinatorika-grafok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '6cefa604-94a9-4bc9-7493-334ba98ad982', id, 'bizonyitas', 'Hogyan bizonyítható a kézfogási lemma?', null, 'Következménye, hogy a páratlan fokú csúcsok száma páros.', 26 from public.oral_topics where slug = 'kombinatorika-grafok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '4fe48fc8-57ca-a5f3-e601-22d9102a28e1', id, 'keplet', 'Hány éle van az n csúcsú teljes gráfnak?', null, 'Bármely két csúcs között éppen egy él van, ez C(n, 2) pár.', 27 from public.oral_topics where slug = 'kombinatorika-grafok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '8cc5770d-50f9-3e2f-bfc9-02e99d290249', id, 'fogalom', 'Mi a fa (gráfelméletben)?', null, 'A fa tulajdonságai: n csúcsú fának n − 1 éle van.', 28 from public.oral_topics where slug = 'kombinatorika-grafok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '94585531-00fe-176b-882d-ed647bbee898', id, 'tetel', 'Hány éle van az n csúcsú fának?', null, 'Ez a fa egyik alaptulajdonsága: összefüggő és körmentes, ezért minden további él kört hozna létre.', 29 from public.oral_topics where slug = 'kombinatorika-grafok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'ca213f0c-a57a-cda8-e88b-c2e2611bf3ca', id, 'tetel', 'Mikor van a gráfban Euler-kör (zárt út, amely minden élen pontosan egyszer megy át)?', null, 'Euler tétele a königsbergi hidak problémájából ered.', 30 from public.oral_topics where slug = 'kombinatorika-grafok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'ed3e4028-12d5-1625-0f52-4924be292e4a', id, 'tetel', 'Mikor van a gráfban Euler-út (de nem feltétlenül kör)?', null, 'A két páratlan fokú csúcs lehet az út kezdete és vége.', 31 from public.oral_topics where slug = 'kombinatorika-grafok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'f9a0e1c4-b74d-877f-a7e3-3d21675293e0', id, 'fogalom', 'Mi a Hamilton-kör?', null, 'A Hamilton-kör a csúcsokra, az Euler-kör az élekre vonatkozik.', 32 from public.oral_topics where slug = 'kombinatorika-grafok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'b197e1ed-1bfd-f93a-e1ab-4de01ca3bfbd', id, 'fogalom', 'Mikor nevezünk egy gráfot síkbarajzolhatónak?', null, 'A K₅ és a K₃,₃ gráf nem síkbarajzolható.', 33 from public.oral_topics where slug = 'kombinatorika-grafok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '8c60e7a1-f67e-c630-bf8d-9faca5725f75', id, 'tetel', 'Mit mond ki az Euler-féle poliédertétel síkgráfokra?', null, 'Összefüggő síkgráfokra érvényes.', 34 from public.oral_topics where slug = 'kombinatorika-grafok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '109df418-9227-55de-bf21-982eb6385e6f', id, 'fogalom', 'Mi a gráf színezése?', null, 'A kromatikus szám a legkisebb szükséges színek száma.', 35 from public.oral_topics where slug = 'kombinatorika-grafok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '4891c137-dab5-ccce-3f1e-75d58ad0c959', id, 'tetel', 'Mit mond ki a négyszíntétel?', null, 'A tétel síkgráfokra vonatkozik, térképek színezésére is használható.', 36 from public.oral_topics where slug = 'kombinatorika-grafok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'd02b3832-c532-d9b5-e854-d9d8e4422193', id, 'fogalom', 'Mi az összefüggő gráf?', null, 'A nem összefüggő gráf több komponensből áll.', 37 from public.oral_topics where slug = 'kombinatorika-grafok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'f1835171-9168-0d34-c2e0-bc9b940d7055', id, 'keplet', 'Hányféleképpen ülhet le 5 ember egy kerek asztal köré, ha a forgatással egymásba vihető elrendezéseket azonosnak tekintjük?', null, 'Egy embert rögzítve a többi 4 sorrendje 4! = 24.', 38 from public.oral_topics where slug = 'kombinatorika-grafok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'cd3f4ebf-56ca-6cb4-aed3-1c17b8737d4e', id, 'keplet', 'Hány olyan 4 jegyű szám van, amelyben a számjegyek különbözők (0-val nem kezdődhet)?', null, '9 · 9 · 8 · 7 = 4536.', 39 from public.oral_topics where slug = 'kombinatorika-grafok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '05a1acd2-f8b3-d36d-ba9a-60432b7574ba', id, 'keplet', 'Hány olyan 5 jegyű szám van, amelynek számjegyei csupa páratlan számjegyek (1, 3, 5, 7, 9)?', null, 'Minden helyre 5 lehetőség: 5⁵ = 3125.', 40 from public.oral_topics where slug = 'kombinatorika-grafok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '5d97f6e0-55cf-aeee-727f-2dde4b8997f7', id, 'keplet', 'Egy 10 fős osztályból hányféleképpen választható ki 3 fős bizottság?', null, 'C(10; 3) = 120.', 41 from public.oral_topics where slug = 'kombinatorika-grafok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '395a1cfa-e7d6-3376-4dee-50e6060287ed', id, 'keplet', 'Egy 10 fős osztályból hányféleképpen választható ki elnök, titkár és pénztáros (különböző személyek)?', null, '10 · 9 · 8 = 720.', 42 from public.oral_topics where slug = 'kombinatorika-grafok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '5fa3347e-d5a8-eba5-4e17-d996a0d7a88f', id, 'keplet', 'A lottó (5 szám 90-ből): hányféleképpen húzható ki 5 különböző szám sorrend nélkül?', null, 'C(90; 5) = 90 · 89 · 88 · 87 · 86 / 120 = 43 949 268.', 43 from public.oral_topics where slug = 'kombinatorika-grafok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'f5b45cff-c434-93d8-ccc2-9d17e7bfb8d4', id, 'keplet', 'Hány különböző szó (értelmes vagy értelmetlen) képezhető a MATEK betűinek átrendezésével?', null, '5 különböző betű: 5! = 120.', 44 from public.oral_topics where slug = 'kombinatorika-grafok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '59aa3aec-408e-b639-fa67-90d01d504bf1', id, 'keplet', 'Hány olyan sorrend van 4 különböző könyv polcra rendezésére, ha két adott könyv egymás mellett áll (felcserélhetők)?', null, 'A két könyvet egy egységnek vesszük: 3! · 2! = 12.', 45 from public.oral_topics where slug = 'kombinatorika-grafok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'e601b896-2c6b-1a75-f692-d2da71e25181', id, 'keplet', 'Hány darab 3 elemű ismétléses variáció képezhető az 1, 2, 3, 4, 5 számokból?', null, '5³ = 125.', 46 from public.oral_topics where slug = 'kombinatorika-grafok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '9c6dfad7-9e27-842a-2167-f51ec8e7ee4b', id, 'bizonyitas', 'Hogyan bizonyítható, hogy n különböző elem permutációinak száma n!?', null, 'Minden hely kiválasztása független a többitől.', 47 from public.oral_topics where slug = 'kombinatorika-grafok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '72ba44e7-1d8e-154e-ce13-d90de08cbd80', id, 'bizonyitas', 'Hogyan bizonyítható, hogy C(n, k) = n! / (k! (n − k)!)?', null, 'A sorrendet elhagyva minden halmazt k!-szor számoltunk.', 48 from public.oral_topics where slug = 'kombinatorika-grafok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '92f8781b-cb3e-4ba0-ca62-21d7eda5503c', id, 'bizonyitas', 'Hogyan bizonyítható a binomiális tétel indukcióval a Pascal-szabály segítségével?', null, 'Az együtthatók a Pascal-háromszög következő sorát adják.', 49 from public.oral_topics where slug = 'kombinatorika-grafok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '5952cbaf-04b5-93d9-79dc-60047021e558', id, 'bizonyitas', 'Hogyan bizonyítható a skatulyaelv?', null, 'A feltevés szerint minden skatulyában legfeljebb egy tárgy van.', 50 from public.oral_topics where slug = 'kombinatorika-grafok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'a36d415f-e4e8-7fff-8944-9d8bed33422c', id, 'bizonyitas', 'Hogyan bizonyítható, hogy az n csúcsú fának n − 1 éle van?', null, 'Minden véges fában van legalább két 1 fokú csúcs.', 51 from public.oral_topics where slug = 'kombinatorika-grafok'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
delete from public.oral_question_options where question_id in ('d11b93d2-7d57-69f7-00c9-d478151e42c8','47000658-df1e-ec9f-3a55-4d0d6211632d','771d6545-e50f-8a3e-b7ae-3d6b686f967f','6bfb0be4-144c-74e8-2e6d-41c097e8e337','28a953bd-2f55-b971-1718-eced6856752f','09046829-3aad-ea9b-fb82-a9b40250d9f5','1c5c013f-dfa2-3930-883c-b0a39e025afb','c6b772a2-0637-93fc-70e2-38e44b20297c','97b8367c-d5c6-95eb-5d15-d010cf84c5ee','6dea10a1-774c-e7e8-f8dd-51ce9a625bd7','3f421385-1422-b679-9d01-682914c7a3d2','1fd3c3e7-979e-c499-571d-8b2cd8cd224c','3575423f-b1a2-84e9-2aae-eedea3bba90e','5b4f6fb2-30bd-9a77-53dc-7fa76fa0077e','c8d0a9c5-0b50-5318-a20e-64ceafb0520f','67076e9f-175f-f73a-be37-b0aca72d714b','2c81e291-fc62-ddef-8a6f-15b83577d6aa','970515de-b1e6-a4f2-9e36-e107bb165b3d','30b38317-0ee2-c354-deeb-70b35eb7b1d1','f1f540e9-fcf1-6f0c-8bc8-26a73f696f81','9d132d11-6b32-dc71-a0d2-d1514152b424','8fa597ea-169c-b5ea-c7d1-2772526fd599','9a7b8dfb-f7f9-01f4-bd9d-2fa5e5c77975','f2248f2e-db98-25ea-f1d8-d2ee251a7be5','69618935-e2b5-8e81-a960-37252d1992bc','6cefa604-94a9-4bc9-7493-334ba98ad982','4fe48fc8-57ca-a5f3-e601-22d9102a28e1','8cc5770d-50f9-3e2f-bfc9-02e99d290249','94585531-00fe-176b-882d-ed647bbee898','ca213f0c-a57a-cda8-e88b-c2e2611bf3ca','ed3e4028-12d5-1625-0f52-4924be292e4a','f9a0e1c4-b74d-877f-a7e3-3d21675293e0','b197e1ed-1bfd-f93a-e1ab-4de01ca3bfbd','8c60e7a1-f67e-c630-bf8d-9faca5725f75','109df418-9227-55de-bf21-982eb6385e6f','4891c137-dab5-ccce-3f1e-75d58ad0c959','d02b3832-c532-d9b5-e854-d9d8e4422193','f1835171-9168-0d34-c2e0-bc9b940d7055','cd3f4ebf-56ca-6cb4-aed3-1c17b8737d4e','05a1acd2-f8b3-d36d-ba9a-60432b7574ba','5d97f6e0-55cf-aeee-727f-2dde4b8997f7','395a1cfa-e7d6-3376-4dee-50e6060287ed','5fa3347e-d5a8-eba5-4e17-d996a0d7a88f','f5b45cff-c434-93d8-ccc2-9d17e7bfb8d4','59aa3aec-408e-b639-fa67-90d01d504bf1','e601b896-2c6b-1a75-f692-d2da71e25181','9c6dfad7-9e27-842a-2167-f51ec8e7ee4b','72ba44e7-1d8e-154e-ce13-d90de08cbd80','92f8781b-cb3e-4ba0-ca62-21d7eda5503c','5952cbaf-04b5-93d9-79dc-60047021e558','a36d415f-e4e8-7fff-8944-9d8bed33422c');
insert into public.oral_question_options (id, question_id, position, text, is_correct) values
('6c0e8ed3-e254-d78e-69bb-a68c7665fc8d', 'd11b93d2-7d57-69f7-00c9-d478151e42c8', 1, 'n · (n − 1)', false),
('5721210f-5ef9-ea09-f470-5336c6ee7414', 'd11b93d2-7d57-69f7-00c9-d478151e42c8', 2, '1 + 2 + … + n', false),
('b197e3e4-b44c-1579-c2c8-dadfe29220fd', 'd11b93d2-7d57-69f7-00c9-d478151e42c8', 3, 'nⁿ', false),
('6ff77cb4-9e9d-92af-26f9-fce0e1106ae2', 'd11b93d2-7d57-69f7-00c9-d478151e42c8', 4, '1 · 2 · 3 · … · n', true),
('d8106236-769f-528c-9502-eb208fb9cd91', '47000658-df1e-ec9f-3a55-4d0d6211632d', 1, 'nⁿ', false),
('1fff97a9-b5c0-b330-e131-3fa08a6166d0', '47000658-df1e-ec9f-3a55-4d0d6211632d', 2, '2ⁿ', false),
('ce92d432-1668-64cd-cd93-ea1f85efd607', '47000658-df1e-ec9f-3a55-4d0d6211632d', 3, 'n²', false),
('2c206c04-7dff-b856-29b2-5bc9a54762b0', '47000658-df1e-ec9f-3a55-4d0d6211632d', 4, 'n!', true),
('cdbc900c-5ea4-d326-6308-11a105b2c046', '771d6545-e50f-8a3e-b7ae-3d6b686f967f', 1, '8', false),
('be8f01ee-eb5d-cde0-ec7d-133b3147353c', '771d6545-e50f-8a3e-b7ae-3d6b686f967f', 2, '12', true),
('9654d3f5-4eb6-ae4f-ed4c-9a54a40a1fce', '771d6545-e50f-8a3e-b7ae-3d6b686f967f', 3, '24', false),
('6bf92368-db51-8274-1102-0ac06cdb3c6e', '771d6545-e50f-8a3e-b7ae-3d6b686f967f', 4, '6', false),
('4015b7f3-8a02-c3ee-9777-a99c0ef5a8d3', '6bfb0be4-144c-74e8-2e6d-41c097e8e337', 1, 'n! / (k₁ · k₂ · … · kₘ)', false),
('ad7f5346-bf68-7b20-977d-b4d6033f1838', '6bfb0be4-144c-74e8-2e6d-41c097e8e337', 2, 'n! / (k₁! · k₂! · … · kₘ!)', true),
('3c69b3d7-6bd8-5f3b-7b37-fa7e04b7b3fa', '6bfb0be4-144c-74e8-2e6d-41c097e8e337', 3, 'n! · k₁! · k₂! · … · kₘ!', false),
('f68ce6aa-ef92-1b7b-4249-6855ff8f3e20', '6bfb0be4-144c-74e8-2e6d-41c097e8e337', 4, 'n! / (k₁ + k₂ + … + kₘ)', false),
('fa3823fa-cee0-1e19-b62a-d5667d1b27ee', '28a953bd-2f55-b971-1718-eced6856752f', 1, 'n! / k!', false),
('579e63e5-d6b5-aecb-fcdf-48ef8b1550da', '28a953bd-2f55-b971-1718-eced6856752f', 2, 'n! / (k! · (n − k)!)', false),
('ff988d5f-9b35-c2f4-2a98-de0d4eec5e91', '28a953bd-2f55-b971-1718-eced6856752f', 3, 'nᵏ', false),
('46d5bdd0-389f-544e-ddf6-3b643d5fe92e', '28a953bd-2f55-b971-1718-eced6856752f', 4, 'n! / (n − k)!', true),
('8aeecfb2-c70b-0877-a216-70a6d3abca81', '09046829-3aad-ea9b-fb82-a9b40250d9f5', 1, 'n! / (k! · (n − k)!)', true),
('555d4ddd-471b-9f46-8a70-55edf1e99872', '09046829-3aad-ea9b-fb82-a9b40250d9f5', 2, 'n! / (n − k)!', false),
('c80ccd30-a46d-2013-370b-cd852d9afbbb', '09046829-3aad-ea9b-fb82-a9b40250d9f5', 3, 'n! / k!', false),
('fc46aaa5-8066-d728-f579-85d6d986418d', '09046829-3aad-ea9b-fb82-a9b40250d9f5', 4, 'nᵏ / k!', false),
('e4cd4746-d0a5-dd6a-31e4-325b8091ff66', '1c5c013f-dfa2-3930-883c-b0a39e025afb', 1, 'k!', false),
('d1ad770f-82d7-0524-d7cf-a7f35a782381', '1c5c013f-dfa2-3930-883c-b0a39e025afb', 2, 'nᵏ', true),
('dc13b907-f552-d83e-78c7-b3249d90505e', '1c5c013f-dfa2-3930-883c-b0a39e025afb', 3, 'n!/(n − k)!', false),
('7fc5c2b5-ebb9-97d1-9fd8-885300d86ea4', '1c5c013f-dfa2-3930-883c-b0a39e025afb', 4, 'C(n + k − 1, k)', false),
('8ae1b001-a3bd-1c42-1245-f48b8af3e337', 'c6b772a2-0637-93fc-70e2-38e44b20297c', 1, 'C(n, k)', false),
('2ac7f77f-4870-d635-9bb7-d881ed1da181', 'c6b772a2-0637-93fc-70e2-38e44b20297c', 2, 'nᵏ', false),
('24ff92fc-1243-fde2-08a7-47cb905caf8c', 'c6b772a2-0637-93fc-70e2-38e44b20297c', 3, 'C(n + k, k)', false),
('c7103b7f-331c-dddd-1f1b-a34a97f3336f', 'c6b772a2-0637-93fc-70e2-38e44b20297c', 4, 'C(n + k − 1, k)', true),
('eb4a3b4a-7101-ab6e-c6a2-ad7f736a1b1f', '97b8367c-d5c6-95eb-5d15-d010cf84c5ee', 1, '720', false),
('2befc99e-b6f0-29ac-0165-87414de856ad', '97b8367c-d5c6-95eb-5d15-d010cf84c5ee', 2, '30', false),
('932d3703-41f9-7bc2-fe14-ea9373333d13', '97b8367c-d5c6-95eb-5d15-d010cf84c5ee', 3, '1000', false),
('aea680b4-d5ab-dbf3-8fbd-c8fc9a84fb84', '97b8367c-d5c6-95eb-5d15-d010cf84c5ee', 4, '120', true),
('5a023911-a094-55e0-b3cf-51cf559180ff', '6dea10a1-774c-e7e8-f8dd-51ce9a625bd7', 1, '25', false),
('16571a4b-2d6e-112d-5461-01514ed3f752', '6dea10a1-774c-e7e8-f8dd-51ce9a625bd7', 2, '32', false),
('7c5d4dd9-d113-c167-eb97-502ae49d8711', '6dea10a1-774c-e7e8-f8dd-51ce9a625bd7', 3, '20', true),
('31730385-c227-5707-a60f-eb54f76f70f2', '6dea10a1-774c-e7e8-f8dd-51ce9a625bd7', 4, '10', false),
('94e1db20-9f5f-5c0f-ccdb-bbafb9fc5e3b', '3f421385-1422-b679-9d01-682914c7a3d2', 1, 'C(n, k) = C(n, n − k)', true),
('6358dec1-8324-cc7e-f41b-84c19ac4267a', '3f421385-1422-b679-9d01-682914c7a3d2', 2, 'C(n, k) = C(n, k + 1)', false),
('331d141e-b3a1-5b8d-34db-4b3636127710', '3f421385-1422-b679-9d01-682914c7a3d2', 3, 'C(n, k) = n · C(n, k − 1)', false),
('9afd88ad-0e6f-ac68-6341-46ecebb63701', '3f421385-1422-b679-9d01-682914c7a3d2', 4, 'C(n, k) = C(n − 1, k)', false),
('0623d7e1-42c2-6055-5ef7-2cb98b36143c', '1fd3c3e7-979e-c499-571d-8b2cd8cd224c', 1, 'C(n, k) · C(n, k + 1) = C(n + 1, k + 1)', false),
('5831fb2d-e179-8847-9199-9c81f6f4baec', '1fd3c3e7-979e-c499-571d-8b2cd8cd224c', 2, 'C(n, k) + C(n + 1, k) = C(n + 2, k)', false),
('ad271662-faaf-7d96-c2f9-76910b557be2', '1fd3c3e7-979e-c499-571d-8b2cd8cd224c', 3, 'C(n, k) + C(n, k + 1) = C(n + 1, k + 1)', true),
('020c4b08-31d3-d0a9-fbd5-892472254cf0', '1fd3c3e7-979e-c499-571d-8b2cd8cd224c', 4, 'C(n, k) + C(n, k + 1) = C(n, k + 2)', false),
('8984e1c5-08d0-edca-3f22-4ca7aa5395f9', '3575423f-b1a2-84e9-2aae-eedea3bba90e', 1, '(n + 1) elemből (k + 1)-et választunk: az utolsó elemet vagy kiválasztjuk (C(n, k) lehetőség), vagy nem (C(n, k + 1) lehetőség)', true),
('7403d6bb-45eb-2a42-6291-67db1ffdb9e5', '3575423f-b1a2-84e9-2aae-eedea3bba90e', 2, '(n + 1) elemből (k + 1)-et választunk: az utolsó elemet vagy kiválasztjuk (C(n, k + 1) lehetőség), vagy nem (C(n, k) lehetőség)', false),
('4c1b8d59-1df7-318c-bb2f-7d00c216d5ae', '3575423f-b1a2-84e9-2aae-eedea3bba90e', 3, '(n + 1) elemből (k + 1)-et választunk: az utolsó elemet kiválasztjuk, és C(n, k) · C(n, k + 1) lehetőség van', false),
('4219178e-3fc1-a550-04da-2058d31547a8', '3575423f-b1a2-84e9-2aae-eedea3bba90e', 4, 'n elemből k elemet választunk kétszer, és az eredményeket összeadjuk', false),
('66d0b72a-f872-a360-bafc-a599f9537a9e', '5b4f6fb2-30bd-9a77-53dc-7fa76fa0077e', 1, '(a + b)ⁿ = aⁿ + bⁿ', false),
('daac9a00-ce74-f40a-5fd1-99d65048f082', '5b4f6fb2-30bd-9a77-53dc-7fa76fa0077e', 2, '(a + b)ⁿ = Σ C(n, k) · aᵏ · bᵏ', false),
('e98cf42a-d217-bb72-eac5-0a79fa3c25df', '5b4f6fb2-30bd-9a77-53dc-7fa76fa0077e', 3, '(a + b)ⁿ = Σ k · aⁿ⁻ᵏ · bᵏ', false),
('fc58bf13-90f5-0ad6-d06f-aed358ddfbf0', '5b4f6fb2-30bd-9a77-53dc-7fa76fa0077e', 4, '(a + b)ⁿ = Σ C(n, k) · aⁿ⁻ᵏ · bᵏ, k = 0-tól n-ig', true),
('f4464952-4229-5e91-46ec-7f17ccb90c51', 'c8d0a9c5-0b50-5318-a20e-64ceafb0520f', 1, '1, 5, 10, 10, 5, 1', false),
('44367e5c-bf94-f65f-eba2-f1740c28e849', 'c8d0a9c5-0b50-5318-a20e-64ceafb0520f', 2, '1, 4, 6, 4, 1', true),
('30aab34f-6206-229a-660b-a83b55f2eae5', 'c8d0a9c5-0b50-5318-a20e-64ceafb0520f', 3, '1, 3, 3, 1', false),
('4ef494c6-18f5-58fb-c339-0f96ecb22be9', 'c8d0a9c5-0b50-5318-a20e-64ceafb0520f', 4, '1, 4, 4, 1', false),
('86aba7cd-1a91-6fba-f202-a52676fa6fd1', '67076e9f-175f-f73a-be37-b0aca72d714b', 1, 'n²', false),
('a409f1c1-dd0d-ed14-f461-25e0c2d63543', '67076e9f-175f-f73a-be37-b0aca72d714b', 2, '2ⁿ', true),
('f8c5aba3-8677-0e8c-6f07-87b8387405e5', '67076e9f-175f-f73a-be37-b0aca72d714b', 3, 'n!', false),
('fa3636a4-df98-bd4c-132b-a18aa6557f19', '67076e9f-175f-f73a-be37-b0aca72d714b', 4, '2n', false),
('6805b692-b219-65d1-81be-99305eba38d1', '2c81e291-fc62-ddef-8a6f-15b83577d6aa', 1, 'Minden elemről eldöntjük, hogy benne van-e a részhalmazban (2 lehetőség), így 2 + 2 + … + 2 = 2n', false),
('c88d8f07-0fc2-0526-3416-9c0b6646f4f5', '2c81e291-fc62-ddef-8a6f-15b83577d6aa', 2, 'Az elemeket sorba rendezzük, így n! lehetőség van', false),
('5ba56fe9-66f7-3b5b-181c-04b3635fd157', '2c81e291-fc62-ddef-8a6f-15b83577d6aa', 3, 'Minden részhalmaz mérete 2, így n/2 részhalmaz van', false),
('933766fd-510f-0a43-3cdb-98e471542b42', '2c81e291-fc62-ddef-8a6f-15b83577d6aa', 4, 'Minden elemről eldöntjük, hogy benne van-e a részhalmazban (2 lehetőség), így 2 · 2 · … · 2 = 2ⁿ', true),
('7df3cd61-54ff-4ace-72d6-807fdb03db85', '970515de-b1e6-a4f2-9e36-e107bb165b3d', 1, '343', false),
('d33cabff-6b4c-5e62-b32c-57adf170cfde', '970515de-b1e6-a4f2-9e36-e107bb165b3d', 2, '35', true),
('64e28ce9-9805-b9eb-ea8a-cbd948ccac94', '970515de-b1e6-a4f2-9e36-e107bb165b3d', 3, '21', false),
('713f2c5e-980f-2a1a-d46b-3af84b4424eb', '970515de-b1e6-a4f2-9e36-e107bb165b3d', 4, '210', false),
('3b6206d2-abfe-42fd-75de-37549f7c7990', '30b38317-0ee2-c354-deeb-70b35eb7b1d1', 1, 'Ha egy kiválasztás k lépésben történik, és az i-edik lépésben nᵢ lehetőség van, akkor összesen n₁ · n₂ · … · nₖ lehetőség van', true),
('631ca48c-ca1c-ef3d-8752-54d8503ed974', '30b38317-0ee2-c354-deeb-70b35eb7b1d1', 2, 'Ha egy kiválasztás k lépésben történik, akkor összesen n₁ + n₂ + … + nₖ lehetőség van', false),
('45ba1173-2fc6-c525-ae9e-f602d019b4f1', '30b38317-0ee2-c354-deeb-70b35eb7b1d1', 3, 'A lehetőségek számát mindig faktoriálissal kell számolni', false),
('3eb0cf99-423c-f343-de72-9c366777c949', '30b38317-0ee2-c354-deeb-70b35eb7b1d1', 4, 'A lehetőségek számát mindig hatványozással kell számolni', false),
('21209bc6-09de-fe57-3a1e-edb86cfad40f', 'f1f540e9-fcf1-6f0c-8bc8-26a73f696f81', 1, 'Ha n + 1 tárgyat n skatulyába teszünk, van üres skatulya', false),
('fd5742ca-ef3e-36f1-9e2a-b2201016093f', 'f1f540e9-fcf1-6f0c-8bc8-26a73f696f81', 2, 'Ha n tárgyat n + 1 skatulyába teszünk, van olyan skatulya, amelyben két tárgy van', false),
('d8ed970f-fdaa-df87-1427-36307190c7d9', 'f1f540e9-fcf1-6f0c-8bc8-26a73f696f81', 3, 'Ha n + 1 tárgyat n skatulyába teszünk, van olyan skatulya, amelyben legalább két tárgy van', true),
('edd83a70-73da-03f0-b518-475910b34bc3', 'f1f540e9-fcf1-6f0c-8bc8-26a73f696f81', 4, 'Ha n tárgyat n skatulyába teszünk, minden skatulyában pontosan egy tárgy van', false),
('70e8b84c-091f-576a-9ab2-1f4376780928', '9d132d11-6b32-dc71-a0d2-d1514152b424', 1, '|A ∪ B| = |A| + |B| − |A ∩ B|', true),
('ef2bda9c-bdfc-cad0-91b6-fa4a8ea77a03', '9d132d11-6b32-dc71-a0d2-d1514152b424', 2, '|A ∪ B| = |A| + |B| + |A ∩ B|', false),
('bff59762-a9d9-7746-c0a5-9d1946a5e324', '9d132d11-6b32-dc71-a0d2-d1514152b424', 3, '|A ∪ B| = |A| · |B|', false),
('bc0a0f6c-ba4c-5511-68dc-cb49ffb191ef', '9d132d11-6b32-dc71-a0d2-d1514152b424', 4, '|A ∪ B| = |A| + |B|', false),
('34a098e3-4913-530c-8f35-9e07f4c6dca5', '8fa597ea-169c-b5ea-c7d1-2772526fd599', 1, '83', false),
('d4473936-094c-c6bd-a85f-0aecf8a96436', '8fa597ea-169c-b5ea-c7d1-2772526fd599', 2, '50', false),
('4aceb616-aa44-65c9-a9df-667fa4431e81', '8fa597ea-169c-b5ea-c7d1-2772526fd599', 3, '66', false),
('99caed79-f576-dc38-79fd-7e7270da9641', '8fa597ea-169c-b5ea-c7d1-2772526fd599', 4, '67', true),
('772df040-72a7-8b09-fda8-3574dd50e460', '9a7b8dfb-f7f9-01f4-bd9d-2fa5e5c77975', 1, 'Egy sorozat tagjainak halmaza', false),
('e303fe68-9300-5f88-11d4-b3a93aee1832', '9a7b8dfb-f7f9-01f4-bd9d-2fa5e5c77975', 2, 'Pontok (csúcsok) és az őket összekötő vonalak (élek) halmaza', true),
('d47876da-c1d3-8de0-b4b5-8e55fb935fc9', '9a7b8dfb-f7f9-01f4-bd9d-2fa5e5c77975', 3, 'Függvény grafikonja', false),
('4e6526d5-68a5-f19d-ce81-8d49ecce3aaa', '9a7b8dfb-f7f9-01f4-bd9d-2fa5e5c77975', 4, 'Egy egyenletrendszer megoldáshalmaza', false),
('92889ff7-fe2e-2ce6-13a6-166d4ad5cf1f', 'f2248f2e-db98-25ea-f1d8-d2ee251a7be5', 1, 'A csúcs kerületét', false),
('2b47588a-716d-7c51-8705-ce6778205dfb', 'f2248f2e-db98-25ea-f1d8-d2ee251a7be5', 2, 'Az adott csúcsból kiinduló élek számát', true),
('0b295802-338b-8952-64be-dc54a717efee', 'f2248f2e-db98-25ea-f1d8-d2ee251a7be5', 3, 'A gráf éleinek számát', false),
('484b80c8-bbc1-d920-2da2-ddeb9f9541fe', 'f2248f2e-db98-25ea-f1d8-d2ee251a7be5', 4, 'A szomszédos csúcsok sorszámát', false),
('9dbc84e2-34e9-25cf-1854-8b51289246bb', '69618935-e2b5-8e81-a960-37252d1992bc', 1, 'A gráfban a páros fokú csúcsok száma páratlan', false),
('28cda776-61c8-68af-eaab-e71c759caf45', '69618935-e2b5-8e81-a960-37252d1992bc', 2, 'A gráfban minden fok páros', false),
('9470e9c3-764d-515f-100d-1ba837cf235d', '69618935-e2b5-8e81-a960-37252d1992bc', 3, 'A gráf csúcsai fokszámának összege az élek számának kétszerese', true),
('c65fd7a1-cbe5-45c7-6bc9-190152aa4f12', '69618935-e2b5-8e81-a960-37252d1992bc', 4, 'A gráf csúcsai fokszámának összege az élek száma', false),
('d55e4744-f1e4-72f4-4d41-673b914c46a8', '6cefa604-94a9-4bc9-7493-334ba98ad982', 1, 'A gráfban minden csúcs fokszáma páros, ezért az összeg is páros', false),
('3179d8ab-3852-99ec-6c06-e16108ae4377', '6cefa604-94a9-4bc9-7493-334ba98ad982', 2, 'Az élek számát indukcióval növeljük, és a csúcsok számát fixáljuk', false),
('a838d922-7a79-2adf-70f5-c5b812f04d9d', '6cefa604-94a9-4bc9-7493-334ba98ad982', 3, 'Minden él pontosan két csúcs fokszámához ad 1-et, így a fokszámok összege az élek számának kétszerese', true),
('48f5a3d7-66e4-a5f8-c257-63f7b19079cf', '6cefa604-94a9-4bc9-7493-334ba98ad982', 4, 'Minden él pontosan egy csúcs fokszámához ad 1-et, így a fokszámok összege megegyezik az élek számával', false),
('a7357bde-22f3-9af0-77cc-8141d32f7092', '4fe48fc8-57ca-a5f3-e601-22d9102a28e1', 1, 'n(n + 1) / 2', false),
('0078297b-dc51-4d2b-ab40-99f0ab60459d', '4fe48fc8-57ca-a5f3-e601-22d9102a28e1', 2, 'n²', false),
('fea1bf26-58c4-c3a8-5b02-688fb8a5cd25', '4fe48fc8-57ca-a5f3-e601-22d9102a28e1', 3, 'n − 1', false),
('a3250dc1-4b17-11e4-3d82-e2f831fff58e', '4fe48fc8-57ca-a5f3-e601-22d9102a28e1', 4, 'n(n − 1) / 2', true),
('d2a07011-f2f9-2720-8e78-328571247cd9', '8cc5770d-50f9-3e2f-bfc9-02e99d290249', 1, 'Olyan gráf, amelyben minden pont össze van kötve mindegyikkel', false),
('19270b37-7bd4-19d6-436a-f581bb92aa2e', '8cc5770d-50f9-3e2f-bfc9-02e99d290249', 2, 'Olyan gráf, amelynek van köre', false),
('76580d79-aec2-1cd6-d46c-ffdcd3f2f9b2', '8cc5770d-50f9-3e2f-bfc9-02e99d290249', 3, 'Összefüggő, körmentes gráf', true),
('5d5c3127-8b96-6e3c-f0cb-c22065172efa', '8cc5770d-50f9-3e2f-bfc9-02e99d290249', 4, 'Olyan gráf, amelyben minden fokszám páros', false),
('53f22de0-8070-d553-21a9-2af027f6596e', '94585531-00fe-176b-882d-ed647bbee898', 1, 'n − 1', true),
('4ec0f12a-5799-f7be-beee-bee74f6b9828', '94585531-00fe-176b-882d-ed647bbee898', 2, 'n', false),
('10d6e841-8b98-fc09-ebba-14ec7736f04f', '94585531-00fe-176b-882d-ed647bbee898', 3, 'n + 1', false),
('171de6b4-109b-0069-f9d4-b36c5bf6fea2', '94585531-00fe-176b-882d-ed647bbee898', 4, 'n(n − 1) / 2', false),
('482775fb-ec5e-ae38-cee6-1dd1900683ce', 'ca213f0c-a57a-cda8-e88b-c2e2611bf3ca', 1, 'Ha a gráf teljes', false),
('23284036-b3af-55cc-dd1d-15b82a04cfdb', 'ca213f0c-a57a-cda8-e88b-c2e2611bf3ca', 2, 'Ha a gráfban legalább egy csúcs foka 1', false),
('91244324-8431-5579-3c9c-1c976e4eb43d', 'ca213f0c-a57a-cda8-e88b-c2e2611bf3ca', 3, 'Ha a gráf összefüggő, és minden csúcs foka páros', true),
('7337c100-fea7-9720-f067-b2a4e4dc17ef', 'ca213f0c-a57a-cda8-e88b-c2e2611bf3ca', 4, 'Ha a gráf összefüggő, és minden csúcs foka páratlan', false),
('16f07295-0b35-ea6e-0b94-2fb666987e0c', 'ed3e4028-12d5-1625-0f52-4924be292e4a', 1, 'Ha összefüggő, és pontosan 1 páratlan fokú csúcsa van', false),
('e3f3cf9e-e700-587d-7fa1-474144de006f', 'ed3e4028-12d5-1625-0f52-4924be292e4a', 2, 'Ha összefüggő, és minden csúcs foka páratlan', false),
('e8c6656d-8e52-fc3d-08ba-cffd7460f22f', 'ed3e4028-12d5-1625-0f52-4924be292e4a', 3, 'Ha összefüggő, és legalább 3 páratlan fokú csúcsa van', false),
('7870020b-900c-5df8-4593-475f60e865ff', 'ed3e4028-12d5-1625-0f52-4924be292e4a', 4, 'Ha összefüggő, és pontosan 0 vagy 2 páratlan fokú csúcsa van', true),
('ae94aca3-6701-e70e-3f68-2e79b7defb2b', 'f9a0e1c4-b74d-877f-a7e3-3d21675293e0', 1, 'Olyan kör, amely a gráf minden élén pontosan egyszer megy át', false),
('3b2b64c0-456b-514b-e97a-26c642bca1b7', 'f9a0e1c4-b74d-877f-a7e3-3d21675293e0', 2, 'Olyan kör, amely a legtöbb élet tartalmazza', false),
('c2be8016-1009-c575-4f8c-94d752b6da48', 'f9a0e1c4-b74d-877f-a7e3-3d21675293e0', 3, 'Olyan kör, amelynek hossza páros', false),
('b76790d3-16a6-6710-3bc8-ed386167c277', 'f9a0e1c4-b74d-877f-a7e3-3d21675293e0', 4, 'Olyan kör, amely a gráf minden csúcsán pontosan egyszer megy át', true),
('cea8caa6-4ffa-f138-300e-d19e960a50b6', 'b197e1ed-1bfd-f93a-e1ab-4de01ca3bfbd', 1, 'Ha lerajzolható a síkra úgy, hogy az élek nem metszik egymást', true),
('9199f427-a725-1ee9-695c-0cc4d7a7bfd1', 'b197e1ed-1bfd-f93a-e1ab-4de01ca3bfbd', 2, 'Ha a gráfnak nincs köre', false),
('90d80677-007e-37e6-fb28-bc0e5ad0d5a4', 'b197e1ed-1bfd-f93a-e1ab-4de01ca3bfbd', 3, 'Ha minden fokszám 2', false),
('2866b2e3-04b0-9abd-05ab-73865a93510f', 'b197e1ed-1bfd-f93a-e1ab-4de01ca3bfbd', 4, 'Ha összefüggő', false),
('197ae8f7-9910-b5f3-4d57-64ab078cc082', '8c60e7a1-f67e-c630-bf8d-9faca5725f75', 1, 'C − É − T = 2', false),
('a22dace0-73ce-32c1-2581-8f966815317b', '8c60e7a1-f67e-c630-bf8d-9faca5725f75', 2, 'C · É = T', false),
('2f7b1a84-d5e1-e83d-f1df-c751caabefc6', '8c60e7a1-f67e-c630-bf8d-9faca5725f75', 3, 'C − É + T = 2, ahol T a tartományok száma (a külső tartománnyal együtt)', true),
('9810a644-4dae-e417-bf58-893abe479cbc', '8c60e7a1-f67e-c630-bf8d-9faca5725f75', 4, 'C + É + T = 2', false),
('f3cbb7b9-78df-961f-fca2-8eacf1cfbd55', '109df418-9227-55de-bf21-982eb6385e6f', 1, 'Élek színezése, hogy minden él azonos színű legyen', false),
('b54bf92d-295d-f847-3555-77e0ff5de228', '109df418-9227-55de-bf21-982eb6385e6f', 2, 'A gráf csúcsainak fokszám szerinti rendezése', false),
('c06a7ad5-1474-f881-9b18-b9235b2e183e', '109df418-9227-55de-bf21-982eb6385e6f', 3, 'A gráf élei hosszának összege', false),
('1234a090-9082-f60b-cd07-eb38dd09ba02', '109df418-9227-55de-bf21-982eb6385e6f', 4, 'Csúcsok olyan színezése, hogy szomszédos csúcsok különböző színűek', true),
('7e4388f7-43c8-44d1-799a-cd6e3b4eab98', '4891c137-dab5-ccce-3f1e-75d58ad0c959', 1, 'Minden gráf kiszínezhető két színnel', false),
('5289ec62-20c3-7cbe-8758-ed2291c64886', '4891c137-dab5-ccce-3f1e-75d58ad0c959', 2, 'Minden fa kiszínezhető legalább négy színnel', false),
('c34efed3-5c9e-3b23-3cfe-38bec6bc3cb4', '4891c137-dab5-ccce-3f1e-75d58ad0c959', 3, 'Minden gráf kiszínezhető négy színnel', false),
('0c419ed0-2a91-32fb-f698-c252190eca12', '4891c137-dab5-ccce-3f1e-75d58ad0c959', 4, 'Minden síkgráf csúcsai kiszínezhetők legfeljebb négy színnel úgy, hogy szomszédos csúcsok különböző színűek legyenek', true),
('444cf141-adec-fc22-26f2-5cde054771f9', 'd02b3832-c532-d9b5-e854-d9d8e4422193', 1, 'Olyan gráf, amelynek minden éle ugyanolyan hosszú', false),
('e3d873a9-9781-92db-8aec-19cf608ec954', 'd02b3832-c532-d9b5-e854-d9d8e4422193', 2, 'Olyan gráf, amelyben bármely két csúcs között van út', true),
('2f7ef9df-3783-408f-3947-46206c5d8f29', 'd02b3832-c532-d9b5-e854-d9d8e4422193', 3, 'Olyan gráf, amelyben minden csúcs foka 2', false),
('017c1ae3-ce1c-ae37-e270-ea5540e64e47', 'd02b3832-c532-d9b5-e854-d9d8e4422193', 4, 'Olyan gráf, amelyben nincs kör', false),
('6b080748-0a7b-648b-c82c-7ac6cda0cc16', 'f1835171-9168-0d34-c2e0-bc9b940d7055', 1, '24', true),
('8cd5dc8a-03ff-6aa8-6d50-629f50fac5c1', 'f1835171-9168-0d34-c2e0-bc9b940d7055', 2, '120', false),
('284a1801-4413-4c8c-f2dc-618a14d4839c', 'f1835171-9168-0d34-c2e0-bc9b940d7055', 3, '60', false),
('c721a42f-a065-50e7-0324-c58340d77dd2', 'f1835171-9168-0d34-c2e0-bc9b940d7055', 4, '12', false),
('dee7c8de-1bc5-081f-8ad6-3b0425fb80a4', 'cd3f4ebf-56ca-6cb4-aed3-1c17b8737d4e', 1, '9000', false),
('6680713b-c2c7-b456-7b98-9c1dc938d1e5', 'cd3f4ebf-56ca-6cb4-aed3-1c17b8737d4e', 2, '4536', true),
('3548fb7d-bcf7-99e5-c90f-fe8ea9ac1d69', 'cd3f4ebf-56ca-6cb4-aed3-1c17b8737d4e', 3, '5040', false),
('b789d37a-6a8e-105a-9aaa-b9dda28a7142', 'cd3f4ebf-56ca-6cb4-aed3-1c17b8737d4e', 4, '3024', false),
('2524185b-4157-f418-c576-451ba4e4b392', '05a1acd2-f8b3-d36d-ba9a-60432b7574ba', 1, '45', false),
('b877d6e1-0fed-e3cf-6063-27381584bbbd', '05a1acd2-f8b3-d36d-ba9a-60432b7574ba', 2, '3125', true),
('fdcad234-dda1-ae92-16e3-d8bd4fb55669', '05a1acd2-f8b3-d36d-ba9a-60432b7574ba', 3, '625', false),
('240df787-091b-1ba0-21d0-9a47e5d6e5af', '05a1acd2-f8b3-d36d-ba9a-60432b7574ba', 4, '15625', false),
('73a42b1d-1d36-ffc5-1586-f094e6cc8ed4', '5d97f6e0-55cf-aeee-727f-2dde4b8997f7', 1, '1000', false),
('80af2427-9e92-2c19-2b09-b0afd5f505d5', '5d97f6e0-55cf-aeee-727f-2dde4b8997f7', 2, '30', false),
('7a47e369-a4f0-5c28-c3c4-64ec64511936', '5d97f6e0-55cf-aeee-727f-2dde4b8997f7', 3, '120', true),
('ba14169f-304e-7a55-eee6-a5b71250d1c9', '5d97f6e0-55cf-aeee-727f-2dde4b8997f7', 4, '720', false),
('4c7f1aa5-c52e-bc40-55f9-192c91f77611', '395a1cfa-e7d6-3376-4dee-50e6060287ed', 1, '1000', false),
('86f4badc-ec99-b183-4d54-d87c83faca7f', '395a1cfa-e7d6-3376-4dee-50e6060287ed', 2, '30', false),
('5626dfa1-c99e-8105-8e74-d7519593bcea', '395a1cfa-e7d6-3376-4dee-50e6060287ed', 3, '720', true),
('79b28ab7-4e68-5c47-be2e-e3ae9e048e68', '395a1cfa-e7d6-3376-4dee-50e6060287ed', 4, '120', false),
('14e795ab-acb2-e9e4-a8ca-60adae0ca0c1', '5fa3347e-d5a8-eba5-4e17-d996a0d7a88f', 1, '90 · 89 · 88 · 87 · 86', false),
('5e4e5514-19be-adb2-4f90-aa25e6b0ea84', '5fa3347e-d5a8-eba5-4e17-d996a0d7a88f', 2, '5!', false),
('81588a6f-165a-9d4c-2b70-b41022782343', '5fa3347e-d5a8-eba5-4e17-d996a0d7a88f', 3, 'C(90; 5) = 43 949 268', true),
('1a1ed00f-e203-3680-769e-cb9cd26d99a7', '5fa3347e-d5a8-eba5-4e17-d996a0d7a88f', 4, '90⁵', false),
('c5465c66-2cd8-a4dc-4b5e-897017b9b536', 'f5b45cff-c434-93d8-ccc2-9d17e7bfb8d4', 1, '24', false),
('9212732a-207c-13e3-68be-ac1ba2cf6e8d', 'f5b45cff-c434-93d8-ccc2-9d17e7bfb8d4', 2, '720', false),
('cad6ee0c-b828-0c10-394d-975bbcba81bc', 'f5b45cff-c434-93d8-ccc2-9d17e7bfb8d4', 3, '120', true),
('cbbfd285-8f21-52f5-f75f-3b678f5ac043', 'f5b45cff-c434-93d8-ccc2-9d17e7bfb8d4', 4, '60', false),
('237579d3-63c3-161f-46d7-5febed60c3fd', '59aa3aec-408e-b639-fa67-90d01d504bf1', 1, '4', false),
('2907bc38-cee4-4ab9-0ac3-3b1be352c6c4', '59aa3aec-408e-b639-fa67-90d01d504bf1', 2, '12', true),
('1b6368e0-fb27-33b5-b5f9-409df76020a2', '59aa3aec-408e-b639-fa67-90d01d504bf1', 3, '6', false),
('a59fbd64-be33-1f65-39fd-d8748f611ac7', '59aa3aec-408e-b639-fa67-90d01d504bf1', 4, '24', false),
('37602ab2-6d9a-788a-3755-a6d292e82497', 'e601b896-2c6b-1a75-f692-d2da71e25181', 1, '15', false),
('c3429be8-a021-f85e-8c79-858a0a6ae352', 'e601b896-2c6b-1a75-f692-d2da71e25181', 2, '125', true),
('8caa5cff-b1a7-f527-aef6-c71447521253', 'e601b896-2c6b-1a75-f692-d2da71e25181', 3, '60', false),
('8f661c76-accf-c075-0ea2-3b2ffed6782d', 'e601b896-2c6b-1a75-f692-d2da71e25181', 4, '10', false),
('ab9c89f5-7fc6-928c-a4fa-258839a60749', '9c6dfad7-9e27-842a-2167-f51ec8e7ee4b', 1, 'Az első helyre n, a másodikra n − 1, …, az utolsóra 1 elem közül választhatunk, a szorzási szabály szerint n · (n − 1) · … · 1', true),
('d8bcd6d7-0359-166a-279f-f176d39be5b3', '9c6dfad7-9e27-842a-2167-f51ec8e7ee4b', 2, 'Az első helyre n, a másodikra n − 1 elem közül választhatunk, ezért n + (n − 1) + … + 1', false),
('06c38013-a698-5a6d-d705-5c1bda8dad8e', '9c6dfad7-9e27-842a-2167-f51ec8e7ee4b', 3, 'Az elemeket n-szer kiválasztjuk, így n · n', false),
('0ed054c7-d652-7be8-cc1a-5fe956268a57', '9c6dfad7-9e27-842a-2167-f51ec8e7ee4b', 4, 'Az első helyre n elem közül választunk, a többi sorrend már adott', false),
('6ab20287-e228-9cb2-2b37-b4d776aed527', '72ba44e7-1d8e-154e-ce13-d90de08cbd80', 1, 'A k elemű sorrendes kiválasztások száma n!/(n − k)!, és minden k elemű halmazt k!-félképpen rendezhetünk sorba, ezért osztunk k!-sal', true),
('0f1a1d11-874a-65e4-2646-1beb45a169e2', '72ba44e7-1d8e-154e-ce13-d90de08cbd80', 2, 'A k elemű sorrendes kiválasztások száma n!, osztva k-val', false),
('a0d68970-bc5f-5601-4e5f-0c32f9ee1391', '72ba44e7-1d8e-154e-ce13-d90de08cbd80', 3, 'A k elemű sorrendes kiválasztások száma nᵏ, osztva k!-sal', false),
('bf9b7e7a-4535-c9da-6cd2-f03bbe3322a7', '72ba44e7-1d8e-154e-ce13-d90de08cbd80', 4, 'A k elemű sorrendes kiválasztások száma n!/(n − k)!, szorozva k!-sal', false),
('d5d3ecc1-b35f-c750-6f1a-bb66c385f52e', '92f8781b-cb3e-4ba0-ca62-21d7eda5503c', 1, '(a + b)ⁿ⁺¹ = (a + b)ⁿ · (a + b)ⁿ', false),
('dfefbd11-2ef1-e0f0-2ff7-2052749cdb4f', '92f8781b-cb3e-4ba0-ca62-21d7eda5503c', 2, '(a + b)ⁿ⁺¹ = (a + b)(a + b)ⁿ, a tagokat összevonva a C(n, k) + C(n, k − 1) = C(n + 1, k) azonosság adja az új együtthatókat', true),
('64f73614-8117-a1e0-bf55-591b79ed5911', '92f8781b-cb3e-4ba0-ca62-21d7eda5503c', 3, '(a + b)ⁿ⁺¹ = (a + b)ⁿ + 1', false),
('6fa70431-9336-3d8d-0d6a-fc183949eb0f', '92f8781b-cb3e-4ba0-ca62-21d7eda5503c', 4, '(a + b)ⁿ⁺¹ = aⁿ⁺¹ + bⁿ⁺¹', false),
('615a6e87-362f-5a70-53c0-4bac2a942123', '5952cbaf-04b5-93d9-79dc-60047021e558', 1, 'Indirekt: ha minden skatulyában legfeljebb 1 tárgy lenne, akkor legfeljebb n tárgyat tettünk volna el, ez ellentmond az n + 1 tárgynak', true),
('9fcf5cb9-8536-147a-7aa1-09a8f175179b', '5952cbaf-04b5-93d9-79dc-60047021e558', 2, 'Ha minden skatulyában legalább 2 tárgy lenne, akkor n + 1 tárgy kevés lenne', false),
('4918304c-a461-6b83-8331-82bc6258fe8e', '5952cbaf-04b5-93d9-79dc-60047021e558', 3, 'A tárgyak számát osztjuk a skatulyák számával, és az eredmény egész', false),
('101c1f03-2975-755e-c162-ddb1ec86df9a', '5952cbaf-04b5-93d9-79dc-60047021e558', 4, 'Teljes indukcióval a skatulyák színeire', false),
('0a014ee5-f052-6c59-bd9d-d3bcfcf2321e', 'a36d415f-e4e8-7fff-8944-9d8bed33422c', 1, 'Minden csúcsnak 2 szomszédja van, így az élek száma n', false),
('3585bb01-c40a-cfa4-1beb-3ed633f1993e', 'a36d415f-e4e8-7fff-8944-9d8bed33422c', 2, 'A fa összes csúcsa párosával össze van kötve, így n(n − 1)/2 él van', false),
('2c13f6dd-609f-0492-450c-2bee2422b4e6', 'a36d415f-e4e8-7fff-8944-9d8bed33422c', 3, 'A fa éleinek száma a magasságától függ', false),
('72f29732-eea9-f2a3-30e7-97f71ed11f75', 'a36d415f-e4e8-7fff-8944-9d8bed33422c', 4, 'Indukcióval: egy levelet (1 fokú csúcsot) elhagyva n − 1 csúcsú fát kapunk, amelynek (n − 2) éle van, a levél élével együtt n − 1', true);
insert into public.oral_topics (slug, name, description, sort_order) values ('valoszinuseg', 'Valószínűségszámítás', 'Események, klasszikus és geometriai valószínűség, feltételes valószínűség, eloszlások, várható érték.', 12)
on conflict (slug) do update set name = excluded.name, description = excluded.description, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'b3c35a05-f072-cc09-4bb2-d122108d38f5', id, 'fogalom', 'Mit nevezünk eseménytérnek?', null, 'Az eseménytér jele Ω, egy esemény az eseménytér részhalmaza.', 1 from public.oral_topics where slug = 'valoszinuseg'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '7e65b56c-8790-2322-cf31-4a198270cd94', id, 'fogalom', 'Mi a klasszikus valószínűségi modell?', null, 'A klasszikus modell feltétele, hogy minden elemi esemény egyformán valószínű.', 2 from public.oral_topics where slug = 'valoszinuseg'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '93251cf7-d718-a1d8-047a-03ced052b342', id, 'fogalom', 'Mit jelent az, hogy két esemény kizárja egymást?', null, 'Kizáró események valószínűségei összeadhatók.', 3 from public.oral_topics where slug = 'valoszinuseg'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'dc808d04-e9cc-3eb9-1a7b-9986d7584cfc', id, 'fogalom', 'Mi a komplementer esemény (A̅) valószínűsége?', null, 'A és komplementere együtt a biztos eseményt adják.', 4 from public.oral_topics where slug = 'valoszinuseg'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '441d1885-f15e-5265-6980-9e14dbd28527', id, 'keplet', 'Mi az A és B események uniójának valószínűsége?', null, 'A közös rész kétszer számítódik, ezért le kell vonni.', 5 from public.oral_topics where slug = 'valoszinuseg'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '3e657b47-eca1-ecdd-8d2e-2c370514268c', id, 'fogalom', 'Mikor független két esemény?', null, 'Független események esetén az egyik bekövetkezése nem befolyásolja a másik valószínűségét.', 6 from public.oral_topics where slug = 'valoszinuseg'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '84251f46-f027-307f-a1f5-1c6cd61762db', id, 'fogalom', 'Mi a feltételes valószínűség definíciója (P(B) > 0)?', null, 'Az A esemény valószínűsége annak ismeretében, hogy B bekövetkezett.', 7 from public.oral_topics where slug = 'valoszinuseg'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'c9b61804-1ebc-4173-c74a-c0540ea86389', id, 'tetel', 'Mit mond ki a szorzási szabály két eseményre?', null, 'A feltételes valószínűség definíciójának átrendezéséből adódik.', 8 from public.oral_topics where slug = 'valoszinuseg'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '0e1839a8-f36b-1ccb-47c5-7b14bcf76c53', id, 'tetel', 'Mit mond ki a teljes valószínűség tétele (B₁, …, Bₙ teljes eseményrendszer)?', null, 'Az A esemény valószínűségét a feltételes valószínűségek súlyozott összegeként számítjuk.', 9 from public.oral_topics where slug = 'valoszinuseg'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'f28a4cf8-d7de-edfd-4b16-291f67206fe0', id, 'tetel', 'Mit mond ki a Bayes-tétel?', null, 'A feltételes valószínűséget megfordítja.', 10 from public.oral_topics where slug = 'valoszinuseg'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '960c7ac1-5bd9-5313-004f-58f0f2052cf9', id, 'keplet', 'Egy betegség gyakorisága 1%. A teszt 90%-ban kimutatja a beteget, és az egészségesek 5%-ánál hibásan pozitív. Mennyi a valószínűsége annak, hogy valaki beteg, ha a teszt pozitív?', null, 'P(beteg | pozitív) = 0,01 · 0,9 / (0,01 · 0,9 + 0,99 · 0,05) = 0,009 / 0,0585 ≈ 0,154.', 11 from public.oral_topics where slug = 'valoszinuseg'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'e4e2c72f-0aaa-8b5f-3393-ea26f9036a16', id, 'fogalom', 'Mi a valószínűségi változó?', null, 'A valószínűségi változó értékeinek és valószínűségeinek összessége az eloszlás.', 12 from public.oral_topics where slug = 'valoszinuseg'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '7b20e462-2f4d-6b5b-0e4c-349ebf81c08b', id, 'fogalom', 'Mi a diszkrét valószínűségi változó várható értéke?', null, 'A várható érték az értékek valószínűségekkel súlyozott átlaga.', 13 from public.oral_topics where slug = 'valoszinuseg'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '4a748da2-4f0f-6276-3cd7-d0afdf7e0109', id, 'keplet', 'Mennyi a szabályos dobókocka dobásának várható értéke?', null, '(1 + 2 + … + 6) / 6 = 21/6 = 3,5.', 14 from public.oral_topics where slug = 'valoszinuseg'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'f5fa3d0b-924a-b181-3b44-b381f894d8e4', id, 'fogalom', 'Mi a valószínűségi változó szórásnégyzete (varianciája)?', null, 'A szórásnégyzet a várható értéktől való eltérés négyzetének várható értéke.', 15 from public.oral_topics where slug = 'valoszinuseg'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '5f056b9a-8e29-b6ad-fc66-b65eae8d0c15', id, 'keplet', 'Mennyi a szabályos dobókocka dobásának szórásnégyzete?', null, 'E(X²) = 91/6, E(X)² = 49/4, a különbség 35/12.', 16 from public.oral_topics where slug = 'valoszinuseg'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '961ae195-ab23-4364-46c2-79f16f2b2542', id, 'fogalom', 'Mikor mondjuk, hogy X binomiális eloszlású n és p paraméterrel?', null, 'A sikerek számának eloszlása visszatevéses mintavételnél.', 17 from public.oral_topics where slug = 'valoszinuseg'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '0cc07f3f-63d8-8718-879e-2e12553fec41', id, 'tetel', 'Mi a binomiális eloszlás valószínűségi függvénye?', null, 'A k sikert C(n, k)-féleképpen helyezhetjük el az n kísérlet között.', 18 from public.oral_topics where slug = 'valoszinuseg'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '6eff60db-7d0b-5757-ea47-7915cd5f41dc', id, 'keplet', 'Mi a binomiális eloszlás várható értéke és szórásnégyzete?', null, 'Minden kísérlet várható értéke p, szórásnégyzete p(1 − p), és n független kísérletet összeadunk.', 19 from public.oral_topics where slug = 'valoszinuseg'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '6a261e1c-070b-4da1-c5c6-c7d62afd9dc8', id, 'keplet', 'Mi a valószínűsége annak, hogy egy érmét 4-szer feldobva pontosan 2 fej lesz?', null, 'C(4; 2) / 2⁴ = 6/16 = 3/8.', 20 from public.oral_topics where slug = 'valoszinuseg'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '02c65f73-4897-5e28-c209-e39bd1493328', id, 'keplet', 'Mi a valószínűsége annak, hogy 3 dobókockával dobva legalább egy hatos lesz?', null, '1 − (5/6)³ = 91/216.', 21 from public.oral_topics where slug = 'valoszinuseg'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'ddede67f-c04c-794c-318d-148875561217', id, 'keplet', 'Mi a valószínűsége annak, hogy két szabályos dobókockával dobva az összeg 7?', null, 'A 36 egyformán valószínű kimenetel közül 6 kedvező.', 22 from public.oral_topics where slug = 'valoszinuseg'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '0e44426d-ddb9-33a2-0358-448dc2894318', id, 'keplet', 'Egy 52 lapos francia kártyapakliból két lapot húzunk visszatevés nélkül. Mi a valószínűsége, hogy mindkettő ász?', null, '(4/52) · (3/51) = 1/221.', 23 from public.oral_topics where slug = 'valoszinuseg'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '68956060-54d8-5a50-7ecc-216feef09251', id, 'keplet', 'Egy urnában 3 piros és 7 kék golyó van. Két golyót húzunk visszatevés nélkül. Mi a valószínűsége, hogy különböző színűek?', null, 'C(3; 1) · C(7; 1) / C(10; 2) = 21/45 = 7/15.', 24 from public.oral_topics where slug = 'valoszinuseg'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'dc5e2389-f49b-cfff-b56e-99f9ac8905e0', id, 'fogalom', 'Mi a geometriai valószínűség?', null, 'Végtelen, folytonos eseménytér esetén használjuk.', 25 from public.oral_topics where slug = 'valoszinuseg'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'eb5643b2-7bfd-e424-1cec-4e202fc1369d', id, 'keplet', 'Egy 2 cm oldalú négyzetbe véletlenszerűen pontot választunk. Mi a valószínűsége, hogy a pont a négyzet középpontja körüli 1 cm sugarú körbe esik?', null, 'A kör területe π, a négyzeté 4, így a valószínűség π/4.', 26 from public.oral_topics where slug = 'valoszinuseg'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '17b2dc3c-c024-7a9e-42f1-e2f75b4168cf', id, 'keplet', 'Valaki egy 2 perces időszakban egyenletes eloszlással érkezik. Mi a valószínűsége, hogy az első 30 másodpercben érkezik?', null, 'A 0,5 perces szakasz a 2 perces szakasz negyede.', 27 from public.oral_topics where slug = 'valoszinuseg'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '9f3d6e20-6421-b98f-b10d-9fc71b2643d1', id, 'tetel', 'Mit mond ki a nagy számok törvénye?', null, 'A relatív gyakoriság stabilizálódik, bár az abszolút eltérés növekedhet.', 28 from public.oral_topics where slug = 'valoszinuseg'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '0a1595d1-100a-06d8-6465-ceff23d63691', id, 'fogalom', 'Mi a teljes eseményrendszer?', null, 'A teljes eseményrendszer valószínűségeinek összege 1.', 29 from public.oral_topics where slug = 'valoszinuseg'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '89b465e8-ceb7-6f22-708e-882c831ced32', id, 'fogalom', 'Mi a biztos és a lehetetlen esemény valószínűsége?', null, 'A biztos esemény mindig bekövetkezik, a lehetetlen soha.', 30 from public.oral_topics where slug = 'valoszinuseg'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'b6efef4c-4bc8-7bd8-9015-b8e12fe15225', id, 'keplet', 'P(A) = 0,5, P(B) = 0,4, P(A ∩ B) = 0,2. Mennyi P(A ∪ B)?', null, '0,5 + 0,4 − 0,2 = 0,7.', 31 from public.oral_topics where slug = 'valoszinuseg'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'e57e28b1-3f59-2a45-7fc2-8ded34506d55', id, 'keplet', 'P(A) = 0,5, P(B) = 0,4, A és B függetlenek. Mennyi P(A ∩ B)?', null, 'Független eseményeknél a szorzat: 0,5 · 0,4 = 0,2.', 32 from public.oral_topics where slug = 'valoszinuseg'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '3c8be8e9-783c-c81e-29af-b28ae46aa2ad', id, 'keplet', 'P(A ∩ B) = 0,2, P(B) = 0,5. Mennyi P(A | B)?', null, 'P(A | B) = 0,2 / 0,5 = 0,4.', 33 from public.oral_topics where slug = 'valoszinuseg'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'de575ec5-e0d4-7856-932f-b65c2ab34934', id, 'bizonyitas', 'Hogyan bizonyítható, hogy P(A̅) = 1 − P(A)?', null, 'A kizáró események valószínűsége összeadódik, az uniójuk valószínűsége 1.', 34 from public.oral_topics where slug = 'valoszinuseg'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '3da3db08-c1ff-26c2-77c9-ccb00a579e56', id, 'bizonyitas', 'Hogyan bizonyítható, hogy P(A ∪ B) = P(A) + P(B) − P(A ∩ B)?', null, 'P(A) = P(A \ B) + P(A ∩ B), és P(B) = P(B \ A) + P(A ∩ B).', 35 from public.oral_topics where slug = 'valoszinuseg'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'f028ba3d-d053-1341-133b-b12a6d9678a6', id, 'keplet', 'Egy dobókockát 600-szor dobunk fel. Hányszor várunk hatost (várható érték)?', null, 'A binomiális eloszlás várható értéke n · p = 600 · 1/6 = 100.', 36 from public.oral_topics where slug = 'valoszinuseg'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '9cab3c27-2706-5933-3bb8-6727850ae476', id, 'keplet', 'Mennyi a binomiális eloszlás várható értéke, ha n = 10 és p = 0,3?', null, 'E = np = 10 · 0,3 = 3.', 37 from public.oral_topics where slug = 'valoszinuseg'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '74d0eef1-3baa-1c65-c9ed-fc9c70a42aea', id, 'fogalom', 'Mi a valószínűségi változó eloszlásfüggvénye?', null, 'Az eloszlásfüggvény monoton növekvő, értéke 0 és 1 között van.', 38 from public.oral_topics where slug = 'valoszinuseg'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'd863a1db-71a8-4f49-7619-96ec6f4d68e4', id, 'fogalom', 'Mi a normális eloszlás ismertetőjele?', null, 'A normális eloszlást két paramétere határozza meg: a várható érték és a szórás.', 39 from public.oral_topics where slug = 'valoszinuseg'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'c91ad252-b5f0-5e24-0202-d206365dfa7a', id, 'tetel', 'Hány százalék esik a normális eloszlás várható értékétől egy szórásnyi távolságon belülre (kb.)?', null, 'A 68–95–99,7 szabály: 1, 2, illetve 3 szórásnyi távolságon belül kb. ennyi az értékek aránya.', 40 from public.oral_topics where slug = 'valoszinuseg'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '28f33d0e-6736-fbb0-fe02-df0f342b6593', id, 'fogalom', 'Mi a Bernoulli-kísérletsorozat?', null, 'A binomiális eloszlás ilyen kísérletsorozat sikereinek számát adja.', 41 from public.oral_topics where slug = 'valoszinuseg'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '58c934fb-1248-5ec0-3861-5b9f5d61cd9e', id, 'fogalom', 'Mit nevezünk visszatevéses mintavételnek?', null, 'Visszatevéses mintavételnél a valószínűségek a húzások között nem változnak.', 42 from public.oral_topics where slug = 'valoszinuseg'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '005ab68f-cb65-15f9-bb06-48afb1fe91d5', id, 'fogalom', 'Mit nevezünk visszatevés nélküli mintavételnek?', null, 'Ilyenkor a valószínűség kombinációkkal számolható: kedvező / összes.', 43 from public.oral_topics where slug = 'valoszinuseg'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '9c43769a-03dd-abed-822c-5ca8e1ea1c13', id, 'keplet', 'Egy dobozban 4 piros és 6 kék golyó van. Hármat húzunk visszatevés nélkül. Mi a valószínűsége, hogy mind kék?', null, 'C(6; 3) / C(10; 3) = 20 / 120 = 1/6.', 44 from public.oral_topics where slug = 'valoszinuseg'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '4c55a3b9-027f-c695-e891-8e9ff9d23c9c', id, 'keplet', 'Egy érmét ötször dobunk fel. Mi a valószínűsége, hogy pontosan háromszor lesz fej?', null, 'C(5; 3) / 2⁵ = 10 / 32 = 5/16.', 45 from public.oral_topics where slug = 'valoszinuseg'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '7c3a00c8-8006-9393-94de-a4e97d72e3b6', id, 'keplet', 'Két kockával dobva mi a valószínűsége, hogy az összeg legalább 10?', null, 'Kedvező: (4;6), (5;5), (6;4), (5;6), (6;5), (6;6), összesen 6 a 36-ból.', 46 from public.oral_topics where slug = 'valoszinuseg'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'a9744bcb-a75c-ac74-ea6f-fba2e3a367f7', id, 'keplet', 'Egy lottón 5 számot húznak 90-ből. Mi a valószínűsége, hogy egy adott szelvényen mind az 5 szám találat?', null, 'Az összes lehetséges húzás C(90; 5) = 43 949 268, és ebből egy kedvező.', 47 from public.oral_topics where slug = 'valoszinuseg'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '7f6c85e5-dea9-c157-3186-992dd643be75', id, 'keplet', 'Mi a valószínűsége, hogy három kockával dobva mindhárom ugyanazt mutatja?', null, '6 kedvező eset van 216-ból.', 48 from public.oral_topics where slug = 'valoszinuseg'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'd6af7675-74e8-a687-fa77-fdc6e2cd56ef', id, 'keplet', 'Egy dobozban 5 jó és 3 hibás termék van. Két terméket húzunk visszatevés nélkül. Mi a valószínűsége, hogy pontosan egy hibás?', null, 'C(5; 1) · C(3; 1) / C(8; 2) = 15/28.', 49 from public.oral_topics where slug = 'valoszinuseg'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '4286a907-35f7-a053-c96d-49b84eb32e62', id, 'tetel', 'Mit mond ki a szorzási szabály függetlenségre három eseményre?', null, 'A teljes függetlenség erősebb a páronkénti függetlenségnél.', 50 from public.oral_topics where slug = 'valoszinuseg'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'cee45894-b18b-f3e7-bc36-dd3f851722b5', id, 'keplet', 'Mi a valószínűsége, hogy egy 0,6 és egy 0,5 találati valószínűségű lövő is talál (függetlenek)?', null, '0,6 · 0,5 = 0,3.', 51 from public.oral_topics where slug = 'valoszinuseg'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '8b74cd3d-b032-5053-7a46-2601833123d5', id, 'keplet', 'Mi a valószínűsége, hogy egy 0,6 és egy 0,5 találati valószínűségű lövő közül legalább az egyik talál (függetlenek)?', null, '1 − (1 − 0,6)(1 − 0,5) = 1 − 0,2 = 0,8.', 52 from public.oral_topics where slug = 'valoszinuseg'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'c6b85668-9582-12ec-2078-cf9a5371da63', id, 'keplet', 'Egy 10 kérdéses tesztben mindegyiknél 4 választási lehetőség van, találgatunk. Mennyi a helyes válaszok várható száma?', null, 'Binomiális eloszlás: n · p = 10 · 1/4 = 2,5.', 53 from public.oral_topics where slug = 'valoszinuseg'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '420c5c16-1d96-d011-ea77-8e283952fd13', id, 'keplet', 'Mennyi a binomiális eloszlás szórásnégyzete, ha n = 20, p = 0,5?', null, 'n · p · (1 − p) = 20 · 0,25 = 5.', 54 from public.oral_topics where slug = 'valoszinuseg'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '532fa03b-dae4-b721-9654-c58f1efe5fb8', id, 'fogalom', 'Mi a valószínűségi változó szórása?', null, 'D(X) = √(D²(X)).', 55 from public.oral_topics where slug = 'valoszinuseg'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '81d0e013-4597-78e5-1dab-8a15b1ff6b58', id, 'tetel', 'Mit állít a várható érték linearitása?', null, 'A lineáris transzformáció a várható értéket ugyanúgy transzformálja.', 56 from public.oral_topics where slug = 'valoszinuseg'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'b51fa33a-7c4a-0087-8952-98ea11812977', id, 'tetel', 'Hogyan változik a szórásnégyzet, ha X-et a-val szorozzuk és b-t hozzáadunk?', null, 'Az eltolás nem változtatja a szóródást, a szorzó négyzetesen hat.', 57 from public.oral_topics where slug = 'valoszinuseg'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '8dae9032-600b-f6bf-a3d4-2144ebd73edd', id, 'keplet', 'Egy fogadás nyerési valószínűsége 0,3, nyeremény 200 Ft, vesztés esetén 50 Ft a veszteség. Mennyi a várható nyereség?', null, '0,3 · 200 − 0,7 · 50 = 60 − 35 = 25.', 58 from public.oral_topics where slug = 'valoszinuseg'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '663e41a4-f87e-243a-f576-12d51ba11c30', id, 'bizonyitas', 'Hogyan bizonyítható, hogy független A és B esetén A és B komplementere is független?', null, 'Az A eseményt A ∩ B és A ∩ B̅ kizáró részekre bontjuk.', 59 from public.oral_topics where slug = 'valoszinuseg'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'ae722795-3bed-40da-bfcb-6eb60ac90912', id, 'bizonyitas', 'Hogyan bizonyítható a Bayes-tétel?', null, 'A feltételes valószínűség definíciójából és a szorzási szabályból adódik.', 60 from public.oral_topics where slug = 'valoszinuseg'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
delete from public.oral_question_options where question_id in ('b3c35a05-f072-cc09-4bb2-d122108d38f5','7e65b56c-8790-2322-cf31-4a198270cd94','93251cf7-d718-a1d8-047a-03ced052b342','dc808d04-e9cc-3eb9-1a7b-9986d7584cfc','441d1885-f15e-5265-6980-9e14dbd28527','3e657b47-eca1-ecdd-8d2e-2c370514268c','84251f46-f027-307f-a1f5-1c6cd61762db','c9b61804-1ebc-4173-c74a-c0540ea86389','0e1839a8-f36b-1ccb-47c5-7b14bcf76c53','f28a4cf8-d7de-edfd-4b16-291f67206fe0','960c7ac1-5bd9-5313-004f-58f0f2052cf9','e4e2c72f-0aaa-8b5f-3393-ea26f9036a16','7b20e462-2f4d-6b5b-0e4c-349ebf81c08b','4a748da2-4f0f-6276-3cd7-d0afdf7e0109','f5fa3d0b-924a-b181-3b44-b381f894d8e4','5f056b9a-8e29-b6ad-fc66-b65eae8d0c15','961ae195-ab23-4364-46c2-79f16f2b2542','0cc07f3f-63d8-8718-879e-2e12553fec41','6eff60db-7d0b-5757-ea47-7915cd5f41dc','6a261e1c-070b-4da1-c5c6-c7d62afd9dc8','02c65f73-4897-5e28-c209-e39bd1493328','ddede67f-c04c-794c-318d-148875561217','0e44426d-ddb9-33a2-0358-448dc2894318','68956060-54d8-5a50-7ecc-216feef09251','dc5e2389-f49b-cfff-b56e-99f9ac8905e0','eb5643b2-7bfd-e424-1cec-4e202fc1369d','17b2dc3c-c024-7a9e-42f1-e2f75b4168cf','9f3d6e20-6421-b98f-b10d-9fc71b2643d1','0a1595d1-100a-06d8-6465-ceff23d63691','89b465e8-ceb7-6f22-708e-882c831ced32','b6efef4c-4bc8-7bd8-9015-b8e12fe15225','e57e28b1-3f59-2a45-7fc2-8ded34506d55','3c8be8e9-783c-c81e-29af-b28ae46aa2ad','de575ec5-e0d4-7856-932f-b65c2ab34934','3da3db08-c1ff-26c2-77c9-ccb00a579e56','f028ba3d-d053-1341-133b-b12a6d9678a6','9cab3c27-2706-5933-3bb8-6727850ae476','74d0eef1-3baa-1c65-c9ed-fc9c70a42aea','d863a1db-71a8-4f49-7619-96ec6f4d68e4','c91ad252-b5f0-5e24-0202-d206365dfa7a','28f33d0e-6736-fbb0-fe02-df0f342b6593','58c934fb-1248-5ec0-3861-5b9f5d61cd9e','005ab68f-cb65-15f9-bb06-48afb1fe91d5','9c43769a-03dd-abed-822c-5ca8e1ea1c13','4c55a3b9-027f-c695-e891-8e9ff9d23c9c','7c3a00c8-8006-9393-94de-a4e97d72e3b6','a9744bcb-a75c-ac74-ea6f-fba2e3a367f7','7f6c85e5-dea9-c157-3186-992dd643be75','d6af7675-74e8-a687-fa77-fdc6e2cd56ef','4286a907-35f7-a053-c96d-49b84eb32e62','cee45894-b18b-f3e7-bc36-dd3f851722b5','8b74cd3d-b032-5053-7a46-2601833123d5','c6b85668-9582-12ec-2078-cf9a5371da63','420c5c16-1d96-d011-ea77-8e283952fd13','532fa03b-dae4-b721-9654-c58f1efe5fb8','81d0e013-4597-78e5-1dab-8a15b1ff6b58','b51fa33a-7c4a-0087-8952-98ea11812977','8dae9032-600b-f6bf-a3d4-2144ebd73edd','663e41a4-f87e-243a-f576-12d51ba11c30','ae722795-3bed-40da-bfcb-6eb60ac90912');
insert into public.oral_question_options (id, question_id, position, text, is_correct) values
('2bb1d797-7e47-d781-4a94-3d0415e8a935', 'b3c35a05-f072-cc09-4bb2-d122108d38f5', 1, 'A kísérlet ismétléseinek számát', false),
('a00d7fec-c805-f398-fcea-7ba02bcf1fa3', 'b3c35a05-f072-cc09-4bb2-d122108d38f5', 2, 'Egy kísérlet összes lehetséges kimenetelének halmazát', true),
('ee9344e2-67f9-2ca7-58d4-6fc6286072ae', 'b3c35a05-f072-cc09-4bb2-d122108d38f5', 3, 'Egy esemény bekövetkezésének valószínűségét', false),
('46a6a939-9b1b-03fa-dd8a-82a919d27ed9', 'b3c35a05-f072-cc09-4bb2-d122108d38f5', 4, 'A kedvező kimenetelek számát', false),
('3062e2db-eb78-5281-3628-ac5587c1731f', '7e65b56c-8790-2322-cf31-4a198270cd94', 1, 'Véges sok, egyformán valószínű kimenetel; P(A) = kedvező esetek száma / összes eset száma', true),
('74460818-b74c-73f1-9418-08ad430fb8d9', '7e65b56c-8790-2322-cf31-4a198270cd94', 2, 'Bármely esemény valószínűsége 1/2', false),
('97c8e186-25c0-48c4-c3ee-e13204e7f3d6', '7e65b56c-8790-2322-cf31-4a198270cd94', 3, 'Az események valószínűsége a kedvező esetek száma', false),
('9e1b25f2-9184-5855-bee4-d1b65aa877e4', '7e65b56c-8790-2322-cf31-4a198270cd94', 4, 'A valószínűség a kimenetelek összes száma', false),
('47e00280-6787-c576-d4ff-3ab02aa5f945', '93251cf7-d718-a1d8-047a-03ced052b342', 1, 'Mindig együtt következnek be', false),
('1cb227fb-e1d7-18cd-2a7f-2df75ae9b90f', '93251cf7-d718-a1d8-047a-03ced052b342', 2, 'Valószínűségük egyenlő', false),
('4943f6f7-859c-2776-e0f3-757fa2eff2ca', '93251cf7-d718-a1d8-047a-03ced052b342', 3, 'Mindkettő biztos esemény', false),
('0741fd5e-db82-aa98-017a-3baa7d1fd12f', '93251cf7-d718-a1d8-047a-03ced052b342', 4, 'Nem következhetnek be egyszerre, azaz A ∩ B = ∅', true),
('544d6630-9e41-54e9-cd7b-7773739c5cb1', 'dc808d04-e9cc-3eb9-1a7b-9986d7584cfc', 1, 'P(A̅) = −P(A)', false),
('deb94477-f303-2ff4-352d-bbacd2f1f69b', 'dc808d04-e9cc-3eb9-1a7b-9986d7584cfc', 2, 'P(A̅) = 1 − P(A)', true),
('8c147647-4b01-d9bc-2558-11f841a0ab97', 'dc808d04-e9cc-3eb9-1a7b-9986d7584cfc', 3, 'P(A̅) = P(A)', false),
('a2364abf-4a36-c3f2-3929-24ebd732319a', 'dc808d04-e9cc-3eb9-1a7b-9986d7584cfc', 4, 'P(A̅) = 1 / P(A)', false),
('8e06069b-3894-1f1a-b026-c8d31229549c', '441d1885-f15e-5265-6980-9e14dbd28527', 1, 'P(A ∪ B) = P(A) · P(B)', false),
('ef9c94db-97bf-68bb-9d3d-70c07ea572a8', '441d1885-f15e-5265-6980-9e14dbd28527', 2, 'P(A ∪ B) = P(A) + P(B)', false),
('fb1fb225-2f0c-3a53-b5dd-a4212575f9e6', '441d1885-f15e-5265-6980-9e14dbd28527', 3, 'P(A ∪ B) = P(A) + P(B) − P(A ∩ B)', true),
('211b9681-c406-e965-d24c-dbeb0ba54f2a', '441d1885-f15e-5265-6980-9e14dbd28527', 4, 'P(A ∪ B) = P(A) + P(B) + P(A ∩ B)', false),
('95f3ca33-73b0-3a08-55a0-90f2bc20ad8a', '3e657b47-eca1-ecdd-8d2e-2c370514268c', 1, 'Ha P(A) = P(B)', false),
('3a5f33e4-9f14-450e-0a51-5e4c6651a0c3', '3e657b47-eca1-ecdd-8d2e-2c370514268c', 2, 'Ha P(A ∩ B) = P(A) · P(B)', true),
('a9564aa8-f110-86d8-aad4-eaa89d9ae079', '3e657b47-eca1-ecdd-8d2e-2c370514268c', 3, 'Ha P(A ∩ B) = P(A) + P(B)', false),
('a1718db1-3055-82cf-9877-3d935e012509', '3e657b47-eca1-ecdd-8d2e-2c370514268c', 4, 'Ha P(A ∩ B) = 0', false),
('9c40fadc-fce2-c44a-e767-08fb18144e6b', '84251f46-f027-307f-a1f5-1c6cd61762db', 1, 'P(A | B) = P(A ∩ B) / P(A)', false),
('dd2cc163-3ea1-5702-020a-802d7ecb4932', '84251f46-f027-307f-a1f5-1c6cd61762db', 2, 'P(A | B) = P(A) · P(B)', false),
('01c773fa-04ac-22ac-854e-ab97e5490dac', '84251f46-f027-307f-a1f5-1c6cd61762db', 3, 'P(A | B) = P(A) / P(B)', false),
('eaf6b050-dd66-9dff-bfaa-65d488da1f15', '84251f46-f027-307f-a1f5-1c6cd61762db', 4, 'P(A | B) = P(A ∩ B) / P(B)', true),
('bf7cd6bc-66fd-6d4f-f420-925b34ace13e', 'c9b61804-1ebc-4173-c74a-c0540ea86389', 1, 'P(A ∩ B) = P(A | B) / P(B)', false),
('62c9861d-8b2c-e31b-74c1-ba106b9f9745', 'c9b61804-1ebc-4173-c74a-c0540ea86389', 2, 'P(A ∩ B) = P(A) − P(B)', false),
('6770d693-ed22-2e61-d49f-9daf40e838c0', 'c9b61804-1ebc-4173-c74a-c0540ea86389', 3, 'P(A ∩ B) = P(B) · P(A | B)', true),
('688bc2c2-b2f0-d515-eb5b-d293ebe8f41c', 'c9b61804-1ebc-4173-c74a-c0540ea86389', 4, 'P(A ∩ B) = P(A) + P(B | A)', false),
('de49dd86-a2a9-033e-00e8-cf7f0ffafbf7', '0e1839a8-f36b-1ccb-47c5-7b14bcf76c53', 1, 'P(A) = Σ P(Bᵢ) · P(A | Bᵢ)', true),
('bfcb4548-d881-c9ef-fe49-74906479e9fc', '0e1839a8-f36b-1ccb-47c5-7b14bcf76c53', 2, 'P(A) = Σ P(Bᵢ | A)', false),
('000ac57d-87d2-0e75-7847-045c366be36b', '0e1839a8-f36b-1ccb-47c5-7b14bcf76c53', 3, 'P(A) = Π P(Bᵢ) · P(A | Bᵢ)', false),
('6c37d268-115f-f71b-09de-1331f7d586b8', '0e1839a8-f36b-1ccb-47c5-7b14bcf76c53', 4, 'P(A) = Σ P(A | Bᵢ) / P(Bᵢ)', false),
('cd85a1d0-3b55-178a-851f-a1c22734b3d2', 'f28a4cf8-d7de-edfd-4b16-291f67206fe0', 1, 'P(Bᵢ | A) = P(A | Bᵢ) / P(Bᵢ)', false),
('dca8e731-f6d0-4f46-0bf8-de828c0003a1', 'f28a4cf8-d7de-edfd-4b16-291f67206fe0', 2, 'P(Bᵢ | A) = P(Bᵢ) + P(A | Bᵢ)', false),
('78d38da8-8d69-d07a-78bc-16156990818c', 'f28a4cf8-d7de-edfd-4b16-291f67206fe0', 3, 'P(Bᵢ | A) = P(Bᵢ) · P(A | Bᵢ) / P(A)', true),
('74ee3c42-54f0-e1a0-fc1b-bf2931beb945', 'f28a4cf8-d7de-edfd-4b16-291f67206fe0', 4, 'P(Bᵢ | A) = P(Bᵢ) · P(A) / P(A | Bᵢ)', false),
('f7a8c697-0b32-83c4-912c-4c3c83d0e2b9', '960c7ac1-5bd9-5313-004f-58f0f2052cf9', 1, '0,9', false),
('ab3f08fd-fa42-8bc2-4d20-b8041bad6f19', '960c7ac1-5bd9-5313-004f-58f0f2052cf9', 2, '≈ 0,05', false),
('5f2dbf0b-aa98-4e8c-de90-b375d1316182', '960c7ac1-5bd9-5313-004f-58f0f2052cf9', 3, '≈ 0,5', false),
('d832a15e-dee7-8db3-5761-f291a7b6bb4e', '960c7ac1-5bd9-5313-004f-58f0f2052cf9', 4, '≈ 0,154', true),
('1a7c5d57-69b9-d7b8-7b73-af29cab00746', 'e4e2c72f-0aaa-8b5f-3393-ea26f9036a16', 1, 'Olyan függvény, amely a kísérlet minden kimeneteléhez egy valós számot rendel', true),
('3ba098dd-eac0-d81b-a794-792ba44183ea', 'e4e2c72f-0aaa-8b5f-3393-ea26f9036a16', 2, 'Egy esemény valószínűsége', false),
('384b950d-07ca-5800-ec18-bf76042585c6', 'e4e2c72f-0aaa-8b5f-3393-ea26f9036a16', 3, 'A kísérlet ismétlésszáma', false),
('3140d38b-a387-4bc4-07e1-1e0e2fb4da5f', 'e4e2c72f-0aaa-8b5f-3393-ea26f9036a16', 4, 'Az eseménytér egy eleme', false),
('906eb483-ead7-c94d-15c9-73a9299249fb', '7b20e462-2f4d-6b5b-0e4c-349ebf81c08b', 1, 'E(X) = Σ xᵢ / n', false),
('f1af18f1-368b-c401-29eb-a7726b908a62', '7b20e462-2f4d-6b5b-0e4c-349ebf81c08b', 2, 'E(X) = Σ xᵢ² · pᵢ', false),
('0aec8d0f-5e59-b87d-b19f-6f94fbf9286b', '7b20e462-2f4d-6b5b-0e4c-349ebf81c08b', 3, 'E(X) = Σ xᵢ · pᵢ', true),
('13923ad2-561b-7a0c-f43b-b2a75babb55a', '7b20e462-2f4d-6b5b-0e4c-349ebf81c08b', 4, 'E(X) = Σ pᵢ', false),
('a8746164-ebdb-0db0-f3a2-78698109abd5', '4a748da2-4f0f-6276-3cd7-d0afdf7e0109', 1, '21', false),
('929c1f96-641b-8bcb-76fe-a12e67585d6d', '4a748da2-4f0f-6276-3cd7-d0afdf7e0109', 2, '3,5', true),
('39794049-7cab-cc09-7469-6cf97fb6c7c0', '4a748da2-4f0f-6276-3cd7-d0afdf7e0109', 3, '3', false),
('3e0241d7-b55f-af04-1ee1-b353ee891b90', '4a748da2-4f0f-6276-3cd7-d0afdf7e0109', 4, '6', false),
('f8f7b946-2f5c-1f48-81b6-fb76716a9a09', 'f5fa3d0b-924a-b181-3b44-b381f894d8e4', 1, 'D²(X) = (E(X))² − E(X²)', false),
('4dcb0124-74e4-c01b-0c65-9976abe283ab', 'f5fa3d0b-924a-b181-3b44-b381f894d8e4', 2, 'D²(X) = E(X)²', false),
('af9bd64c-a778-e947-d046-4565a8021d1f', 'f5fa3d0b-924a-b181-3b44-b381f894d8e4', 3, 'D²(X) = E(X²) − (E(X))²', true),
('34208f0c-9974-f32d-10f9-f21c615d467e', 'f5fa3d0b-924a-b181-3b44-b381f894d8e4', 4, 'D²(X) = E(X) − (E(X))²', false),
('9024ced2-2dd1-842f-5697-ff416121aaed', '5f056b9a-8e29-b6ad-fc66-b65eae8d0c15', 1, '3,5', false),
('1576d5ff-3387-a443-fabe-baa349d6c5f9', '5f056b9a-8e29-b6ad-fc66-b65eae8d0c15', 2, '7/2', false),
('5a0ed7e3-be4e-06b7-04ca-8b6868899b49', '5f056b9a-8e29-b6ad-fc66-b65eae8d0c15', 3, '91/6', false),
('055bf4fc-0f1a-c154-2a09-7e9eece8cc9a', '5f056b9a-8e29-b6ad-fc66-b65eae8d0c15', 4, '35/12', true),
('88a6eb9c-c68d-4222-2c58-ce26432514cf', '961ae195-ab23-4364-46c2-79f16f2b2542', 1, 'Ha X értékei 0 és 1', false),
('28a86380-df7b-cd67-c96f-0f666dd169da', '961ae195-ab23-4364-46c2-79f16f2b2542', 2, 'Ha X értéke csak egyetlen kísérlettől függ', false),
('52f993cf-54f7-698d-7374-678e13b2def5', '961ae195-ab23-4364-46c2-79f16f2b2542', 3, 'Ha n független kísérletből a sikerek számát adja, minden kísérletben p a siker valószínűsége', true),
('84f44b0f-1844-d379-8ecc-3c562f9a59c2', '961ae195-ab23-4364-46c2-79f16f2b2542', 4, 'Ha minden érték valószínűsége egyenlő', false),
('9af6c337-0b43-c53c-fb17-d9d2ce2329ac', '0cc07f3f-63d8-8718-879e-2e12553fec41', 1, 'P(X = k) = C(n, k) · pᵏ · (1 − p)ⁿ⁻ᵏ', true),
('0991c395-19fe-db83-9d57-6717c783ac37', '0cc07f3f-63d8-8718-879e-2e12553fec41', 2, 'P(X = k) = C(n, k) · pⁿ · (1 − p)ᵏ', false),
('e8b5e1fe-cf7c-d1e1-695b-3dd380e507f3', '0cc07f3f-63d8-8718-879e-2e12553fec41', 3, 'P(X = k) = pᵏ · (1 − p)ⁿ⁻ᵏ', false),
('692478a6-8046-ddae-5993-fc9f1ee4390c', '0cc07f3f-63d8-8718-879e-2e12553fec41', 4, 'P(X = k) = C(n, k) · pᵏ', false),
('7ec7ddaa-632c-ffe4-ba6f-f65a109a9e44', '6eff60db-7d0b-5757-ea47-7915cd5f41dc', 1, 'E(X) = np(1 − p) és D²(X) = np', false),
('8e5c1d93-818f-1435-e18e-f5904aba8605', '6eff60db-7d0b-5757-ea47-7915cd5f41dc', 2, 'E(X) = np és D²(X) = np(1 − p)', true),
('d2e195a2-b477-70c4-753d-30c939e7c0c9', '6eff60db-7d0b-5757-ea47-7915cd5f41dc', 3, 'E(X) = np és D²(X) = np', false),
('31c4dfee-55be-df82-6b14-78cd3efcfa66', '6eff60db-7d0b-5757-ea47-7915cd5f41dc', 4, 'E(X) = p és D²(X) = p(1 − p)', false),
('6153f067-8208-73f5-3c88-87ed736b783d', '6a261e1c-070b-4da1-c5c6-c7d62afd9dc8', 1, '1/16', false),
('7c080f97-621a-4aac-bb49-d5d7a1e10c14', '6a261e1c-070b-4da1-c5c6-c7d62afd9dc8', 2, '3/8', true),
('f789299d-dac5-3318-7458-93cedac9773f', '6a261e1c-070b-4da1-c5c6-c7d62afd9dc8', 3, '1/4', false),
('a038357e-2f94-0c9d-c7d9-2d7303d618b0', '6a261e1c-070b-4da1-c5c6-c7d62afd9dc8', 4, '1/2', false),
('059132e6-3690-de0b-b582-d9ecfd73b63b', '02c65f73-4897-5e28-c209-e39bd1493328', 1, '1/6', false),
('a6f07b3e-c5c0-fb2f-33c7-a0239a29069b', '02c65f73-4897-5e28-c209-e39bd1493328', 2, '125/216', false),
('309ea6cf-6dff-7385-64e7-f5b4ddafde04', '02c65f73-4897-5e28-c209-e39bd1493328', 3, '91/216', true),
('b09d80b6-a035-0436-7dca-c1be59dc89ea', '02c65f73-4897-5e28-c209-e39bd1493328', 4, '1/2', false),
('82a8e05e-3411-3287-3878-ad062deefa98', 'ddede67f-c04c-794c-318d-148875561217', 1, '1/36', false),
('9fb3179d-5d8b-b79b-bea4-8de9d74e0f9a', 'ddede67f-c04c-794c-318d-148875561217', 2, '1/6', true),
('12ccd3ba-a54a-0ae1-6bfe-5006d43ee9ee', 'ddede67f-c04c-794c-318d-148875561217', 3, '1/12', false),
('1e6d7323-1abb-411c-67a7-28e4dd2a0bbb', 'ddede67f-c04c-794c-318d-148875561217', 4, '7/36', false),
('f4b0ad83-4731-b8b5-8031-4162c6838a0c', '0e44426d-ddb9-33a2-0358-448dc2894318', 1, '1/26', false),
('d8752b89-cbc8-13ad-de10-64ae2789edd7', '0e44426d-ddb9-33a2-0358-448dc2894318', 2, '1/13', false),
('3114ed07-d944-917b-fbb4-e5332451cc20', '0e44426d-ddb9-33a2-0358-448dc2894318', 3, '1/221', true),
('a9f06c00-a06e-fd92-07ed-9f89ff4e1e70', '0e44426d-ddb9-33a2-0358-448dc2894318', 4, '1/169', false),
('31ae68fe-71db-a700-acc7-05b187b35e0a', '68956060-54d8-5a50-7ecc-216feef09251', 1, '1/2', false),
('2d78f256-75b8-313f-457a-855fcd687623', '68956060-54d8-5a50-7ecc-216feef09251', 2, '7/15', true),
('5cbd44b4-63d7-bfd6-2ed3-1fc41f040039', '68956060-54d8-5a50-7ecc-216feef09251', 3, '21/100', false),
('15d4d52e-a889-3eab-c0bc-279559345220', '68956060-54d8-5a50-7ecc-216feef09251', 4, '3/10', false),
('85b50f1d-ddc8-fa08-a1c3-7a526c33ed6d', 'dc5e2389-f49b-cfff-b56e-99f9ac8905e0', 1, 'Az események feltételes valószínűsége', false),
('c607ea4b-b8b3-1538-b04f-60a75f946398', 'dc5e2389-f49b-cfff-b56e-99f9ac8905e0', 2, 'Az eseményhez tartozó rész mértékének (hossz, terület, térfogat) és az egész mértékének hányadosa', true),
('9cd9b0ee-a837-ce63-c6ea-c3d223782713', 'dc5e2389-f49b-cfff-b56e-99f9ac8905e0', 3, 'A kedvező esetek számának és az összes eset számának hányadosa', false),
('c16c7013-a7eb-de25-aa33-bb76840e88e7', 'dc5e2389-f49b-cfff-b56e-99f9ac8905e0', 4, 'Egy szakasz két pontjának távolsága', false),
('98749075-4dba-e9d7-1406-515b9bcd34e9', 'eb5643b2-7bfd-e424-1cec-4e202fc1369d', 1, '1/4', false),
('3ee2211d-26ea-edf5-170b-f66a2f64bfd3', 'eb5643b2-7bfd-e424-1cec-4e202fc1369d', 2, '1/π', false),
('1df1b020-eb6a-6690-7269-ee8e16dcb1e3', 'eb5643b2-7bfd-e424-1cec-4e202fc1369d', 3, 'π/4', true),
('c5a0ba55-6b12-7507-a726-5acb5faa38bf', 'eb5643b2-7bfd-e424-1cec-4e202fc1369d', 4, 'π/2', false),
('2a3bd032-2bfc-8015-0b3b-905abc4af4e8', '17b2dc3c-c024-7a9e-42f1-e2f75b4168cf', 1, '1/6', false),
('c2c78780-1762-4135-4073-c565e4d5c6aa', '17b2dc3c-c024-7a9e-42f1-e2f75b4168cf', 2, '1/4', true),
('b41e6940-8b18-b9ea-d1df-ad796469469d', '17b2dc3c-c024-7a9e-42f1-e2f75b4168cf', 3, '1/2', false),
('82bc0d46-e5e0-aac1-40c5-f20e4dd1453f', '17b2dc3c-c024-7a9e-42f1-e2f75b4168cf', 4, '1/3', false),
('583f36a7-941a-82f5-7852-468162872c66', '9f3d6e20-6421-b98f-b10d-9fc71b2643d1', 1, 'Sok ismétlés esetén az esemény relatív gyakorisága a valószínűséghez közelít', true),
('37018e7e-c69e-a7dc-cfca-316cf2e7e7bd', '9f3d6e20-6421-b98f-b10d-9fc71b2643d1', 2, 'Az események valószínűsége összeadódik', false),
('7d993c07-cb33-3bde-8861-fd5069d437a6', '9f3d6e20-6421-b98f-b10d-9fc71b2643d1', 3, 'Az események mindig egyenlő gyakorisággal következnek be', false),
('8b044924-014a-9af2-1391-bcb1f29a119b', '9f3d6e20-6421-b98f-b10d-9fc71b2643d1', 4, 'Az eloszlás mindig normális', false),
('56553885-1d57-70d9-ca01-bf3b598cbfd5', '0a1595d1-100a-06d8-6465-ceff23d63691', 1, 'Az események összes részhalmaza', false),
('985c5773-faec-4fe0-4378-96fff03c6df7', '0a1595d1-100a-06d8-6465-ceff23d63691', 2, 'Egy esemény és komplementere nélküli rendszer', false),
('98c67fca-5d98-49be-de1b-9c3eb2757742', '0a1595d1-100a-06d8-6465-ceff23d63691', 3, 'Páronként kizáró események, amelyek uniója a biztos esemény', true),
('4c0b914e-47e3-e1be-3264-559b176911fd', '0a1595d1-100a-06d8-6465-ceff23d63691', 4, 'Független események összessége', false),
('a5bc3e16-11e0-06be-7b02-f9ca3ec424cc', '89b465e8-ceb7-6f22-708e-882c831ced32', 1, '1 és −1', false),
('d84b17fc-b026-f245-416e-4e6078665d5c', '89b465e8-ceb7-6f22-708e-882c831ced32', 2, '1/2 és 0', false),
('9b8d6ad1-bdf2-afe8-d16e-bece06628a73', '89b465e8-ceb7-6f22-708e-882c831ced32', 3, '1 és 0', true),
('9937b30c-e28d-ce40-b6ec-42f2c0ccb0e6', '89b465e8-ceb7-6f22-708e-882c831ced32', 4, '0 és 1', false),
('a1935c1e-c43f-2785-f38b-ae74466c08b2', 'b6efef4c-4bc8-7bd8-9015-b8e12fe15225', 1, '0,7', true),
('18ba58c5-513e-655a-5bc7-736147e932b7', 'b6efef4c-4bc8-7bd8-9015-b8e12fe15225', 2, '0,9', false),
('a7c1b753-f489-202b-03d9-1afeeccb3b10', 'b6efef4c-4bc8-7bd8-9015-b8e12fe15225', 3, '0,1', false),
('2f1f674f-8a5b-7dcc-342c-36df87303a26', 'b6efef4c-4bc8-7bd8-9015-b8e12fe15225', 4, '0,6', false),
('8e7ea903-a7c0-34fd-2aa8-e56371c9be44', 'e57e28b1-3f59-2a45-7fc2-8ded34506d55', 1, '0,45', false),
('447e408c-69d9-fc09-62de-84602228a845', 'e57e28b1-3f59-2a45-7fc2-8ded34506d55', 2, '0,2', true),
('f8504e6e-676e-4150-bac0-9d7fedbe284e', 'e57e28b1-3f59-2a45-7fc2-8ded34506d55', 3, '0,9', false),
('9e998e75-a55b-6c29-7211-8fb694b334de', 'e57e28b1-3f59-2a45-7fc2-8ded34506d55', 4, '0,1', false),
('010c0a87-afc5-c0c1-be24-4deed6099f6c', '3c8be8e9-783c-c81e-29af-b28ae46aa2ad', 1, '0,4', true),
('22e75ed2-cbe5-3cba-8674-140e6489a8fc', '3c8be8e9-783c-c81e-29af-b28ae46aa2ad', 2, '0,1', false),
('b5dfcf6e-6c4e-afa4-93a8-3bd732489ba0', '3c8be8e9-783c-c81e-29af-b28ae46aa2ad', 3, '0,7', false),
('279823d5-2c41-ce03-7746-d189bfaa9042', '3c8be8e9-783c-c81e-29af-b28ae46aa2ad', 4, '2,5', false),
('0916e7cd-00b4-6de5-56e5-1d980482ec45', 'de575ec5-e0d4-7856-932f-b65c2ab34934', 1, 'Az A és A̅ függetlenek, így P(A) · P(A̅) = 1', false),
('99e47133-e503-064a-7e3b-ea481e90243f', 'de575ec5-e0d4-7856-932f-b65c2ab34934', 2, 'Az A és A̅ egyenlő valószínűségűek, ezért mindkettő 1/2', false),
('ee83b7cd-c639-32c5-50d3-6d708defa7f2', 'de575ec5-e0d4-7856-932f-b65c2ab34934', 3, 'A klasszikus modell szerint a kedvező esetek száma n − 1', false),
('1fc44b0c-8fae-0990-8d08-34a99faa71e4', 'de575ec5-e0d4-7856-932f-b65c2ab34934', 4, 'Az A és A̅ kizárók, és unió-juk a biztos esemény, így P(A) + P(A̅) = 1', true),
('518b2147-8000-e2ca-cf10-77ad0f53b4f7', '3da3db08-c1ff-26c2-77c9-ccb00a579e56', 1, 'Az A ∪ B valószínűségét a feltételes valószínűségből osztással kapjuk', false),
('5e435381-514d-bc0b-4517-69b70765d26b', '3da3db08-c1ff-26c2-77c9-ccb00a579e56', 2, 'Az A ∪ B három kizáró részre bontható: A \ B, A ∩ B, B \ A; ezek valószínűségét összeadva és átrendezve kapjuk', true),
('db70200e-2889-301d-3a7b-b7c7516b69eb', '3da3db08-c1ff-26c2-77c9-ccb00a579e56', 3, 'Az A ∪ B két kizáró részre bontható: A és B; ezek valószínűségét összeadva kapjuk', false),
('4d3d76b4-3f50-c7cc-0e78-d8b96602e425', '3da3db08-c1ff-26c2-77c9-ccb00a579e56', 4, 'Az A ∪ B valószínűségét a klasszikus modellből szorzással kapjuk', false),
('31e4965f-9a7a-f0bb-6867-92e9b4d7c886', 'f028ba3d-d053-1341-133b-b12a6d9678a6', 1, '6', false),
('e7f77c06-e883-9568-3623-37a95e903994', 'f028ba3d-d053-1341-133b-b12a6d9678a6', 2, '100', true),
('2d2c022a-a332-b7ae-d3d4-469037e5e641', 'f028ba3d-d053-1341-133b-b12a6d9678a6', 3, '60', false),
('18cefc76-eeda-3ec3-3cf4-36a224d7fad6', 'f028ba3d-d053-1341-133b-b12a6d9678a6', 4, '600', false),
('b0427ac5-fb56-d812-5ea5-d10f27b2eac6', '9cab3c27-2706-5933-3bb8-6727850ae476', 1, '0,3', false),
('cd5fa766-d1ab-8c01-85d7-91d72fe46058', '9cab3c27-2706-5933-3bb8-6727850ae476', 2, '10', false),
('76c688e3-5f19-4171-a8db-7a03718b66e8', '9cab3c27-2706-5933-3bb8-6727850ae476', 3, '3', true),
('99e29747-32f1-980d-449b-82608c66077e', '9cab3c27-2706-5933-3bb8-6727850ae476', 4, '7', false),
('e4c36e66-30fc-7246-e879-b961c07d4157', '74d0eef1-3baa-1c65-c9ed-fc9c70a42aea', 1, 'F(x) = P(X > x)', false),
('41cb3ad4-815d-2ccd-fc39-19a841004efd', '74d0eef1-3baa-1c65-c9ed-fc9c70a42aea', 2, 'F(x) = 1 − P(X = x)', false),
('a871df20-7766-aa23-5b71-a98f584c08cf', '74d0eef1-3baa-1c65-c9ed-fc9c70a42aea', 3, 'F(x) = P(X < x), vagyis X x-nél kisebb értékének valószínűsége', true),
('a4f85031-8eeb-4c79-f4d9-16aa10156b9e', '74d0eef1-3baa-1c65-c9ed-fc9c70a42aea', 4, 'F(x) = P(X = x)', false),
('e4ab9f49-9694-0bd3-6457-1680c18ba5b8', 'd863a1db-71a8-4f49-7619-96ec6f4d68e4', 1, 'Csak két érték lehetséges', false),
('34c00d9f-eac3-14de-1301-261ac0a8cfae', 'd863a1db-71a8-4f49-7619-96ec6f4d68e4', 2, 'Haranggörbe szerű sűrűségfüggvény, szimmetrikus a várható értékre', true),
('886267dc-b868-4453-af9e-592f6290bc61', 'd863a1db-71a8-4f49-7619-96ec6f4d68e4', 3, 'Minden érték egyformán valószínű', false),
('f2c0f4f5-52de-9b13-93a7-1fca4b447618', 'd863a1db-71a8-4f49-7619-96ec6f4d68e4', 4, 'Az értékek csak nemnegatívak', false),
('3ef8773d-f96f-b434-9a76-2215e447b0a8', 'c91ad252-b5f0-5e24-0202-d206365dfa7a', 1, '≈ 68%', true),
('07f2ff0c-5019-2cde-18bf-7c971b3349db', 'c91ad252-b5f0-5e24-0202-d206365dfa7a', 2, '≈ 50%', false),
('88b693d6-fddb-a5e1-c0cb-74e0546bd44e', 'c91ad252-b5f0-5e24-0202-d206365dfa7a', 3, '≈ 95%', false),
('66145ea1-e15e-bedc-fdf9-fc45b18f22bf', 'c91ad252-b5f0-5e24-0202-d206365dfa7a', 4, '≈ 99,7%', false),
('703cb34b-b5ef-f8f7-ed4a-e280bbdc44a2', '28f33d0e-6736-fbb0-fe02-df0f342b6593', 1, 'Független, azonos feltételű kísérletek sorozata, amelyekben csak két kimenetel (siker, kudarc) van, a siker valószínűsége állandó', true),
('16d14705-e87b-7884-2442-6349868ce80b', '28f33d0e-6736-fbb0-fe02-df0f342b6593', 2, 'Kísérletek sorozata, ahol a siker valószínűsége minden lépésben változik', false),
('3483bec4-dad8-ecd1-2eab-dcb00d9762eb', '28f33d0e-6736-fbb0-fe02-df0f342b6593', 3, 'Olyan kísérletsorozat, amelyben a kimenetelek száma végtelen', false),
('210aea6e-5402-40dd-28de-ca60c70e8fe3', '28f33d0e-6736-fbb0-fe02-df0f342b6593', 4, 'Olyan kísérletsorozat, ahol az események kizárják egymást', false),
('eaac9c97-923f-0d39-67dc-88a973eeefec', '58c934fb-1248-5ec0-3861-5b9f5d61cd9e', 1, 'A kihúzott elemet nem tesszük vissza', false),
('0db14c07-2bc3-82ad-134a-b92ca6b43d62', '58c934fb-1248-5ec0-3861-5b9f5d61cd9e', 2, 'A mintát sorba rendezzük', false),
('d59fb3b5-dded-5718-51c9-8009d629180f', '58c934fb-1248-5ec0-3861-5b9f5d61cd9e', 3, 'Egyszerre több elemet húzunk ki, és mindet megtartjuk', false),
('64eaa85c-12b8-ec33-b83b-4b1404801d04', '58c934fb-1248-5ec0-3861-5b9f5d61cd9e', 4, 'Minden húzás után a kihúzott elemet visszatesszük, így a húzások függetlenek', true),
('0a8ef2ea-c8b9-c720-5a50-acacdf2ada2f', '005ab68f-cb65-15f9-bb06-48afb1fe91d5', 1, 'A kihúzott elemet nem tesszük vissza, így a húzások nem függetlenek', true),
('548e91ed-5702-b7a9-e22c-1c22f30e88ba', '005ab68f-cb65-15f9-bb06-48afb1fe91d5', 2, 'Minden húzás után visszatesszük az elemet', false),
('0514664b-14ff-bf5b-d576-134be72ddfec', '005ab68f-cb65-15f9-bb06-48afb1fe91d5', 3, 'Csak egy elemet húzunk', false),
('d6e29d93-d385-06ae-6d20-04f978895937', '005ab68f-cb65-15f9-bb06-48afb1fe91d5', 4, 'Az elemeket véletlenszerűen megszámozzuk', false),
('8c305471-67f1-83fe-f55e-7445ae74ce66', '9c43769a-03dd-abed-822c-5ca8e1ea1c13', 1, '27/125', false),
('3efda278-109a-51cc-8f4d-a9df91188683', '9c43769a-03dd-abed-822c-5ca8e1ea1c13', 2, '1/3', false),
('6c95423f-d7bb-5ae4-1912-d5f86cf6b9c5', '9c43769a-03dd-abed-822c-5ca8e1ea1c13', 3, '1/6', true),
('4b846cc3-3532-7bd8-44b7-244b3d8801d9', '9c43769a-03dd-abed-822c-5ca8e1ea1c13', 4, '1/4', false),
('44270e45-0ab6-53bc-ca2c-49a26e9aac37', '4c55a3b9-027f-c695-e891-8e9ff9d23c9c', 1, '3/16', false),
('36376c24-5625-7039-f294-d168395505d2', '4c55a3b9-027f-c695-e891-8e9ff9d23c9c', 2, '1/2', false),
('18d14986-9b4c-fb61-479c-399de1b5f894', '4c55a3b9-027f-c695-e891-8e9ff9d23c9c', 3, '3/5', false),
('4b2be78d-6553-7d56-f101-ec0fb045e188', '4c55a3b9-027f-c695-e891-8e9ff9d23c9c', 4, '5/16', true),
('44eb9d21-bfaa-a4bc-979e-b9ae7db72b7b', '7c3a00c8-8006-9393-94de-a4e97d72e3b6', 1, '1/6', true),
('61f7d5b7-d04f-43a6-79fa-d1bd8a1ac45f', '7c3a00c8-8006-9393-94de-a4e97d72e3b6', 2, '1/12', false),
('209f8d58-5903-f73f-6772-6753ea589c12', '7c3a00c8-8006-9393-94de-a4e97d72e3b6', 3, '5/36', false),
('7edd462b-6e1b-ec95-108d-9744b9980052', '7c3a00c8-8006-9393-94de-a4e97d72e3b6', 4, '1/4', false),
('8038c187-6c9c-ccf9-e3f6-60f84f0ff95c', 'a9744bcb-a75c-ac74-ea6f-fba2e3a367f7', 1, '5 / 90', false),
('1f7a806b-d9f3-84cc-9aaf-d491d54d75be', 'a9744bcb-a75c-ac74-ea6f-fba2e3a367f7', 2, '1 / 5!', false),
('f630b7dd-4836-9066-743f-923d941d052b', 'a9744bcb-a75c-ac74-ea6f-fba2e3a367f7', 3, '1 / 43 949 268', true),
('f1c78cf3-dee5-5c79-2737-8fec7a526a8e', 'a9744bcb-a75c-ac74-ea6f-fba2e3a367f7', 4, '1 / 90⁵', false),
('d4035781-6409-7e85-a436-fc22fc10a165', '7f6c85e5-dea9-c157-3186-992dd643be75', 1, '1/18', false),
('b004abe5-db26-2ef4-9ef4-a69553854261', '7f6c85e5-dea9-c157-3186-992dd643be75', 2, '1/36', true),
('e18b3922-978d-7c1a-f25b-bab863aa81f5', '7f6c85e5-dea9-c157-3186-992dd643be75', 3, '1/216', false),
('169fa72e-f56c-ce3e-7bab-c14748d00868', '7f6c85e5-dea9-c157-3186-992dd643be75', 4, '1/6', false),
('c648ab06-d871-a239-32e6-a4c1bc78145c', 'd6af7675-74e8-a687-fa77-fdc6e2cd56ef', 1, '5/14', false),
('0e18067d-2703-cfd0-bf46-3dc064c6845f', 'd6af7675-74e8-a687-fa77-fdc6e2cd56ef', 2, '9/28', false),
('552bc57c-8727-ce2d-3e42-9920cffff7b4', 'd6af7675-74e8-a687-fa77-fdc6e2cd56ef', 3, '15/28', true),
('258387a4-f9f2-ca24-0a62-9f2143e7e686', 'd6af7675-74e8-a687-fa77-fdc6e2cd56ef', 4, '3/8', false),
('ea735502-3f13-6bb2-adaa-b64f9b64fd56', '4286a907-35f7-a053-c96d-49b84eb32e62', 1, 'P(A ∩ B ∩ C) = P(A) · P(B) + P(C)', false),
('aa8631f0-b184-3640-97ff-6229f33a08f2', '4286a907-35f7-a053-c96d-49b84eb32e62', 2, 'P(A ∩ B ∩ C) = 0', false),
('8ce92201-83aa-0c2e-9d02-5b63b19b74ea', '4286a907-35f7-a053-c96d-49b84eb32e62', 3, 'P(A ∩ B ∩ C) = P(A) · P(B) · P(C), ha az események (páronként és együttesen) függetlenek', true),
('83fe79e8-fd05-57e3-3159-7db1a6cde2b4', '4286a907-35f7-a053-c96d-49b84eb32e62', 4, 'P(A ∩ B ∩ C) = P(A) + P(B) + P(C)', false),
('433bd2e8-2a65-3e21-b7f0-21923db56b27', 'cee45894-b18b-f3e7-bc36-dd3f851722b5', 1, '1,1', false),
('af644e6b-466f-ffb4-ba3c-c7b2e5892c75', 'cee45894-b18b-f3e7-bc36-dd3f851722b5', 2, '0,1', false),
('25a7619a-23fd-702f-cdb2-001a58c8e505', 'cee45894-b18b-f3e7-bc36-dd3f851722b5', 3, '0,55', false),
('b31c09b8-6de7-f1e8-241a-71716d57ec12', 'cee45894-b18b-f3e7-bc36-dd3f851722b5', 4, '0,3', true),
('227fc706-a06c-300a-2af2-aef3f4a3843b', '8b74cd3d-b032-5053-7a46-2601833123d5', 1, '0,8', true),
('aae59896-5a58-8d32-9c97-f7042d94dcdd', '8b74cd3d-b032-5053-7a46-2601833123d5', 2, '1,1', false),
('dc301fbd-d6ba-2f61-7305-22876779fa34', '8b74cd3d-b032-5053-7a46-2601833123d5', 3, '0,3', false),
('319809ae-9090-c9e4-e9c0-763602d8a533', '8b74cd3d-b032-5053-7a46-2601833123d5', 4, '0,55', false),
('4ababcab-7e78-d01c-944a-45f5e8bc4a4d', 'c6b85668-9582-12ec-2078-cf9a5371da63', 1, '10', false),
('b90b76cc-b68b-32f6-186c-16eb49d06d6d', 'c6b85668-9582-12ec-2078-cf9a5371da63', 2, '2,5', true),
('db759d91-44b3-eaa3-0b7d-7ecc8e9c2f1f', 'c6b85668-9582-12ec-2078-cf9a5371da63', 3, '4', false),
('ac721b19-45d7-8959-555e-fe49363b4783', 'c6b85668-9582-12ec-2078-cf9a5371da63', 4, '5', false),
('05e7ecde-9da1-d838-3891-f32c7f6a806b', '420c5c16-1d96-d011-ea77-8e283952fd13', 1, '2,5', false),
('79a0d623-3ec7-b29e-c946-f231e06b970c', '420c5c16-1d96-d011-ea77-8e283952fd13', 2, '20', false),
('6359b24f-33d8-c894-0864-f7c4141c63c0', '420c5c16-1d96-d011-ea77-8e283952fd13', 3, '5', true),
('dcf06334-00c7-bebe-095d-270f7b0adf08', '420c5c16-1d96-d011-ea77-8e283952fd13', 4, '10', false),
('90e0d570-e50c-d6c8-3b61-ba71b1d92361', '532fa03b-dae4-b721-9654-c58f1efe5fb8', 1, 'A szórásnégyzet kétszerese', false),
('e3f791c2-32f4-2b6a-5cdf-eca1f3d77306', '532fa03b-dae4-b721-9654-c58f1efe5fb8', 2, 'A várható érték négyzete', false),
('5839ac52-ec4b-0686-5c9d-3da05f23cb49', '532fa03b-dae4-b721-9654-c58f1efe5fb8', 3, 'A legnagyobb és legkisebb érték különbsége', false),
('e81ccbc3-51a6-960f-2b5a-5ad7eee8ad0b', '532fa03b-dae4-b721-9654-c58f1efe5fb8', 4, 'A szórásnégyzet négyzetgyöke', true),
('3d75962c-18fb-1801-9473-fee51619532d', '81d0e013-4597-78e5-1dab-8a15b1ff6b58', 1, 'E(aX + b) = E(X) + b', false),
('362e1af4-365d-5ceb-5ff0-2e7b7262ffaf', '81d0e013-4597-78e5-1dab-8a15b1ff6b58', 2, 'E(aX + b) = a² · E(X) + b', false),
('56740b5d-f26a-1d69-dda3-8ebddba88a14', '81d0e013-4597-78e5-1dab-8a15b1ff6b58', 3, 'E(aX + b) = a · E(X) + b', true),
('0ffa81a0-bbb4-a532-e012-64cd0951ffe9', '81d0e013-4597-78e5-1dab-8a15b1ff6b58', 4, 'E(aX + b) = a · E(X)', false),
('061ee54d-a166-6afb-7e99-9df42777d090', 'b51fa33a-7c4a-0087-8952-98ea11812977', 1, 'D²(aX + b) = D²(X) + b', false),
('c8ca3952-c009-a9cf-270e-f786a1e52f4f', 'b51fa33a-7c4a-0087-8952-98ea11812977', 2, 'D²(aX + b) = a² · D²(X)', true),
('7df837cb-6177-b80c-e0bb-cedaca04d96f', 'b51fa33a-7c4a-0087-8952-98ea11812977', 3, 'D²(aX + b) = a · D²(X) + b', false),
('e4b21e23-100b-fd58-6074-c0f050b4c9bd', 'b51fa33a-7c4a-0087-8952-98ea11812977', 4, 'D²(aX + b) = a² · D²(X) + b', false),
('86f96efe-dc39-f35a-c6c1-5958ba16cddd', '8dae9032-600b-f6bf-a3d4-2144ebd73edd', 1, '25 Ft', true),
('f080b525-55ee-b908-da74-861821d2195e', '8dae9032-600b-f6bf-a3d4-2144ebd73edd', 2, '60 Ft', false),
('444fd81a-e06e-0bca-fcc4-d3da2c013ca6', '8dae9032-600b-f6bf-a3d4-2144ebd73edd', 3, '−35 Ft', false),
('916553a3-63c3-95ce-9119-db700731b446', '8dae9032-600b-f6bf-a3d4-2144ebd73edd', 4, '150 Ft', false),
('becf1718-e01b-b7b3-a99c-560f859d6239', '663e41a4-f87e-243a-f576-12d51ba11c30', 1, 'P(A ∩ B̅) = P(A) − P(A ∩ B) = P(A) − P(A)P(B) = P(A)(1 − P(B)) = P(A) · P(B̅)', true),
('7133b3bf-c3c6-43b3-bc21-bb627527ac12', '663e41a4-f87e-243a-f576-12d51ba11c30', 2, 'P(A ∩ B̅) = P(A) + P(A ∩ B) = P(A)(1 + P(B))', false),
('162187f2-f0fa-6d71-cc05-80f791b7845e', '663e41a4-f87e-243a-f576-12d51ba11c30', 3, 'P(A ∩ B̅) = 1 − P(A) · P(B)', false),
('0c78ec01-bf45-d302-4fc1-5f1027b1d76d', '663e41a4-f87e-243a-f576-12d51ba11c30', 4, 'P(A ∩ B̅) = P(B̅) − P(A)', false),
('7d8d07b4-0d79-3bd3-9d1b-727f072591d2', 'ae722795-3bed-40da-bfcb-6eb60ac90912', 1, 'P(B | A) = P(A ∩ B) / P(B) = P(A) · P(B | A) / P(B)', false),
('4df5efd1-8232-581e-fba3-49050540dd12', 'ae722795-3bed-40da-bfcb-6eb60ac90912', 2, 'P(B | A) = P(A) · P(B)', false),
('544a56b8-7702-b220-d6c3-7d66c6594d9f', 'ae722795-3bed-40da-bfcb-6eb60ac90912', 3, 'P(B | A) = P(A | B) + P(B) − P(A)', false),
('cd7e7817-8bb4-387e-5a2a-9e102c40850c', 'ae722795-3bed-40da-bfcb-6eb60ac90912', 4, 'P(B | A) = P(A ∩ B) / P(A) = P(B) · P(A | B) / P(A), mert P(A ∩ B) = P(B) · P(A | B)', true);
insert into public.oral_topics (slug, name, description, sort_order) values ('statisztika', 'Statisztika', 'Középértékek, szóródás, gyakoriság, diagramok, korreláció, mintavétel.', 13)
on conflict (slug) do update set name = excluded.name, description = excluded.description, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'c2285872-29bc-7dfa-ec31-82c081c1db65', id, 'fogalom', 'Mi az adatsokaság számtani közepe (átlaga)?', null, 'Az átlag érzékeny a kiugró értékekre.', 1 from public.oral_topics where slug = 'statisztika'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '28b79d40-c0b6-42a1-67d2-7fb4938867b5', id, 'fogalom', 'Mi az adatsokaság mediánja?', null, 'A medián kevésbé érzékeny a kiugró értékekre, mint az átlag.', 2 from public.oral_topics where slug = 'statisztika'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '6c637c2a-e4e7-2633-11f2-dac64db606b1', id, 'fogalom', 'Mi az adatsokaság módusza?', null, 'Lehet több módusz is, ha több érték azonos gyakoriságú.', 3 from public.oral_topics where slug = 'statisztika'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'cc14818b-2f82-3038-a704-166bceb052e1', id, 'keplet', 'Mennyi a 2, 4, 4, 4, 5, 5, 7, 9 adatsor átlaga?', null, '(2 + 4 + 4 + 4 + 5 + 5 + 7 + 9) / 8 = 40 / 8 = 5.', 4 from public.oral_topics where slug = 'statisztika'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '65390947-c00e-eb20-b143-f3f4f6d102a2', id, 'keplet', 'Mennyi a 2, 4, 4, 4, 5, 5, 7, 9 adatsor mediánja?', null, 'A két középső érték 4 és 5, átlaguk 4,5.', 5 from public.oral_topics where slug = 'statisztika'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '11194004-f691-d695-c409-59411e2a3999', id, 'keplet', 'Mennyi a 2, 4, 4, 4, 5, 5, 7, 9 adatsor módusza?', null, 'A 4 háromszor szerepel, a többi legfeljebb kétszer.', 6 from public.oral_topics where slug = 'statisztika'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '4af2ed23-8b12-dd6f-d8d7-0150b2573dfb', id, 'fogalom', 'Mi az adatok terjedelme?', null, 'A terjedelem a szóródás legegyszerűbb mérőszáma.', 7 from public.oral_topics where slug = 'statisztika'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '2fb8137e-0f94-6e47-7bc5-9bacc127932a', id, 'fogalom', 'Mi az átlagtól való abszolút eltérések átlaga?', null, 'A szórásnál használt négyzetes eltérések helyett abszolút értéket veszünk.', 8 from public.oral_topics where slug = 'statisztika'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '97a8955f-b3fb-51e5-28ca-083925f11f2d', id, 'fogalom', 'Mi az adatsokaság szórása?', null, 'σ = √(Σ(xᵢ − x̄)² / n).', 9 from public.oral_topics where slug = 'statisztika'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'ef04767b-2082-8fa6-2637-482835655fad', id, 'keplet', 'Mennyi a 2, 4, 4, 4, 5, 5, 7, 9 adatsor szórása?', null, 'Az eltérések négyzeteinek átlaga 4, a szórás √4 = 2.', 10 from public.oral_topics where slug = 'statisztika'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '2ab4183c-2d81-3c9e-834c-72b1cdfec9b1', id, 'keplet', 'Mi a szórásnégyzet kiszámításának másik alakja?', null, 'Ez a képlet a szórásnégyzet definíciójából kifejtéssel adódik.', 11 from public.oral_topics where slug = 'statisztika'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '113f5694-c359-c5a9-e3ea-4777aaddea8c', id, 'bizonyitas', 'Hogyan vezethető le a σ² = (x²-ek átlaga) − (x̄)² képlet?', null, 'A kifejtésnél az átlag lineáris, és mean(xᵢ) = x̄.', 12 from public.oral_topics where slug = 'statisztika'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'fe2d4bf1-82f1-55b9-e473-52c6e593649c', id, 'fogalom', 'Mi a súlyozott átlag?', null, 'Ha a súlyok egyenlők, a számtani közepet kapjuk.', 13 from public.oral_topics where slug = 'statisztika'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '3cbce58f-72a1-f932-0fde-3811f6be3d7e', id, 'keplet', 'Egy dolgozaton 4 diák 3-ast, 2 diák 5-ös kapott. Mennyi az átlag?', null, '(4 · 3 + 2 · 5) / 6 = 22/6 = 11/3.', 14 from public.oral_topics where slug = 'statisztika'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '92288837-842b-8939-1acd-c7ed9e1da7dc', id, 'fogalom', 'Mi a kvartilis?', null, 'A Q₂ a medián.', 15 from public.oral_topics where slug = 'statisztika'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '6d341448-da1d-e7aa-ddd4-72a1814eb63c', id, 'keplet', 'Mi az interkvartilis terjedelem?', null, 'Az adatok középső felének terjedelme.', 16 from public.oral_topics where slug = 'statisztika'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '791014f6-be19-2d4a-81f6-9a85f54674a7', id, 'keplet', 'Mennyi az 1, 2, 3, 4, 5, 6, 7, 8 adatsor interkvartilis terjedelme (a Q₁ és Q₃ a felek mediánjai)?', null, 'Q₁ = 2,5, Q₃ = 6,5, a különbség 4.', 17 from public.oral_topics where slug = 'statisztika'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'de3251ad-50b9-ca4c-58d4-9390af184fd5', id, 'fogalom', 'Mikor nevezünk egy adatot kiugrónak (szokásos definíció szerint)?', null, 'Doboz-ábrán a kiugró értékeket külön jelölik.', 18 from public.oral_topics where slug = 'statisztika'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'd95891d5-8479-158c-dd61-4a9fa1e48830', id, 'fogalom', 'Mi az a gyakorisági táblázat?', null, 'A relatív gyakoriság a gyakoriság és az összes adat száma hányadosa.', 19 from public.oral_topics where slug = 'statisztika'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'd5921e86-174b-6a73-5568-5f614b2022f2', id, 'fogalom', 'Mi a relatív gyakoriság?', null, 'A relatív gyakoriságok összege 1 (vagy százalékban 100%).', 20 from public.oral_topics where slug = 'statisztika'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '4101f08d-c770-9a55-be6c-da11cb12e275', id, 'keplet', 'Egy körcikk diagramon az adatok 25%-át ábrázoló körcikk középponti szöge hány fok?', null, '0,25 · 360° = 90°.', 21 from public.oral_topics where slug = 'statisztika'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '73e94b0b-4ad5-287b-4061-c7ceef9f223b', id, 'fogalom', 'Mi a hisztogram?', null, 'Az oszlopok területe a gyakorisággal arányos.', 22 from public.oral_topics where slug = 'statisztika'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '7bd5b038-7f21-e195-0aa2-005748628c01', id, 'fogalom', 'Mi a doboz-ábra (boxplot)?', null, 'A dobozt Q₁ és Q₃ határolja, a belső vonal a medián.', 23 from public.oral_topics where slug = 'statisztika'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '2580bae8-a488-d35e-9e32-7be72d51596b', id, 'fogalom', 'Mi a mértani közép két pozitív számra?', null, 'A mértani közép a szorzat gyöke, hasznos arányok átlagolására.', 24 from public.oral_topics where slug = 'statisztika'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '3f66899f-8b47-b991-0f84-62fc3fa4a42d', id, 'keplet', 'Mennyi 2 és 8 számtani, mértani és harmonikus közepe?', null, 'Számtani: 10/2 = 5, mértani: √16 = 4, harmonikus: 2 · 16 / 10 = 3,2.', 25 from public.oral_topics where slug = 'statisztika'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'fe2035c3-f334-e133-9fa4-7d735e27b8a0', id, 'tetel', 'Mi a viszony a számtani, mértani és harmonikus közép között pozitív számokra?', null, 'Egyenlőség pontosan akkor áll, ha minden szám egyenlő.', 26 from public.oral_topics where slug = 'statisztika'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'd4989b78-7e19-aad8-ddee-d7dd76d44a1d', id, 'fogalom', 'Mi a mintavétel?', null, 'A reprezentatív minta tükrözi a sokaság jellemzőit.', 27 from public.oral_topics where slug = 'statisztika'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '5dfe605c-62d8-7c37-772a-b53843122e8e', id, 'fogalom', 'Mi a korreláció?', null, 'Korrelációból nem következik ok-okozati összefüggés.', 28 from public.oral_topics where slug = 'statisztika'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '1d748762-b245-e8e9-e9d1-c23105498eb1', id, 'tetel', 'Mit nevezünk lineáris regressziónak?', null, 'A legkisebb négyzetek módszere az eltérések négyzetösszegét minimalizálja.', 29 from public.oral_topics where slug = 'statisztika'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '71475020-d756-0924-d61d-d6d416045993', id, 'keplet', 'Mi a korrelációs együttható értékkészlete?', null, 'Az 1 tökéletes pozitív, a −1 tökéletes negatív lineáris kapcsolatot jelent.', 30 from public.oral_topics where slug = 'statisztika'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'e54b5719-4608-c322-8ff0-dcc7b8c2c4f1', id, 'keplet', 'Hogyan változik az átlag, ha minden adathoz hozzáadunk 3-at?', null, 'Az átlag lineáris: x̄ + 3.', 31 from public.oral_topics where slug = 'statisztika'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '2016e701-86e5-c97f-4f94-f168d8b1a18f', id, 'keplet', 'Hogyan változik a szórás, ha minden adathoz hozzáadunk 3-at?', null, 'A szórás az átlagtól való eltérést méri, az eltolás ezt nem változtatja.', 32 from public.oral_topics where slug = 'statisztika'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'b5292789-8629-c908-ae8a-44db8d21c3b4', id, 'keplet', 'Hogyan változik a szórás, ha minden adatot 3-mal szorzunk?', null, 'A szórás homogén fokú: σ(kx) = |k| · σ(x).', 33 from public.oral_topics where slug = 'statisztika'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '195d709c-2c9e-e22d-2e7b-b48e7c8e257b', id, 'keplet', 'Egy osztályban 20 tanuló átlaga 4,0, egy másik 30 tanuló átlaga 3,0. Mennyi a két osztály együttes átlaga?', null, '(20 · 4 + 30 · 3) / 50 = 170 / 50 = 3,4.', 34 from public.oral_topics where slug = 'statisztika'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'ad3a1169-23ab-9a76-d0fa-69ae086b758f', id, 'keplet', 'Mi a medián, ha az adatok: 1, 3, 5, 7?', null, 'Páros számú adat esetén a két középső átlaga: (3 + 5) / 2 = 4.', 35 from public.oral_topics where slug = 'statisztika'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '291946b3-6570-fcf6-af4e-92d1879a31d2', id, 'keplet', 'Egy adatsor átlaga 10 és szórása 2. Melyik tartományba esik az adatok többsége (kb. 68%), ha az eloszlás közelítőleg normális?', null, 'Egy szórásnyi távolságon belül az értékek kb. 68%-a van.', 36 from public.oral_topics where slug = 'statisztika'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'bd6e74aa-5f47-51ec-d79e-b93568181b4a', id, 'keplet', 'Mennyi az 1, 2, 3, 4, 100 adatsor átlaga és mediánja?', null, 'Az átlag (110 / 5 = 22) érzékeny a kiugró 100-ra, a medián nem.', 37 from public.oral_topics where slug = 'statisztika'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '5c3b7520-6e8f-2231-c57a-12115d37571c', id, 'keplet', 'Egy adatsor szórása 0. Mit jelent ez?', null, 'Csak akkor nulla a szórásnégyzet, ha minden eltérés nulla.', 38 from public.oral_topics where slug = 'statisztika'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '132a8a48-0ea7-5ade-492d-a9bb00be1592', id, 'keplet', 'Mennyi az 1, 2, 3, 4, 5 adatsor szórása?', null, 'Az átlag 3, az eltérések négyzeteinek átlaga (4 + 1 + 0 + 1 + 4) / 5 = 2.', 39 from public.oral_topics where slug = 'statisztika'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '19a76559-0121-ac36-b31a-0e58e9484bf7', id, 'keplet', 'Egy évfolyam 40 tanulójának átlaga 3,5, a másik 60 tanulóé 4,0. Mennyi az összevont átlag?', null, '(40 · 3,5 + 60 · 4) / 100 = 380 / 100 = 3,8.', 40 from public.oral_topics where slug = 'statisztika'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '54c9dace-463f-fc5d-6f2e-6d7472c34f8a', id, 'keplet', 'Egy adatsor átlaga 12, szórása 3. Hány lesz az átlag és a szórás, ha minden adatot megszorzunk 2-vel és hozzáadunk 1-et?', null, 'Az átlag lineárisan változik, a szórás csak a szorzótól függ.', 41 from public.oral_topics where slug = 'statisztika'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '6003f1b8-6ae5-5f10-917c-35ae5430f247', id, 'fogalom', 'Mi az osztályköz?', null, 'Az osztályközös gyakorisági táblázat a hisztogram alapja.', 42 from public.oral_topics where slug = 'statisztika'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '0fc1682c-d72c-ae3c-9a8e-963224264766', id, 'keplet', 'Hogyan közelítjük osztályközös gyakorisági táblázatból az átlagot?', null, 'A közelítés feltételezi, hogy az osztályon belüli adatok az osztályközép körül oszlanak el.', 43 from public.oral_topics where slug = 'statisztika'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '2bd2f41e-85ce-7f80-4587-ab2e42975477', id, 'keplet', 'Melyik jellemzőre nem hat egyetlen kiugró adat sem jelentősen?', null, 'A medián a rendezett sor közepe, kiugró érték nem mozdítja el számottevően.', 44 from public.oral_topics where slug = 'statisztika'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'b99ace71-c03d-095a-50dc-e44931e55d02', id, 'fogalom', 'Mi a ferdeség (aszimmetria) szemléletes jelentése?', null, 'Jobbra ferde eloszlásnál az átlag nagyobb a mediánnál.', 45 from public.oral_topics where slug = 'statisztika'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '770caa67-83a0-2076-091a-a8549c237537', id, 'keplet', 'Jobbra ferde eloszlásnál mi a helyes sorrend?', null, 'A hosszú jobb oldali farok az átlagot jobbra húzza.', 46 from public.oral_topics where slug = 'statisztika'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '9afd920e-2a6c-d283-b2ea-a0fcc3fb745e', id, 'fogalom', 'Mi az ötszám-összefoglaló?', null, 'Ezt ábrázolja a doboz-ábra.', 47 from public.oral_topics where slug = 'statisztika'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '81386601-8295-0090-5a09-3ef758574094', id, 'fogalom', 'Mi a mintavétel reprezentativitása?', null, 'Nem reprezentatív minta torzított következtetésekhez vezet.', 48 from public.oral_topics where slug = 'statisztika'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '322d6e8d-3f98-2884-4d46-30b6f165b034', id, 'keplet', 'Mit mutat a pontdiagram (szóródási diagram)?', null, 'Ebből látható a kapcsolat jellege (pozitív, negatív, nincs).', 49 from public.oral_topics where slug = 'statisztika'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '6253e232-c98d-5ac2-93a7-98edb098f365', id, 'keplet', 'Mit jelent az r = −0,95 korrelációs együttható?', null, 'Az |r| közel 1, az előjel negatív.', 50 from public.oral_topics where slug = 'statisztika'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '30efc841-c5fc-1b55-1bd4-be848ec48eab', id, 'bizonyitas', 'Hogyan bizonyítható, hogy az átlagtól mért eltérések összege 0?', null, 'Az átlag definíciója: x̄ = Σxᵢ / n.', 51 from public.oral_topics where slug = 'statisztika'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '1b7cef33-075f-61af-0966-164f4a3dc8e3', id, 'bizonyitas', 'Hogyan látható be, hogy a számtani közép minimalizálja az eltérések négyzetösszegét?', null, 'A második derivált 2n > 0, tehát minimum.', 52 from public.oral_topics where slug = 'statisztika'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
delete from public.oral_question_options where question_id in ('c2285872-29bc-7dfa-ec31-82c081c1db65','28b79d40-c0b6-42a1-67d2-7fb4938867b5','6c637c2a-e4e7-2633-11f2-dac64db606b1','cc14818b-2f82-3038-a704-166bceb052e1','65390947-c00e-eb20-b143-f3f4f6d102a2','11194004-f691-d695-c409-59411e2a3999','4af2ed23-8b12-dd6f-d8d7-0150b2573dfb','2fb8137e-0f94-6e47-7bc5-9bacc127932a','97a8955f-b3fb-51e5-28ca-083925f11f2d','ef04767b-2082-8fa6-2637-482835655fad','2ab4183c-2d81-3c9e-834c-72b1cdfec9b1','113f5694-c359-c5a9-e3ea-4777aaddea8c','fe2d4bf1-82f1-55b9-e473-52c6e593649c','3cbce58f-72a1-f932-0fde-3811f6be3d7e','92288837-842b-8939-1acd-c7ed9e1da7dc','6d341448-da1d-e7aa-ddd4-72a1814eb63c','791014f6-be19-2d4a-81f6-9a85f54674a7','de3251ad-50b9-ca4c-58d4-9390af184fd5','d95891d5-8479-158c-dd61-4a9fa1e48830','d5921e86-174b-6a73-5568-5f614b2022f2','4101f08d-c770-9a55-be6c-da11cb12e275','73e94b0b-4ad5-287b-4061-c7ceef9f223b','7bd5b038-7f21-e195-0aa2-005748628c01','2580bae8-a488-d35e-9e32-7be72d51596b','3f66899f-8b47-b991-0f84-62fc3fa4a42d','fe2035c3-f334-e133-9fa4-7d735e27b8a0','d4989b78-7e19-aad8-ddee-d7dd76d44a1d','5dfe605c-62d8-7c37-772a-b53843122e8e','1d748762-b245-e8e9-e9d1-c23105498eb1','71475020-d756-0924-d61d-d6d416045993','e54b5719-4608-c322-8ff0-dcc7b8c2c4f1','2016e701-86e5-c97f-4f94-f168d8b1a18f','b5292789-8629-c908-ae8a-44db8d21c3b4','195d709c-2c9e-e22d-2e7b-b48e7c8e257b','ad3a1169-23ab-9a76-d0fa-69ae086b758f','291946b3-6570-fcf6-af4e-92d1879a31d2','bd6e74aa-5f47-51ec-d79e-b93568181b4a','5c3b7520-6e8f-2231-c57a-12115d37571c','132a8a48-0ea7-5ade-492d-a9bb00be1592','19a76559-0121-ac36-b31a-0e58e9484bf7','54c9dace-463f-fc5d-6f2e-6d7472c34f8a','6003f1b8-6ae5-5f10-917c-35ae5430f247','0fc1682c-d72c-ae3c-9a8e-963224264766','2bd2f41e-85ce-7f80-4587-ab2e42975477','b99ace71-c03d-095a-50dc-e44931e55d02','770caa67-83a0-2076-091a-a8549c237537','9afd920e-2a6c-d283-b2ea-a0fcc3fb745e','81386601-8295-0090-5a09-3ef758574094','322d6e8d-3f98-2884-4d46-30b6f165b034','6253e232-c98d-5ac2-93a7-98edb098f365','30efc841-c5fc-1b55-1bd4-be848ec48eab','1b7cef33-075f-61af-0966-164f4a3dc8e3');
insert into public.oral_question_options (id, question_id, position, text, is_correct) values
('25b10ed5-198e-1b5e-cb61-9e1b449ac9ce', 'c2285872-29bc-7dfa-ec31-82c081c1db65', 1, 'Az adatok összege osztva az adatok számával', true),
('e44b2d7d-97db-bd2f-f77f-5f8fa641caf7', 'c2285872-29bc-7dfa-ec31-82c081c1db65', 2, 'Az adatok szorzata', false),
('e6fccab6-1d7d-f875-d078-202a093c5b36', 'c2285872-29bc-7dfa-ec31-82c081c1db65', 3, 'A legnagyobb és legkisebb adat átlaga', false),
('5c57a24c-3646-d2cb-556a-f033512aad7e', 'c2285872-29bc-7dfa-ec31-82c081c1db65', 4, 'Az adatok közül a leggyakoribb', false),
('8708fc2c-d239-31eb-d98c-c4c9023ac1f1', '28b79d40-c0b6-42a1-67d2-7fb4938867b5', 1, 'Az adatok közül a leggyakoribb', false),
('44464562-db47-0e91-cbea-0332ea1b5c71', '28b79d40-c0b6-42a1-67d2-7fb4938867b5', 2, 'A legnagyobb és legkisebb adat különbsége', false),
('70325b49-8224-d1f5-a1e2-ab120c76059e', '28b79d40-c0b6-42a1-67d2-7fb4938867b5', 3, 'A nagyság szerint rendezett adatsor középső eleme (páros számú adatnál a két középső átlaga)', true),
('843e93c4-5e58-cae2-cde5-a04cd9fc723b', '28b79d40-c0b6-42a1-67d2-7fb4938867b5', 4, 'Az adatok átlaga', false),
('8ccfe71b-cf67-bf5f-d10c-2b8f06fc3c9c', '6c637c2a-e4e7-2633-11f2-dac64db606b1', 1, 'Az adatok átlaga', false),
('7f84e2b0-e78a-8e2a-84f1-8f60991e91a8', '6c637c2a-e4e7-2633-11f2-dac64db606b1', 2, 'A legnagyobb érték', false),
('86f0083e-a207-3902-a887-4a88c158b15d', '6c637c2a-e4e7-2633-11f2-dac64db606b1', 3, 'A leggyakrabban előforduló érték', true),
('a56106c0-758c-5052-d215-fd9ed12ce179', '6c637c2a-e4e7-2633-11f2-dac64db606b1', 4, 'A középső érték', false),
('df15059d-daae-5774-bed3-d1b1c7656b8c', 'cc14818b-2f82-3038-a704-166bceb052e1', 1, '4', false),
('6c2a5cc1-1d8a-f838-6c48-eab0c75daace', 'cc14818b-2f82-3038-a704-166bceb052e1', 2, '5,5', false),
('9bd25523-ed0f-b221-06e0-122fc41abb02', 'cc14818b-2f82-3038-a704-166bceb052e1', 3, '5', true),
('b5231c96-5c35-e957-686b-f140efd5bf5d', 'cc14818b-2f82-3038-a704-166bceb052e1', 4, '4,5', false),
('749c41dd-1314-50e7-8f0a-6a09504ef215', '65390947-c00e-eb20-b143-f3f4f6d102a2', 1, '4', false),
('31fdf66b-72a1-33f7-1376-9b7dc668fa89', '65390947-c00e-eb20-b143-f3f4f6d102a2', 2, '5', false),
('c9da6b7b-80cd-08e4-6266-5ce2a024461d', '65390947-c00e-eb20-b143-f3f4f6d102a2', 3, '5,5', false),
('1159023c-3a06-512f-0392-a6fce520034f', '65390947-c00e-eb20-b143-f3f4f6d102a2', 4, '4,5', true),
('8c92a63c-dc05-3d47-ff77-77f548b5d1a5', '11194004-f691-d695-c409-59411e2a3999', 1, '5', false),
('12b3004c-010b-d44e-731b-a1f3eda336cf', '11194004-f691-d695-c409-59411e2a3999', 2, '4,5', false),
('af31a77a-2bb0-56eb-60f3-008ce247a1af', '11194004-f691-d695-c409-59411e2a3999', 3, '9', false),
('cc2e4ee3-a4d5-8231-4121-799ad71a352a', '11194004-f691-d695-c409-59411e2a3999', 4, '4', true),
('b7e3b435-cbd2-1d2a-bfbb-1aa59589b791', '4af2ed23-8b12-dd6f-d8d7-0150b2573dfb', 1, 'A legnagyobb adat', false),
('a5213168-63d8-a51e-b954-af94dcbce675', '4af2ed23-8b12-dd6f-d8d7-0150b2573dfb', 2, 'Az adatok átlaga', false),
('9fa8628b-b862-5d96-7c63-ffdb50e6bfba', '4af2ed23-8b12-dd6f-d8d7-0150b2573dfb', 3, 'Az adatok összege', false),
('9d06e4aa-7c37-6842-953b-963b1134f11d', '4af2ed23-8b12-dd6f-d8d7-0150b2573dfb', 4, 'A legnagyobb és legkisebb adat különbsége', true),
('7574273b-981d-0f4d-9727-03726c27db61', '2fb8137e-0f94-6e47-7bc5-9bacc127932a', 1, 'A szórás', false),
('7a2c5196-0b28-17ed-5894-00804fb44764', '2fb8137e-0f94-6e47-7bc5-9bacc127932a', 2, 'A medián', false),
('bbc9590e-aac3-e373-7038-8e518e68b1d8', '2fb8137e-0f94-6e47-7bc5-9bacc127932a', 3, 'A variancia', false),
('a0d33b62-4a2d-e6df-d847-28675d890e43', '2fb8137e-0f94-6e47-7bc5-9bacc127932a', 4, 'Az átlagos abszolút eltérés', true),
('9c55e728-aac5-fc77-adaf-dca86613579c', '97a8955f-b3fb-51e5-28ca-083925f11f2d', 1, 'Az átlagtól való eltérések átlaga', false),
('d2de6fd2-67e7-0b72-bb84-23c296bef3ee', '97a8955f-b3fb-51e5-28ca-083925f11f2d', 2, 'Az adatok négyzetének átlaga', false),
('17d8d8ae-5943-35fe-1f6f-5cbf9adb2449', '97a8955f-b3fb-51e5-28ca-083925f11f2d', 3, 'A legnagyobb és legkisebb adat különbsége', false),
('64de0499-d421-debd-9f8e-e13d2f351da9', '97a8955f-b3fb-51e5-28ca-083925f11f2d', 4, 'Az átlagtól való eltérések négyzetének átlagából vont négyzetgyök', true),
('41f1bee8-ed89-5e5d-04b2-9c1ae17d0207', 'ef04767b-2082-8fa6-2637-482835655fad', 1, '5', false),
('da0854b1-6fe2-5e10-973a-4e80b2130ecb', 'ef04767b-2082-8fa6-2637-482835655fad', 2, '2', true),
('8c222bd4-0294-91b7-8f50-6adc17ab8e4b', 'ef04767b-2082-8fa6-2637-482835655fad', 3, '4', false),
('7701ae24-e52e-f5e6-fe4e-7b1d4c3721ea', 'ef04767b-2082-8fa6-2637-482835655fad', 4, '√2', false),
('b76bfe83-004c-d418-1701-a0d872ec4f1e', '2ab4183c-2d81-3c9e-834c-72b1cdfec9b1', 1, 'σ² = (az adatok átlaga)²', false),
('f5d889b2-da84-383f-3712-b83120280331', '2ab4183c-2d81-3c9e-834c-72b1cdfec9b1', 2, 'σ² = az adatok négyzetének átlaga', false),
('1b19a664-917d-ee87-bee2-954f5f383904', '2ab4183c-2d81-3c9e-834c-72b1cdfec9b1', 3, 'σ² = (az adatok négyzetének átlaga) − (az átlag négyzete)', true),
('d65bbbcf-4e26-7696-7f1e-25ec9c54a1e4', '2ab4183c-2d81-3c9e-834c-72b1cdfec9b1', 4, 'σ² = (az átlag négyzete) − (az adatok négyzetének átlaga)', false),
('957ab002-799a-21ad-b8f4-625fa6b346f4', '113f5694-c359-c5a9-e3ea-4777aaddea8c', 1, '(xᵢ − x̄)² = xᵢ² − 2x̄xᵢ + x̄², az átlagot véve mean(x²) − 2x̄ · x̄ + x̄² = mean(x²) − x̄²', true),
('7182b76a-bf2d-e197-0ea7-7c0599db1943', '113f5694-c359-c5a9-e3ea-4777aaddea8c', 2, '(xᵢ − x̄)² = xᵢ² + 2x̄xᵢ + x̄², az átlagot véve mean(x²) + 3x̄²', false),
('96e12d3c-a572-f9db-4135-ec50086d6845', '113f5694-c359-c5a9-e3ea-4777aaddea8c', 3, '(xᵢ − x̄)² = xᵢ² − x̄², az átlagot véve mean(x²) − x̄²', false),
('924813ae-9305-8160-939e-f08da5d78dbf', '113f5694-c359-c5a9-e3ea-4777aaddea8c', 4, '(xᵢ − x̄)² = (xᵢ² − x̄²)², az átlagot véve mean(x⁴)', false),
('a5764347-562f-63cb-ec90-6e8b5dbc0531', 'fe2d4bf1-82f1-55b9-e473-52c6e593649c', 1, 'Az xᵢ értékek szorzata', false),
('ed0fd510-3c2f-2bbe-603e-1dd530d34e13', 'fe2d4bf1-82f1-55b9-e473-52c6e593649c', 2, 'Az xᵢ értékek wᵢ súlyokkal szorzott összegének és a súlyok összegének hányadosa', true),
('aed8490c-2193-3867-f719-4ca835229d7d', 'fe2d4bf1-82f1-55b9-e473-52c6e593649c', 3, 'Az xᵢ értékek összege osztva az értékek számával', false),
('be329558-652c-dd22-b3e9-2fd1d20406c4', 'fe2d4bf1-82f1-55b9-e473-52c6e593649c', 4, 'A legnagyobb és legkisebb érték átlaga', false),
('a491d2e4-1441-d99e-7925-a73d0894c3c3', '3cbce58f-72a1-f932-0fde-3811f6be3d7e', 1, '3', false),
('48e423a7-2d31-22f8-9fc3-ebbfbd4f151f', '3cbce58f-72a1-f932-0fde-3811f6be3d7e', 2, '3,67 (pontosabban 11/3)', true),
('b2246450-3186-74de-2644-c6e687c2aa8c', '3cbce58f-72a1-f932-0fde-3811f6be3d7e', 3, '4', false),
('bab728fc-3329-86a4-1efd-03eb1b547976', '3cbce58f-72a1-f932-0fde-3811f6be3d7e', 4, '3,5', false),
('29f4b49a-8a75-2387-596a-db6b51c38f96', '92288837-842b-8939-1acd-c7ed9e1da7dc', 1, 'Az adatsor leggyakoribb értéke', false),
('21394c51-94b7-7a99-f335-f20351e9218a', '92288837-842b-8939-1acd-c7ed9e1da7dc', 2, 'Az adatsor szórása', false),
('36313224-7191-4d73-b296-f2001097c1cc', '92288837-842b-8939-1acd-c7ed9e1da7dc', 3, 'Az adatsor negyedelő pontja: Q₁ az alsó, Q₃ a felső negyed határa', true),
('6223c4f7-29a8-e719-4625-46ddcb04e303', '92288837-842b-8939-1acd-c7ed9e1da7dc', 4, 'Az adatsor átlaga', false),
('c3703499-2cbf-6067-e6e3-b935a26f4e37', '6d341448-da1d-e7aa-ddd4-72a1814eb63c', 1, 'Q₃ + Q₁', false),
('7fb3958c-0299-3e4a-368a-0583a3e5ce25', '6d341448-da1d-e7aa-ddd4-72a1814eb63c', 2, 'Q₂ − Q₁', false),
('a2fe925e-4f0a-0133-9272-84eaf4c38f94', '6d341448-da1d-e7aa-ddd4-72a1814eb63c', 3, 'Q₃ / Q₁', false),
('5d9e0e8b-bc75-c43b-9f37-3ed880664145', '6d341448-da1d-e7aa-ddd4-72a1814eb63c', 4, 'Q₃ − Q₁', true),
('b9aa1a96-e204-d949-bc4c-a006e4175810', '791014f6-be19-2d4a-81f6-9a85f54674a7', 1, '8', false),
('e87305d5-12f7-414a-bcd4-0adb19cb2eb5', '791014f6-be19-2d4a-81f6-9a85f54674a7', 2, '4', true),
('51e18ad0-1b7c-7a56-efa0-3d54327b2bd6', '791014f6-be19-2d4a-81f6-9a85f54674a7', 3, '3', false),
('8034752f-5bd4-4345-741d-31c21066e772', '791014f6-be19-2d4a-81f6-9a85f54674a7', 4, '6', false),
('56511c19-895c-0bcb-ddc3-96baaf298dae', 'de3251ad-50b9-ca4c-58d4-9390af184fd5', 1, 'Ha a mediánnál nagyobb', false),
('673ee596-2009-0258-6de6-c9d464e9894a', 'de3251ad-50b9-ca4c-58d4-9390af184fd5', 2, 'Ha az átlagnál nagyobb', false),
('25f88883-3aba-d26c-abd7-edc9abee3ff0', 'de3251ad-50b9-ca4c-58d4-9390af184fd5', 3, 'Ha többször fordul elő, mint a módusz', false),
('a0ddcce6-083c-353d-267c-a23a2f854448', 'de3251ad-50b9-ca4c-58d4-9390af184fd5', 4, 'Ha a Q₁ − 1,5 · IQR-nél kisebb vagy a Q₃ + 1,5 · IQR-nél nagyobb', true),
('4d6e2651-3c1b-9dd6-6b6b-7a4c74c3fe23', 'd95891d5-8479-158c-dd61-4a9fa1e48830', 1, 'Az átlagot és szórást összefoglaló táblázat', false),
('7dd4b382-45ec-759c-a793-4e6ef082c6b9', 'd95891d5-8479-158c-dd61-4a9fa1e48830', 2, 'A kvartilisek táblázata', false),
('fe0772ae-b064-f858-107d-0251a4eac18b', 'd95891d5-8479-158c-dd61-4a9fa1e48830', 3, 'A függvényértékek táblázata', false),
('eb7f2fb7-883b-492d-e847-0059fba81a3c', 'd95891d5-8479-158c-dd61-4a9fa1e48830', 4, 'Az értékeket és előfordulásuk számát összefoglaló táblázat', true),
('457370cb-3d63-0125-91ad-834011046627', 'd5921e86-174b-6a73-5568-5f614b2022f2', 1, 'Az adott érték előfordulásának és az adatok számának hányadosa', true),
('9aef4182-b405-d50f-31d8-dbee423cfc78', 'd5921e86-174b-6a73-5568-5f614b2022f2', 2, 'Az adott érték előfordulásainak száma', false),
('a0c4b4c7-7cd4-bfae-4a9d-b6ab02bcb6f5', 'd5921e86-174b-6a73-5568-5f614b2022f2', 3, 'Az adatok összege', false),
('bca1535a-d4ae-9e70-6386-beabc4fbb9a3', 'd5921e86-174b-6a73-5568-5f614b2022f2', 4, 'A legnagyobb érték', false),
('1bff4070-cda6-c1fd-40d8-a5da2bc8416a', '4101f08d-c770-9a55-be6c-da11cb12e275', 1, '90°', true),
('466cdb87-4469-9bbe-8213-d53a3ce5daed', '4101f08d-c770-9a55-be6c-da11cb12e275', 2, '25°', false),
('fd8e32a0-5d42-d26f-45ee-0e10f08e69bb', '4101f08d-c770-9a55-be6c-da11cb12e275', 3, '180°', false),
('e006360b-7d22-66ab-ee1d-02ad0bd35128', '4101f08d-c770-9a55-be6c-da11cb12e275', 4, '45°', false),
('d659d36a-f6e6-ac2e-6b32-d454d7d43b0d', '73e94b0b-4ad5-287b-4061-c7ceef9f223b', 1, 'Az adatok százalékos megoszlását ábrázoló kör', false),
('c29c77c0-b4db-9220-d2ee-3ad729e18021', '73e94b0b-4ad5-287b-4061-c7ceef9f223b', 2, 'Osztályközökbe sorolt adatok gyakoriságát oszlopokkal ábrázoló diagram', true),
('88a8543e-ef43-0d00-223a-9fc7270f83b0', '73e94b0b-4ad5-287b-4061-c7ceef9f223b', 3, 'Az adatok sorrendjét mutató vonaldiagram', false),
('70bff72c-ce95-8b51-f187-aa0a6d895929', '73e94b0b-4ad5-287b-4061-c7ceef9f223b', 4, 'Az átlagot ábrázoló pontdiagram', false),
('8de29012-4e1c-5a84-d1d7-c46dfa8dc07a', '7bd5b038-7f21-e195-0aa2-005748628c01', 1, 'Az adatok időbeli változását szemléltető diagram', false),
('e0e1aabf-a188-5e68-93e2-8a83a6e952f6', '7bd5b038-7f21-e195-0aa2-005748628c01', 2, 'Az ötszám-összefoglalót (minimum, Q₁, medián, Q₃, maximum) szemléltető diagram', true),
('d7fb5a1e-8579-a8d5-0f83-5fa2789e4de4', '7bd5b038-7f21-e195-0aa2-005748628c01', 3, 'Az átlagot és a szórást szemléltető oszlopdiagram', false),
('66a9bdf9-7c82-0c54-fc4b-f7583417a97e', '7bd5b038-7f21-e195-0aa2-005748628c01', 4, 'A relatív gyakoriságok körcikk diagramja', false),
('63f7018c-d572-9f88-3b5e-91a6caec4967', '2580bae8-a488-d35e-9e32-7be72d51596b', 1, '√((a² + b²) / 2)', false),
('447d4e4e-7f18-ebfb-922f-4c9e70aee5c9', '2580bae8-a488-d35e-9e32-7be72d51596b', 2, '√(a · b)', true),
('a389fa38-dae3-a8fb-4538-bd9c7e46a600', '2580bae8-a488-d35e-9e32-7be72d51596b', 3, '(a + b) / 2', false),
('9e758017-25b3-ccb4-b83e-d43578890ba1', '2580bae8-a488-d35e-9e32-7be72d51596b', 4, '2ab / (a + b)', false),
('e2b6125c-408b-fb38-9326-37c7e3ab41d0', '3f66899f-8b47-b991-0f84-62fc3fa4a42d', 1, 'Számtani 5, mértani 3,2, harmonikus 4', false),
('a3867227-e065-ed1c-43e1-06bf17329239', '3f66899f-8b47-b991-0f84-62fc3fa4a42d', 2, 'Számtani 3,2, mértani 4, harmonikus 5', false),
('a38831d9-3de2-cd63-f7b1-5f1da83478f7', '3f66899f-8b47-b991-0f84-62fc3fa4a42d', 3, 'Számtani 5, mértani 4, harmonikus 3,2', true),
('4e89ae64-fd64-79a4-dae9-7ef2b954aafa', '3f66899f-8b47-b991-0f84-62fc3fa4a42d', 4, 'Számtani 4, mértani 5, harmonikus 3,2', false),
('bb37eb4a-53a1-4b59-2d8b-dde4f5e03a9d', 'fe2035c3-f334-e133-9fa4-7d735e27b8a0', 1, 'G ≤ H ≤ A', false),
('3907dc4e-0e5c-aff2-6c44-f61a20be0e46', 'fe2035c3-f334-e133-9fa4-7d735e27b8a0', 2, 'G ≤ A ≤ H', false),
('e9ab20bb-ef96-58fb-be23-457338ab7a05', 'fe2035c3-f334-e133-9fa4-7d735e27b8a0', 3, 'H ≤ G ≤ A', true),
('2228ce9d-f4b7-28a2-132c-a6cf6d7d8ba2', 'fe2035c3-f334-e133-9fa4-7d735e27b8a0', 4, 'A ≤ G ≤ H', false),
('3231d4d7-6710-3ffe-3a87-5fe88f5c6801', 'd4989b78-7e19-aad8-ddee-d7dd76d44a1d', 1, 'Az eloszlás ábrázolása', false),
('c446ccc6-bb8f-3cfb-e2f5-33768eb8e798', 'd4989b78-7e19-aad8-ddee-d7dd76d44a1d', 2, 'Egy sokaság egy részének kiválasztása a sokaság tulajdonságainak vizsgálatára', true),
('c1b3e3c7-920c-c05c-a293-162e124f3e1a', 'd4989b78-7e19-aad8-ddee-d7dd76d44a1d', 3, 'Az adatok sorba rendezése', false),
('a157d3d3-3bcd-b126-7d57-59990c6cdfec', 'd4989b78-7e19-aad8-ddee-d7dd76d44a1d', 4, 'Az átlag kiszámítása', false),
('0a7bcaba-8f7a-e5c1-ee3f-06fb2ea33194', '5dfe605c-62d8-7c37-772a-b53843122e8e', 1, 'Két mennyiség közötti együttmozgás mértéke', true),
('5aff9ad3-5ece-b8ef-8174-6d0f6e3711e7', '5dfe605c-62d8-7c37-772a-b53843122e8e', 2, 'Az adatsor átlaga', false),
('20530caf-12e5-ba16-11fe-f3eaf9b1bd47', '5dfe605c-62d8-7c37-772a-b53843122e8e', 3, 'Az adatsor mediánja', false),
('f53a02d6-db9e-89a9-9efc-6980e196cf80', '5dfe605c-62d8-7c37-772a-b53843122e8e', 4, 'Két mennyiség hányadosa', false),
('8d601ee3-f20b-d573-d370-306544699913', '1d748762-b245-e8e9-e9d1-c23105498eb1', 1, 'Az adatok gyakorisági táblázatát', false),
('856806e7-2851-d850-ec90-223587ee8967', '1d748762-b245-e8e9-e9d1-c23105498eb1', 2, 'Az adatok szórásának kiszámítását', false),
('9b586ab2-5f1b-fed4-a031-d1007ef79643', '1d748762-b245-e8e9-e9d1-c23105498eb1', 3, 'Adatpontokra legjobban illeszkedő egyenes keresését (legkisebb négyzetek módszere)', true),
('36c0866e-ca9f-5eb7-fcd7-4a6347bfcef8', '1d748762-b245-e8e9-e9d1-c23105498eb1', 4, 'Két adatsor átlagának kiszámítását', false),
('e209a3ec-fa11-fac0-a8e5-c86130eb707d', '71475020-d756-0924-d61d-d6d416045993', 1, '(−∞; ∞)', false),
('d08bd33a-0547-ec60-0061-f391ac5312e7', '71475020-d756-0924-d61d-d6d416045993', 2, '[−1; 1]', true),
('bbc177ef-1691-d7ac-9e97-e64d15ca58ea', '71475020-d756-0924-d61d-d6d416045993', 3, '[0; 1]', false),
('93ff7bc6-32e8-43eb-55b5-4f1bb386c5a0', '71475020-d756-0924-d61d-d6d416045993', 4, '[0; ∞)', false),
('50ff88ba-98c6-98f6-47ec-9d1e30c08e58', 'e54b5719-4608-c322-8ff0-dcc7b8c2c4f1', 1, '3-szorosára nő', false),
('b1e82ecb-7c21-5b00-fc78-3534a28d71a5', 'e54b5719-4608-c322-8ff0-dcc7b8c2c4f1', 2, '3-mal csökken', false),
('cac9e4d4-8915-1108-e37a-c593e72e8c98', 'e54b5719-4608-c322-8ff0-dcc7b8c2c4f1', 3, '3-mal nő', true),
('67f13258-91dd-2f92-1071-1f7d6b8feca9', 'e54b5719-4608-c322-8ff0-dcc7b8c2c4f1', 4, 'Nem változik', false),
('bbaf28ab-6a2f-12ee-f559-6b5a3da72c27', '2016e701-86e5-c97f-4f94-f168d8b1a18f', 1, '3-mal csökken', false),
('06d542b6-b757-4905-013d-a4e47d8929d8', '2016e701-86e5-c97f-4f94-f168d8b1a18f', 2, 'Nem változik', true),
('2229f064-1dbe-283a-d30a-11641178f777', '2016e701-86e5-c97f-4f94-f168d8b1a18f', 3, '3-mal nő', false),
('d9beb08e-3cde-022c-dd08-91702acf439e', '2016e701-86e5-c97f-4f94-f168d8b1a18f', 4, '3-szorosára nő', false),
('edb936b5-b4d2-c4d1-d3c4-e1b3d9538e07', 'b5292789-8629-c908-ae8a-44db8d21c3b4', 1, '9-szeresére nő', false),
('2afa1a3b-f332-b0d1-247f-144d1355931f', 'b5292789-8629-c908-ae8a-44db8d21c3b4', 2, '3-mal nő', false),
('817ce4a1-86ad-b6c2-d6ef-1950ed973b36', 'b5292789-8629-c908-ae8a-44db8d21c3b4', 3, '3-szorosára nő', true),
('0176183c-a37c-e0cd-6fc2-ce58e0e45c92', 'b5292789-8629-c908-ae8a-44db8d21c3b4', 4, 'Nem változik', false),
('5db5b01e-90a6-3bf5-cd71-5f7e35a435bc', '195d709c-2c9e-e22d-2e7b-b48e7c8e257b', 1, '3,5', false),
('7bc15140-bf79-fa4d-6ee0-5947169b319c', '195d709c-2c9e-e22d-2e7b-b48e7c8e257b', 2, '3,6', false),
('17efd2b6-5ba0-4872-76ee-6ba440fbc1e3', '195d709c-2c9e-e22d-2e7b-b48e7c8e257b', 3, '3,0', false),
('f4a13827-fec7-8ef8-347d-aaeecbb1acca', '195d709c-2c9e-e22d-2e7b-b48e7c8e257b', 4, '3,4', true),
('789bdb11-2ae2-8dba-fc7c-9da974f801a2', 'ad3a1169-23ab-9a76-d0fa-69ae086b758f', 1, '5', false),
('35375d82-5bd9-bb52-a912-6cea37ba7b83', 'ad3a1169-23ab-9a76-d0fa-69ae086b758f', 2, '16', false),
('9aa7ef25-e9a2-78cc-c418-2ee941cc557c', 'ad3a1169-23ab-9a76-d0fa-69ae086b758f', 3, '4', true),
('9b3b9c94-9820-e6d1-3ad7-04fb1563c243', 'ad3a1169-23ab-9a76-d0fa-69ae086b758f', 4, '3', false),
('e7eab846-32b1-2817-af47-11b2585c27ec', '291946b3-6570-fcf6-af4e-92d1879a31d2', 1, '0 és 20 között', false),
('e2b27139-9341-5714-235c-48469bded664', '291946b3-6570-fcf6-af4e-92d1879a31d2', 2, '8 és 12 között', true),
('924e44d6-c882-a4bb-a139-0ed7ed5bcb5f', '291946b3-6570-fcf6-af4e-92d1879a31d2', 3, '6 és 14 között', false),
('a7db84cb-76d7-0b5f-1b05-c9a046ed4bdf', '291946b3-6570-fcf6-af4e-92d1879a31d2', 4, '10 és 12 között', false),
('d3445267-bc05-c405-a287-b4115695291b', 'bd6e74aa-5f47-51ec-d79e-b93568181b4a', 1, 'Átlag 3, medián 3', false),
('9d9bea27-713b-e576-a6f0-52fb1229b448', 'bd6e74aa-5f47-51ec-d79e-b93568181b4a', 2, 'Átlag 22, medián 3', true),
('47d59c80-43bf-d75a-73bc-cd493346c47a', 'bd6e74aa-5f47-51ec-d79e-b93568181b4a', 3, 'Átlag 3, medián 22', false),
('1048bbe4-d930-f96b-3adc-1c2c17c4ed4a', 'bd6e74aa-5f47-51ec-d79e-b93568181b4a', 4, 'Átlag 22, medián 22', false),
('86bb7305-63b9-111e-3c4a-68779a6e604c', '5c3b7520-6e8f-2231-c57a-12115d37571c', 1, 'A medián 0', false),
('9f813e3d-05d4-5e4f-00f5-6843be51d6df', '5c3b7520-6e8f-2231-c57a-12115d37571c', 2, 'Az adatok szimmetrikusak', false),
('49495251-f687-c30d-109e-637f0781072d', '5c3b7520-6e8f-2231-c57a-12115d37571c', 3, 'Minden adat egyenlő', true),
('109266d6-b9cc-73f6-395d-a481371aac81', '5c3b7520-6e8f-2231-c57a-12115d37571c', 4, 'Az átlag 0', false),
('7df2deb4-2695-1412-0851-7eb5a2a5dc5d', '132a8a48-0ea7-5ade-492d-a9bb00be1592', 1, '1', false),
('2a0a91ce-1136-c0bb-efa6-5a52ba4b56b9', '132a8a48-0ea7-5ade-492d-a9bb00be1592', 2, '√10', false),
('a99b9ee9-39b0-d522-47d0-04f4bd688896', '132a8a48-0ea7-5ade-492d-a9bb00be1592', 3, '√2', true),
('ba6e2296-79b9-6c19-19fe-4207a7989748', '132a8a48-0ea7-5ade-492d-a9bb00be1592', 4, '2', false),
('fd1345ef-4885-4976-b5f3-c8b08b082909', '19a76559-0121-ac36-b31a-0e58e9484bf7', 1, '3,8', true),
('2c66927f-e357-7f0b-34ac-1de426f22c85', '19a76559-0121-ac36-b31a-0e58e9484bf7', 2, '3,75', false),
('46e916eb-0cbb-88bd-ea58-599ab5a36b20', '19a76559-0121-ac36-b31a-0e58e9484bf7', 3, '3,9', false),
('809f70e1-0995-a09f-d47b-6e6c218672a9', '19a76559-0121-ac36-b31a-0e58e9484bf7', 4, '4,0', false),
('92321466-5eb1-a832-fd2a-622639b55204', '54c9dace-463f-fc5d-6f2e-6d7472c34f8a', 1, 'Átlag 25, szórás 6', true),
('347b6e10-f7e0-9f30-3a45-b5e61994f770', '54c9dace-463f-fc5d-6f2e-6d7472c34f8a', 2, 'Átlag 25, szórás 7', false),
('7ca5bf55-5cb0-0a75-a7fa-aa95f345f69f', '54c9dace-463f-fc5d-6f2e-6d7472c34f8a', 3, 'Átlag 24, szórás 6', false),
('6c5e83b5-0488-d02a-8f81-a03aa26dbdc2', '54c9dace-463f-fc5d-6f2e-6d7472c34f8a', 4, 'Átlag 25, szórás 3', false),
('c81616ae-1baf-76a4-2266-9eec60fd6993', '6003f1b8-6ae5-5f10-917c-35ae5430f247', 1, 'Folytonos adatok csoportosításánál az értékek egy intervalluma', true),
('d2c381bb-5e39-d838-9540-b4a3085c0b14', '6003f1b8-6ae5-5f10-917c-35ae5430f247', 2, 'Az átlag és a medián különbsége', false),
('52911500-50de-7685-b0b0-1659a099ab29', '6003f1b8-6ae5-5f10-917c-35ae5430f247', 3, 'A legnagyobb adat', false),
('bc66bff3-99e5-90f4-507a-7fb3c84fbe07', '6003f1b8-6ae5-5f10-917c-35ae5430f247', 4, 'Az adatok száma', false),
('d830e8cc-7f75-f9a7-68da-35d508213f00', '0fc1682c-d72c-ae3c-9a8e-963224264766', 1, 'A leggyakoribb osztályköz alsó határát vesszük', false),
('4db70ee4-6aea-2463-0bbb-93dca72e8415', '0fc1682c-d72c-ae3c-9a8e-963224264766', 2, 'Az osztályközepeket a gyakoriságokkal súlyozva átlagoljuk', true),
('5090fe25-1f5b-3e0b-7744-f69bb45cc4e6', '0fc1682c-d72c-ae3c-9a8e-963224264766', 3, 'A legnagyobb osztályköz közepét vesszük', false),
('d7108fcb-6078-3c6f-2ab4-25aad60ba01e', '0fc1682c-d72c-ae3c-9a8e-963224264766', 4, 'Az osztályhatárok átlagát vesszük', false),
('78118f54-1013-8f72-f296-c15c6d2b2cd1', '2bd2f41e-85ce-7f80-4587-ab2e42975477', 1, 'Átlag', false),
('f643beda-cb3b-7571-d9de-11bf8159acd8', '2bd2f41e-85ce-7f80-4587-ab2e42975477', 2, 'Szórás', false),
('f28b9597-0944-158c-35f7-2267a2fb6426', '2bd2f41e-85ce-7f80-4587-ab2e42975477', 3, 'Terjedelem', false),
('05daeddb-ff58-ee74-ab10-5edea6c3b483', '2bd2f41e-85ce-7f80-4587-ab2e42975477', 4, 'Medián', true),
('d51f1240-cfa8-67b0-55f2-eb5fd826dfe7', 'b99ace71-c03d-095a-50dc-e44931e55d02', 1, 'Az átlag és a szórás hányadosa', false),
('6cf669c7-b24e-18d1-6412-793358153ea4', 'b99ace71-c03d-095a-50dc-e44931e55d02', 2, 'Az adatok száma', false),
('b61a4679-b65f-9461-3898-58cd16045eff', 'b99ace71-c03d-095a-50dc-e44931e55d02', 3, 'Az adatok terjedelme', false),
('c61b4d83-8e49-26ff-0114-11dd8c58ec01', 'b99ace71-c03d-095a-50dc-e44931e55d02', 4, 'Az eloszlás jobbra vagy balra elnyúló farka', true),
('13766304-dad8-6290-b985-6304cbe138d1', '770caa67-83a0-2076-091a-a8549c237537', 1, 'módusz < medián < átlag', true),
('08725dd6-0ecb-dab4-8ebc-2b58eaf28664', '770caa67-83a0-2076-091a-a8549c237537', 2, 'átlag < medián < módusz', false),
('197f2ca3-51ae-9ddb-628c-8bf6d8414fd5', '770caa67-83a0-2076-091a-a8549c237537', 3, 'medián < módusz < átlag', false),
('af3facdd-407e-3d35-f0a6-69eb5a70dc47', '770caa67-83a0-2076-091a-a8549c237537', 4, 'módusz < átlag < medián', false),
('7978b9cd-c2a5-7d95-0d2f-f0d94d17c0c3', '9afd920e-2a6c-d283-b2ea-a0fcc3fb745e', 1, 'Minimum, Q₁, medián, Q₃, maximum', true),
('664047fa-9940-51d6-1c99-2e0d4b88a69f', '9afd920e-2a6c-d283-b2ea-a0fcc3fb745e', 2, 'Átlag, szórás, medián, módusz, terjedelem', false),
('faf83045-8b31-60cc-8dc5-5531cd0ff661', '9afd920e-2a6c-d283-b2ea-a0fcc3fb745e', 3, 'Az öt legnagyobb adat', false),
('e17ecee4-bce8-61f4-056e-c2c37b9d4712', '9afd920e-2a6c-d283-b2ea-a0fcc3fb745e', 4, 'Az első öt adat', false),
('71b474f7-0764-6eed-e5ae-bdeb043a4e7c', '81386601-8295-0090-5a09-3ef758574094', 1, 'Az, hogy a minta csak átlagos elemeket tartalmaz', false),
('f9a463d8-07bc-71e4-46c8-8e273bb8c6ad', '81386601-8295-0090-5a09-3ef758574094', 2, 'Az a tulajdonság, hogy a minta a sokaság összetételét jól tükrözi', true),
('09248f59-c519-7b83-4d14-3bdd63e9f17b', '81386601-8295-0090-5a09-3ef758574094', 3, 'Az, hogy a minta nagyobb 30 elemnél', false),
('f3e1b795-e86d-d476-fe8a-5937a0baa1c5', '81386601-8295-0090-5a09-3ef758574094', 4, 'Az, hogy a minta átlaga 0', false),
('66e20782-947e-6d47-c98c-d5da64753fa2', '322d6e8d-3f98-2884-4d46-30b6f165b034', 1, 'Az adatok időbeli átlagát', false),
('a95158f3-e100-e6a7-5d88-b38fc6c6a5a3', '322d6e8d-3f98-2884-4d46-30b6f165b034', 2, 'Két mennyiség összetartozó értékeit pontokként a síkon', true),
('e930cf67-402b-44a8-2ba4-ee231b7f028f', '322d6e8d-3f98-2884-4d46-30b6f165b034', 3, 'Egy mennyiség gyakoriságait oszlopokkal', false),
('972d6ce9-e9db-0875-1d68-e4736a6df235', '322d6e8d-3f98-2884-4d46-30b6f165b034', 4, 'Az adatok százalékos megoszlását körrel', false),
('131449e0-00a9-79af-82fa-b5cb5f31984a', '6253e232-c98d-5ac2-93a7-98edb098f365', 1, 'Erős negatív lineáris kapcsolat', true),
('ded04d18-4d86-ed6a-fc0f-5a322c2b075e', '6253e232-c98d-5ac2-93a7-98edb098f365', 2, 'Gyenge pozitív lineáris kapcsolat', false),
('31885235-5a1a-1932-0c1e-f118a19e699b', '6253e232-c98d-5ac2-93a7-98edb098f365', 3, 'Nincs kapcsolat', false),
('04619663-b84d-3094-1e03-e8ac9739b76e', '6253e232-c98d-5ac2-93a7-98edb098f365', 4, 'Az adatok 95%-a negatív', false),
('7fcde8fa-e424-8b61-c4d4-fe18bfa2faac', '30efc841-c5fc-1b55-1bd4-be848ec48eab', 1, 'Σ(xᵢ − x̄) = Σxᵢ − n · x̄ = n · x̄ − n · x̄ = 0', true),
('d79de48b-93b5-176b-74e7-d82e2bb35f98', '30efc841-c5fc-1b55-1bd4-be848ec48eab', 2, 'Σ(xᵢ − x̄) = Σxᵢ + n · x̄ = 2n · x̄', false),
('7a5610ac-8336-24d7-314b-6765839fd074', '30efc841-c5fc-1b55-1bd4-be848ec48eab', 3, 'Σ(xᵢ − x̄) = Σxᵢ² − x̄²', false),
('35cf62ab-2de9-1ddd-821e-62023f9a9cad', '30efc841-c5fc-1b55-1bd4-be848ec48eab', 4, 'Σ(xᵢ − x̄) = n · (xᵢ − x̄)', false),
('08f51ba9-9fa9-0ad3-32e9-b36bf452cf6d', '1b7cef33-075f-61af-0966-164f4a3dc8e3', 1, 'f(c) = Σ(xᵢ − c)² másodfokú c-ben, deriváltja −2Σ(xᵢ − c) = 0, ahonnan c = x̄', true),
('4d18b125-235f-9718-09a3-e101489abd9c', '1b7cef33-075f-61af-0966-164f4a3dc8e3', 2, 'f(c) = Σ(xᵢ − c) deriváltja 0 minden c-re', false),
('5ee50719-1d1d-edd9-417c-16125955d2e0', '1b7cef33-075f-61af-0966-164f4a3dc8e3', 3, 'f(c) = Σ|xᵢ − c| deriváltja 0, ahol c = x̄', false),
('43698586-73d8-bfc9-2e84-42b17fad5bed', '1b7cef33-075f-61af-0966-164f4a3dc8e3', 4, 'Az eltérések négyzetösszege c-től nem függ', false);
insert into public.oral_topics (slug, name, description, sort_order) values ('differencialszamitas', 'Differenciálszámítás', 'Határérték, folytonosság, derivált, deriválási szabályok, függvényvizsgálat, szélsőérték-feladatok.', 14)
on conflict (slug) do update set name = excluded.name, description = excluded.description, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'b030d129-c2bb-6747-9a44-4215adf9bb0a', id, 'fogalom', 'Mi a függvény határértéke az a pontban (A = lim f(x), ha x → a)?', null, 'A határérték nem függ attól, hogy f értelmezett-e a-ban.', 1 from public.oral_topics where slug = 'differencialszamitas'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '82d8287f-9ba7-5d06-7f44-581753046523', id, 'fogalom', 'Mikor folytonos az f függvény az a pontban?', null, 'A folytonos függvény grafikonja szaggatás nélkül rajzolható.', 2 from public.oral_topics where slug = 'differencialszamitas'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'aee33fcb-3b53-4d7f-1e95-5aeb1908e448', id, 'keplet', 'Mi a határértéke az (x² − 1) / (x − 1) törtnek, ha x → 1?', null, '(x − 1)(x + 1) / (x − 1) = x + 1 → 2, ha x ≠ 1.', 3 from public.oral_topics where slug = 'differencialszamitas'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'e2a6e47b-88ef-54a7-0ad2-8d64cea5f2f2', id, 'keplet', 'Mi a határértéke a sin x / x törtnek, ha x → 0?', null, 'Ez a nevezetes határérték, a szögfüggvények deriváltjának levezetésénél használjuk.', 4 from public.oral_topics where slug = 'differencialszamitas'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '7b3e225c-8361-f16a-576b-c8cd1cddb64f', id, 'keplet', 'Mi a határértéke az (eˣ − 1) / x törtnek, ha x → 0?', null, 'Az eˣ deriváltja x = 0-ban 1.', 5 from public.oral_topics where slug = 'differencialszamitas'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '54bdcf99-45af-1ff9-5fe2-41a582c390c6', id, 'keplet', 'Mi a határértéke az (1 − cos x) / x² törtnek, ha x → 0?', null, 'Az 1 − cos x = 2 sin²(x/2) átalakítással és sin(x/2) / (x/2) → 1 felhasználásával.', 6 from public.oral_topics where slug = 'differencialszamitas'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '50d6ec4a-ff3c-dbf7-e623-ef8c07c2a9bb', id, 'keplet', 'Mi a határértéke a (3x² + 2x) / (x² − 5), ha x → ∞?', null, 'A számlálót és a nevezőt x²-tel osztva (3 + 2/x) / (1 − 5/x²) → 3.', 7 from public.oral_topics where slug = 'differencialszamitas'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '3c5c45a3-a2fa-0c08-f318-8e79ecba8743', id, 'fogalom', 'Mi a differenciálhányados (derivált) definíciója az a pontban?', null, 'A különbségi hányados határértéke, ha létezik és véges.', 8 from public.oral_topics where slug = 'differencialszamitas'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '775e9d2c-07d6-c6c2-928c-02549154d8a5', id, 'fogalom', 'Mi a derivált geometriai jelentése?', null, 'Az érintő egyenlete y − f(a) = f′(a)(x − a).', 9 from public.oral_topics where slug = 'differencialszamitas'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '4ffa2de2-9983-8acb-e7bd-4f13ec785c12', id, 'tetel', 'Mi a viszony a folytonosság és a deriválhatóság között?', null, 'Például az |x| az origóban folytonos, de nem deriválható.', 10 from public.oral_topics where slug = 'differencialszamitas'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'efe312a9-da72-f7af-7a67-b3aa5b37713d', id, 'keplet', 'Mi az xⁿ függvény deriváltja?', null, 'A hatványfüggvény deriválási szabálya.', 11 from public.oral_topics where slug = 'differencialszamitas'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'bd0aad55-e274-1076-cd25-c3fe1abea9bc', id, 'keplet', 'Mi a √x függvény deriváltja (x > 0)?', null, '√x = x^(1/2), deriváltja (1/2) · x^(−1/2).', 12 from public.oral_topics where slug = 'differencialszamitas'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'd7f69e61-759e-27cb-bf00-86a2b18d897c', id, 'keplet', 'Mi az 1/x függvény deriváltja (x ≠ 0)?', null, '1/x = x⁻¹, deriváltja −x⁻² = −1/x².', 13 from public.oral_topics where slug = 'differencialszamitas'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '7a0c1b14-b758-e618-d2cb-facd99fead59', id, 'keplet', 'Mi a sin x deriváltja?', null, 'A szinusz deriváltja a koszinusz.', 14 from public.oral_topics where slug = 'differencialszamitas'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '75b5372e-a313-199a-d746-670e02f6fbef', id, 'keplet', 'Mi a cos x deriváltja?', null, 'A koszinusz deriváltja a szinusz ellentettje.', 15 from public.oral_topics where slug = 'differencialszamitas'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '7c65a6ed-4b15-6c5c-35e6-da8cea7b614c', id, 'keplet', 'Mi a tg x deriváltja?', null, 'A hányados-szabállyal: (cos² x + sin² x) / cos² x = 1 / cos² x.', 16 from public.oral_topics where slug = 'differencialszamitas'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '203870ee-b222-59f7-37fc-8a6d9e554328', id, 'keplet', 'Mi az eˣ deriváltja?', null, 'Az eˣ saját maga deriváltja.', 17 from public.oral_topics where slug = 'differencialszamitas'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'd487dec9-8f9e-df6d-d08c-eb95e0e69062', id, 'keplet', 'Mi az aˣ (a > 0) deriváltja?', null, 'Az aˣ = eˣ ln a összetett függvény deriváltja.', 18 from public.oral_topics where slug = 'differencialszamitas'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '32bb1992-6e70-4ec9-64bf-89482423a307', id, 'keplet', 'Mi az ln x deriváltja (x > 0)?', null, 'Az ln x az eˣ inverze.', 19 from public.oral_topics where slug = 'differencialszamitas'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'bc325207-a98c-b420-95cf-b8545ab2d18d', id, 'keplet', 'Mi a log_a x deriváltja?', null, 'A log_a x = ln x / ln a átalakításból.', 20 from public.oral_topics where slug = 'differencialszamitas'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'deeeefe0-df62-b29d-ce5c-33f19f05f2cb', id, 'keplet', 'Mi a konstans függvény deriváltja?', null, 'A konstans függvény grafikonja vízszintes egyenes, meredeksége 0.', 21 from public.oral_topics where slug = 'differencialszamitas'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'cbb12367-1f3f-649d-bfdb-a9a1d3f9b2b7', id, 'tetel', 'Mi az összeg és a konstansszoros deriválási szabálya?', null, 'A deriválás lineáris művelet.', 22 from public.oral_topics where slug = 'differencialszamitas'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'bd735a28-0bd0-71ed-59ba-86d2b431d5bc', id, 'tetel', 'Mi a szorzat deriválási szabálya?', null, 'Például (x² · sin x)′ = 2x sin x + x² cos x.', 23 from public.oral_topics where slug = 'differencialszamitas'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '48df137c-f845-f72c-0dfb-7ab5253167ad', id, 'tetel', 'Mi a hányados deriválási szabálya (g ≠ 0)?', null, 'A számlálóban a sorrend számít: a számláló deriváltja szorozva a nevezővel, mínusz a számláló szorozva a nevező deriváltjával.', 24 from public.oral_topics where slug = 'differencialszamitas'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '5e7befdb-afa9-2bcb-0772-e047a19bf1b9', id, 'tetel', 'Mi az összetett függvény deriválási szabálya?', null, 'A külső függvény deriváltját a belső helyen vesszük, és szorozzuk a belső deriváltjával.', 25 from public.oral_topics where slug = 'differencialszamitas'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '864acdad-6d22-637c-8ffd-ebee9fa4a0e0', id, 'keplet', 'Mi az f(x) = sin(x²) deriváltja?', null, 'A láncszabály szerint a külső függvény deriváltja cos(x²), a belsőé 2x.', 26 from public.oral_topics where slug = 'differencialszamitas'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '51aed041-427b-6078-af0c-62bf737942c9', id, 'keplet', 'Mi az f(x) = x² · sin x deriváltja?', null, 'Szorzat deriválási szabálya.', 27 from public.oral_topics where slug = 'differencialszamitas'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '813e5ad8-576b-485c-5380-9c9ebbb80fff', id, 'keplet', 'Mi az f(x) = sin x / x deriváltja?', null, 'Hányados deriválási szabálya.', 28 from public.oral_topics where slug = 'differencialszamitas'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '09b42afb-b1b5-4ad1-10b2-9d252fd1b6ed', id, 'keplet', 'Mi az y = x² görbe érintőjének egyenlete az x = 3 pontban?', null, 'f′(3) = 6, f(3) = 9, y − 9 = 6(x − 3).', 29 from public.oral_topics where slug = 'differencialszamitas'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '8783ee06-2980-b548-9916-e7011880f8d3', id, 'tetel', 'Mi igaz, ha f′(x) > 0 egy intervallumon?', null, 'A derivált előjele adja a monotonitást.', 30 from public.oral_topics where slug = 'differencialszamitas'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'bcfd5c90-1ef4-8d26-1b07-2b6a800d493d', id, 'tetel', 'Mi a lokális szélsőérték létezésének szükséges feltétele (differenciálható függvényre)?', null, 'Ha f differenciálható a-ban, és ott lokális szélsőértéke van, akkor f′(a) = 0 (Fermat-tétel).', 31 from public.oral_topics where slug = 'differencialszamitas'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'e8bc9477-0837-276a-5d61-23be2c9091ce', id, 'tetel', 'Mikor van lokális minimum f′(a) = 0 esetén?', null, 'A második derivált pozitív előjele konvex függvényre utal, ahol a minimum létezik.', 32 from public.oral_topics where slug = 'differencialszamitas'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '6233b94b-7b36-45d0-3878-8cf4f1c78025', id, 'tetel', 'Mikor van lokális maximum f′(a) = 0 esetén?', null, 'A második derivált negatív előjele konkáv függvényre utal.', 33 from public.oral_topics where slug = 'differencialszamitas'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '7da43538-71ba-7189-889a-16a9cf5b329a', id, 'fogalom', 'Mikor konvex egy kétszer differenciálható függvény egy intervallumon?', null, 'A konvex függvény grafikonja az érintői felett van.', 34 from public.oral_topics where slug = 'differencialszamitas'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '0e06f600-5019-28d2-9f57-fb8e7ae62a14', id, 'fogalom', 'Mi az inflexiós pont?', null, 'Az inflexiós pontnál f″ előjelet vált.', 35 from public.oral_topics where slug = 'differencialszamitas'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'c5a5e739-deaf-44b0-0e62-99a04e5ad1d7', id, 'keplet', 'Hol van az f(x) = x³ − 3x függvény lokális minimuma és mekkora az értéke?', null, 'f′(x) = 3x² − 3 = 0, x = ±1. f″(1) = 6 > 0, tehát x = 1 minimum, f(1) = −2.', 36 from public.oral_topics where slug = 'differencialszamitas'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '5ff98af2-b316-9615-e738-07f97ae746c5', id, 'keplet', 'Egy 20 méter hosszú kerítéssel egy téglalap alakú területet kerítünk be, az egyik oldalát fal határolja (nincs kerítés). Mekkora a maximális terület?', null, 'Az oldalak x és 20 − 2x. T = x(20 − 2x) maximuma x = 5-nél 50.', 37 from public.oral_topics where slug = 'differencialszamitas'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '3ae44cc2-64b5-12c9-38a6-2ec1dd9e187d', id, 'keplet', 'Egy téglalap kerülete 20 cm. Mekkora lehet a maximális területe?', null, 'Az oldalak x és 10 − x, T = x(10 − x), maximuma x = 5-nél 25, ez a négyzet.', 38 from public.oral_topics where slug = 'differencialszamitas'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '0b401cc2-553c-9d25-8770-d039ea324c24', id, 'tetel', 'Mit mond ki a Rolle-tétel?', null, 'A grafikon valahol vízszintes érintőjű.', 39 from public.oral_topics where slug = 'differencialszamitas'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '66edc5eb-8dbc-22ce-aa2d-5af91d19bc40', id, 'tetel', 'Mit mond ki a Lagrange-féle középértéktétel?', null, 'A húr meredeksége megegyezik valahol az érintő meredekségével.', 40 from public.oral_topics where slug = 'differencialszamitas'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '5d6b0883-3d19-7679-1ece-8115e49f80d0', id, 'bizonyitas', 'Hogyan bizonyítható az xⁿ deriváltja pozitív egész n-re a definícióból?', null, 'Az xⁿ − aⁿ = (x − a)(xⁿ⁻¹ + xⁿ⁻²a + … + aⁿ⁻¹) szorzattá alakításból.', 41 from public.oral_topics where slug = 'differencialszamitas'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'ac41251c-63ce-38cc-300d-b0d348634e32', id, 'bizonyitas', 'Hogyan bizonyítható a szorzat deriválási szabálya?', null, 'A közbeeső f(x)g(a) tag hozzáadásával és kivonásával jutunk a két különbségi hányadoshoz, és f folytonossága miatt f(x) → f(a).', 42 from public.oral_topics where slug = 'differencialszamitas'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'e7317eac-fbdb-1243-4533-4fdecfbcfa44', id, 'bizonyitas', 'Hogyan bizonyítható a sin x deriváltja?', null, 'A szinusz összegzési képletét, valamint (cos h − 1)/h → 0 és sin h / h → 1 határértékeket használjuk.', 43 from public.oral_topics where slug = 'differencialszamitas'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '12242918-a443-6af5-83bb-ff95ebaea5e1', id, 'keplet', 'Mi az f(x) = eˣ · x deriváltja?', null, 'Szorzat deriválási szabálya: eˣ · x + eˣ · 1.', 44 from public.oral_topics where slug = 'differencialszamitas'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'b99f1b83-64b2-1f86-8593-af0ba7f09a86', id, 'keplet', 'Mi az f(x) = ln(x²) deriváltja (x ≠ 0)?', null, 'A láncszabály: (1 / x²) · 2x = 2 / x.', 45 from public.oral_topics where slug = 'differencialszamitas'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '1c130ca9-6748-1bb4-2305-b7744e6e7a22', id, 'keplet', 'Mi az f(x) = (x² + 1)³ deriváltja?', null, 'Láncszabály: 3(x² + 1)² · 2x.', 46 from public.oral_topics where slug = 'differencialszamitas'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '82f944f7-506d-ca21-4562-e90b816c3811', id, 'keplet', 'Mi az f(x) = x⁴ − 2x² deriváltja?', null, 'Tagonkénti deriválás.', 47 from public.oral_topics where slug = 'differencialszamitas'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '0a451eac-4da5-3a40-cf16-84287f22f0f7', id, 'keplet', 'Mi az f(x) = 3x² − 5x + 1 derivált értéke x = 2-ben?', null, 'f′(x) = 6x − 5, f′(2) = 7.', 48 from public.oral_topics where slug = 'differencialszamitas'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'f27e1b0a-9350-d3d8-b4cd-7435e696c85a', id, 'keplet', 'Mi az f(x) = 1/x² deriváltja?', null, 'f(x) = x⁻², f′ = −2x⁻³.', 49 from public.oral_topics where slug = 'differencialszamitas'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'be471769-38ae-2b76-207b-a743eefd0ad5', id, 'keplet', 'Mi az f(x) = eˣ · sin x deriváltja?', null, 'Szorzat deriválási szabálya.', 50 from public.oral_topics where slug = 'differencialszamitas'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '4e439116-f517-2e46-ac99-29cd61fff2cd', id, 'keplet', 'Mi az f(x) = ln(sin x) deriváltja?', null, 'Láncszabály: (1 / sin x) · cos x.', 51 from public.oral_topics where slug = 'differencialszamitas'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '1fcfddbd-6d8b-1a13-c4b9-20ca12915797', id, 'keplet', 'Mi az f(x) = x / (x + 1) deriváltja?', null, 'Hányados: ((x + 1) − x) / (x + 1)².', 52 from public.oral_topics where slug = 'differencialszamitas'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '27653369-3386-3aa0-ac49-00dacba7594c', id, 'keplet', 'Mi az f(x) = x³ − 6x² + 9x függvény lokális maximumhelye?', null, 'f′ = 3(x − 1)(x − 3), előjelváltás pozitívról negatívra x = 1-nél.', 53 from public.oral_topics where slug = 'differencialszamitas'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'a5fa9394-97d4-e2b8-1fc8-c1c62348ec0c', id, 'keplet', 'Mi az f(x) = x² · eˣ függvény monoton csökkenő szakasza?', null, 'f′ = eˣ(x² + 2x) = eˣ · x(x + 2), negatív, ha −2 < x < 0.', 54 from public.oral_topics where slug = 'differencialszamitas'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '360952ac-4f7f-2adf-0fa0-2d412db2629d', id, 'keplet', 'Hol van az f(x) = x³ függvény inflexiós pontja?', null, 'f″ = 6x előjelet vált 0-nál.', 55 from public.oral_topics where slug = 'differencialszamitas'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'a6ba09b7-9bd3-6937-ea1c-a4ca774d5e2b', id, 'keplet', 'Mi az y = x³ görbe érintőjének meredeksége az x = 2 pontban?', null, 'f′(x) = 3x², f′(2) = 12.', 56 from public.oral_topics where slug = 'differencialszamitas'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'f9b46a99-d65e-ec3c-8ab3-4d8a03056d61', id, 'keplet', 'Mi az y = ln x görbe érintője az (1; 0) pontban?', null, 'f′(1) = 1, y − 0 = 1 · (x − 1).', 57 from public.oral_topics where slug = 'differencialszamitas'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '747dbc9b-df4d-bdbd-429e-0c3b1d8f00d8', id, 'keplet', 'Egy téglalap területe 36 cm². Mekkora lehet a legkisebb kerülete?', null, 'K = 2(x + 36/x), minimuma x = 6-nál, K = 24 (négyzet).', 58 from public.oral_topics where slug = 'differencialszamitas'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'cf4b0c59-2f66-618f-9ed7-de3b0cc36cef', id, 'keplet', 'Mi a határértéke az (x² − 4) / (x − 2) törtnek, ha x → 2?', null, '(x − 2)(x + 2) / (x − 2) = x + 2 → 4.', 59 from public.oral_topics where slug = 'differencialszamitas'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'd7ea2bee-2652-6481-fadd-30b1eb0b50ac', id, 'keplet', 'Mi a határértéke az x · sin(1/x) kifejezésnek, ha x → 0?', null, '|x sin(1/x)| ≤ |x| → 0 (közrefogási elv).', 60 from public.oral_topics where slug = 'differencialszamitas'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '167cd6c1-451e-b9de-17af-1d1384513207', id, 'keplet', 'Mi a határértéke a tg x / x kifejezésnek, ha x → 0?', null, 'tg x / x = (sin x / x) · (1 / cos x) → 1.', 61 from public.oral_topics where slug = 'differencialszamitas'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'bf9d3f00-bab7-b307-87ac-1094e94bf1e9', id, 'tetel', 'Mit mond ki a közrefogási elv?', null, 'Segítségével olyan határértékeket számolunk, amelyek közvetlenül nem adódnak.', 62 from public.oral_topics where slug = 'differencialszamitas'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '58491afe-36ca-fcd8-3dc1-d239831c7428', id, 'tetel', 'Mit mond ki a L''Hospital-szabály (0/0 típusnál)?', null, 'Csak megfelelő feltételek mellett, 0/0 vagy ∞/∞ típusnál alkalmazható.', 63 from public.oral_topics where slug = 'differencialszamitas'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'd63c3df4-bf5e-56b3-7a36-6a3a7c3435f8', id, 'bizonyitas', 'Hogyan bizonyítható, hogy ha f deriválható a-ban, akkor folytonos is a-ban?', null, 'A különbségi hányados véges határértékű, a másik tényező 0-hoz tart.', 64 from public.oral_topics where slug = 'differencialszamitas'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'adce8c20-6a00-84b1-e1ce-a442b5d470a3', id, 'bizonyitas', 'Hogyan bizonyítható a hányados deriválási szabálya a szorzat szabályából?', null, 'A reciprok deriváltja a láncszabályból vagy a definícióból adódik.', 65 from public.oral_topics where slug = 'differencialszamitas'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '5cf727e7-ed97-3b24-9286-cf554c4cf5c8', id, 'bizonyitas', 'Hogyan bizonyítható, hogy a (c · f)′ = c · f′?', null, 'A határérték a konstansszorzóval felcserélhető.', 66 from public.oral_topics where slug = 'differencialszamitas'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
delete from public.oral_question_options where question_id in ('b030d129-c2bb-6747-9a44-4215adf9bb0a','82d8287f-9ba7-5d06-7f44-581753046523','aee33fcb-3b53-4d7f-1e95-5aeb1908e448','e2a6e47b-88ef-54a7-0ad2-8d64cea5f2f2','7b3e225c-8361-f16a-576b-c8cd1cddb64f','54bdcf99-45af-1ff9-5fe2-41a582c390c6','50d6ec4a-ff3c-dbf7-e623-ef8c07c2a9bb','3c5c45a3-a2fa-0c08-f318-8e79ecba8743','775e9d2c-07d6-c6c2-928c-02549154d8a5','4ffa2de2-9983-8acb-e7bd-4f13ec785c12','efe312a9-da72-f7af-7a67-b3aa5b37713d','bd0aad55-e274-1076-cd25-c3fe1abea9bc','d7f69e61-759e-27cb-bf00-86a2b18d897c','7a0c1b14-b758-e618-d2cb-facd99fead59','75b5372e-a313-199a-d746-670e02f6fbef','7c65a6ed-4b15-6c5c-35e6-da8cea7b614c','203870ee-b222-59f7-37fc-8a6d9e554328','d487dec9-8f9e-df6d-d08c-eb95e0e69062','32bb1992-6e70-4ec9-64bf-89482423a307','bc325207-a98c-b420-95cf-b8545ab2d18d','deeeefe0-df62-b29d-ce5c-33f19f05f2cb','cbb12367-1f3f-649d-bfdb-a9a1d3f9b2b7','bd735a28-0bd0-71ed-59ba-86d2b431d5bc','48df137c-f845-f72c-0dfb-7ab5253167ad','5e7befdb-afa9-2bcb-0772-e047a19bf1b9','864acdad-6d22-637c-8ffd-ebee9fa4a0e0','51aed041-427b-6078-af0c-62bf737942c9','813e5ad8-576b-485c-5380-9c9ebbb80fff','09b42afb-b1b5-4ad1-10b2-9d252fd1b6ed','8783ee06-2980-b548-9916-e7011880f8d3','bcfd5c90-1ef4-8d26-1b07-2b6a800d493d','e8bc9477-0837-276a-5d61-23be2c9091ce','6233b94b-7b36-45d0-3878-8cf4f1c78025','7da43538-71ba-7189-889a-16a9cf5b329a','0e06f600-5019-28d2-9f57-fb8e7ae62a14','c5a5e739-deaf-44b0-0e62-99a04e5ad1d7','5ff98af2-b316-9615-e738-07f97ae746c5','3ae44cc2-64b5-12c9-38a6-2ec1dd9e187d','0b401cc2-553c-9d25-8770-d039ea324c24','66edc5eb-8dbc-22ce-aa2d-5af91d19bc40','5d6b0883-3d19-7679-1ece-8115e49f80d0','ac41251c-63ce-38cc-300d-b0d348634e32','e7317eac-fbdb-1243-4533-4fdecfbcfa44','12242918-a443-6af5-83bb-ff95ebaea5e1','b99f1b83-64b2-1f86-8593-af0ba7f09a86','1c130ca9-6748-1bb4-2305-b7744e6e7a22','82f944f7-506d-ca21-4562-e90b816c3811','0a451eac-4da5-3a40-cf16-84287f22f0f7','f27e1b0a-9350-d3d8-b4cd-7435e696c85a','be471769-38ae-2b76-207b-a743eefd0ad5','4e439116-f517-2e46-ac99-29cd61fff2cd','1fcfddbd-6d8b-1a13-c4b9-20ca12915797','27653369-3386-3aa0-ac49-00dacba7594c','a5fa9394-97d4-e2b8-1fc8-c1c62348ec0c','360952ac-4f7f-2adf-0fa0-2d412db2629d','a6ba09b7-9bd3-6937-ea1c-a4ca774d5e2b','f9b46a99-d65e-ec3c-8ab3-4d8a03056d61','747dbc9b-df4d-bdbd-429e-0c3b1d8f00d8','cf4b0c59-2f66-618f-9ed7-de3b0cc36cef','d7ea2bee-2652-6481-fadd-30b1eb0b50ac','167cd6c1-451e-b9de-17af-1d1384513207','bf9d3f00-bab7-b307-87ac-1094e94bf1e9','58491afe-36ca-fcd8-3dc1-d239831c7428','d63c3df4-bf5e-56b3-7a36-6a3a7c3435f8','adce8c20-6a00-84b1-e1ce-a442b5d470a3','5cf727e7-ed97-3b24-9286-cf554c4cf5c8');
insert into public.oral_question_options (id, question_id, position, text, is_correct) values
('d8a1532a-c889-d4fc-9fa5-bf1a4162d480', 'b030d129-c2bb-6747-9a44-4215adf9bb0a', 1, 'Az f legnagyobb értéke az a körül', false),
('da362b1c-7e76-f74d-170a-facb873a9097', 'b030d129-c2bb-6747-9a44-4215adf9bb0a', 2, 'Bármely ε > 0-hoz van olyan δ > 0, hogy 0 < |x − a| < δ esetén |f(x) − A| < ε', true),
('89696cd0-9bb5-696b-73dc-d43a194e8fd1', 'b030d129-c2bb-6747-9a44-4215adf9bb0a', 3, 'Bármely δ > 0-hoz van olyan ε > 0, hogy |x − a| < δ esetén |f(x) − A| > ε', false),
('07ad3b2a-a28e-b1ec-5992-d1da6f05de56', 'b030d129-c2bb-6747-9a44-4215adf9bb0a', 4, 'f(a) értéke', false),
('dd71c767-dc66-7ef1-63b9-583c30316705', '82d8287f-9ba7-5d06-7f44-581753046523', 1, 'Ha f értelmezett a-ban, létezik a határértéke, és lim f(x) = f(a)', true),
('0cf463f1-644a-b6bb-2aab-235e3489ee7a', '82d8287f-9ba7-5d06-7f44-581753046523', 2, 'Ha f értelmezett a-ban', false),
('f007d0fa-a78a-cf63-0f45-12975f6c151c', '82d8287f-9ba7-5d06-7f44-581753046523', 3, 'Ha f(a) = 0', false),
('397f8955-24d7-0e77-b958-721186fcf369', '82d8287f-9ba7-5d06-7f44-581753046523', 4, 'Ha f deriválható a-ban, és a derivált nulla', false),
('1bba189f-7f40-9af1-a4ed-d4ef9ae02e24', 'aee33fcb-3b53-4d7f-1e95-5aeb1908e448', 1, '0', false),
('f19e9d05-299e-bb25-c76e-7f9a0da9e276', 'aee33fcb-3b53-4d7f-1e95-5aeb1908e448', 2, '1', false),
('92dce6ce-d8b7-7db5-f47b-dc1e1505c255', 'aee33fcb-3b53-4d7f-1e95-5aeb1908e448', 3, 'Nem létezik', false),
('ee7176f8-0410-f328-d73e-bc9c0b772e3d', 'aee33fcb-3b53-4d7f-1e95-5aeb1908e448', 4, '2', true),
('9a3a5cc6-0e1b-ab24-b58c-5ac3c7d5e02c', 'e2a6e47b-88ef-54a7-0ad2-8d64cea5f2f2', 1, '1', true),
('c1645179-e9c0-d1f3-ac24-f5bd29520967', 'e2a6e47b-88ef-54a7-0ad2-8d64cea5f2f2', 2, '0', false),
('15dfc057-cf58-79fc-2785-5810ab31ef2f', 'e2a6e47b-88ef-54a7-0ad2-8d64cea5f2f2', 3, '∞', false),
('c4bc06a3-2215-2e55-024a-cd5233f9ac39', 'e2a6e47b-88ef-54a7-0ad2-8d64cea5f2f2', 4, 'Nem létezik', false),
('875aed29-8cd3-f2ea-3ed1-b010b8c5b774', '7b3e225c-8361-f16a-576b-c8cd1cddb64f', 1, '∞', false),
('55be2568-a2ce-c25c-0715-7f210a40506d', '7b3e225c-8361-f16a-576b-c8cd1cddb64f', 2, '1', true),
('3ab6e3d7-0e51-2ac3-10e9-d18e733a8a9d', '7b3e225c-8361-f16a-576b-c8cd1cddb64f', 3, '0', false),
('ea33c41b-908d-6bcf-0d8f-f975a4de15e6', '7b3e225c-8361-f16a-576b-c8cd1cddb64f', 4, 'e', false),
('f645d3e3-3862-081f-4c33-dd57f8b13745', '54bdcf99-45af-1ff9-5fe2-41a582c390c6', 1, '1/2', true),
('b13e7a90-e8a9-a296-c110-922a838df73c', '54bdcf99-45af-1ff9-5fe2-41a582c390c6', 2, '0', false),
('c96be789-4310-9550-0fa2-13a8fdfd25d5', '54bdcf99-45af-1ff9-5fe2-41a582c390c6', 3, '1', false),
('98ef5fee-5131-37a1-4751-cf91b9d272d0', '54bdcf99-45af-1ff9-5fe2-41a582c390c6', 4, '2', false),
('4ef919be-9a0b-0e68-3e74-f57b79dca7c0', '50d6ec4a-ff3c-dbf7-e623-ef8c07c2a9bb', 1, '∞', false),
('b58da874-c5b6-6e08-4b7e-f8383b004858', '50d6ec4a-ff3c-dbf7-e623-ef8c07c2a9bb', 2, '2', false),
('1ede3ae8-5444-ef95-bd9e-9d7e4969724a', '50d6ec4a-ff3c-dbf7-e623-ef8c07c2a9bb', 3, '3', true),
('d4e64771-5f80-9c53-c664-79feece44f82', '50d6ec4a-ff3c-dbf7-e623-ef8c07c2a9bb', 4, '0', false),
('38cc3b1e-746f-3ae2-0792-9d5be4ad37ba', '3c5c45a3-a2fa-0c08-f318-8e79ecba8743', 1, 'f′(a) = lim (f(x) − f(a)) / (x − a), ha x → a', true),
('c657bd45-f4c6-e6dc-4590-6bfeb5dcb159', '3c5c45a3-a2fa-0c08-f318-8e79ecba8743', 2, 'f′(a) = f(a) / a', false),
('785d9550-19e9-5f1a-5b1e-cdc7bf01984a', '3c5c45a3-a2fa-0c08-f318-8e79ecba8743', 3, 'f′(a) = lim (f(x) + f(a)) / (x − a), ha x → a', false),
('7efc92f0-20cd-43ab-a536-556636ede424', '3c5c45a3-a2fa-0c08-f318-8e79ecba8743', 4, 'f′(a) = lim (f(x) − f(a)) · (x − a), ha x → a', false),
('76e3bad8-ac2d-da6f-0030-f5ccbea64b3b', '775e9d2c-07d6-c6c2-928c-02549154d8a5', 1, 'A függvény legnagyobb értéke', false),
('18358202-6b49-8734-e67b-2ba464795f04', '775e9d2c-07d6-c6c2-928c-02549154d8a5', 2, 'A függvény zérushelye', false),
('24ab3f5b-e38a-d571-6427-61b7993ead46', '775e9d2c-07d6-c6c2-928c-02549154d8a5', 3, 'A függvény grafikonjához az adott pontban húzott érintő meredeksége', true),
('98a8c6f0-24e2-8d28-311c-b985dc6c9b0c', '775e9d2c-07d6-c6c2-928c-02549154d8a5', 4, 'A függvény grafikonja alatti terület', false),
('0269dfb1-8d8b-22ac-54ae-fe6a9032ba75', '4ffa2de2-9983-8acb-e7bd-4f13ec785c12', 1, 'Ha f deriválható a-ban, akkor f(a) = 0', false),
('453d2f0b-321a-3696-a518-d5a86bdbbd96', '4ffa2de2-9983-8acb-e7bd-4f13ec785c12', 2, 'Ha f deriválható a-ban, akkor folytonos a-ban, de fordítva nem mindig igaz', true),
('446c8ac1-30df-b3a2-0856-d279addc8252', '4ffa2de2-9983-8acb-e7bd-4f13ec785c12', 3, 'Ha f folytonos a-ban, akkor deriválható is', false),
('5f48ccea-9df0-0480-0ff8-9d73997baafc', '4ffa2de2-9983-8acb-e7bd-4f13ec785c12', 4, 'A két fogalom ekvivalens', false),
('0676bd6c-7999-1596-ed05-12b664d6f90a', 'efe312a9-da72-f7af-7a67-b3aa5b37713d', 1, 'xⁿ⁻¹', false),
('d8aeabae-ee9b-d1ba-9f5a-b5756b5d1e13', 'efe312a9-da72-f7af-7a67-b3aa5b37713d', 2, 'n · xⁿ', false),
('928dc470-712b-1098-6e29-d45c73ea7b8f', 'efe312a9-da72-f7af-7a67-b3aa5b37713d', 3, '(n − 1) · xⁿ', false),
('b6e600bf-5199-4722-0f32-df616b261ac1', 'efe312a9-da72-f7af-7a67-b3aa5b37713d', 4, 'n · xⁿ⁻¹', true),
('1b943a70-7948-4d9d-6bc3-b06645a55f50', 'bd0aad55-e274-1076-cd25-c3fe1abea9bc', 1, '1 / (2√x)', true),
('2f75397d-c3cd-ca61-089f-0cf82a23129b', 'bd0aad55-e274-1076-cd25-c3fe1abea9bc', 2, '1 / √x', false),
('34608941-2c5c-b3ea-d2e6-e6c545646b4f', 'bd0aad55-e274-1076-cd25-c3fe1abea9bc', 3, '2√x', false),
('a0c919b7-c118-8f5b-db0f-7601ea4c8a89', 'bd0aad55-e274-1076-cd25-c3fe1abea9bc', 4, '√x / 2', false),
('78927e09-5f6b-d703-e2cf-1cce2cc50486', 'd7f69e61-759e-27cb-bf00-86a2b18d897c', 1, '−1 / x', false),
('e37bb3d2-dc09-3f41-b142-ec916f2f7e5f', 'd7f69e61-759e-27cb-bf00-86a2b18d897c', 2, '1 / x', false),
('ea00a2f0-d207-e53e-6e1e-98c081ecebb7', 'd7f69e61-759e-27cb-bf00-86a2b18d897c', 3, '−1 / x²', true),
('9f87f167-605c-56a1-d436-79325c518ad9', 'd7f69e61-759e-27cb-bf00-86a2b18d897c', 4, '1 / x²', false),
('d7af1931-c92a-6de6-e1b1-6e5619ee46bd', '7a0c1b14-b758-e618-d2cb-facd99fead59', 1, '−cos x', false),
('f90e70cb-9741-15c9-72cc-ca6a7639b18f', '7a0c1b14-b758-e618-d2cb-facd99fead59', 2, '−sin x', false),
('634a45e7-4a9a-68ef-7638-1f9e2174a4c7', '7a0c1b14-b758-e618-d2cb-facd99fead59', 3, 'tg x', false),
('f621f510-0427-0707-a03b-63970bc928e7', '7a0c1b14-b758-e618-d2cb-facd99fead59', 4, 'cos x', true),
('8c940b95-aea6-50db-d307-df1aee958ea4', '75b5372e-a313-199a-d746-670e02f6fbef', 1, '−cos x', false),
('31f35f60-0cd0-5d9f-bf4b-55a00f1fa300', '75b5372e-a313-199a-d746-670e02f6fbef', 2, '1 / sin x', false),
('08bf44e1-3213-3f40-d54d-c3be85f5189d', '75b5372e-a313-199a-d746-670e02f6fbef', 3, '−sin x', true),
('7475a440-5268-400a-b074-f29a8b0abce8', '75b5372e-a313-199a-d746-670e02f6fbef', 4, 'sin x', false),
('bfee04fd-3194-1706-b8b3-c3adc5f36393', '7c65a6ed-4b15-6c5c-35e6-da8cea7b614c', 1, '1 / cos² x', true),
('33d3b969-56de-42b8-0ea2-2df5df8277fc', '7c65a6ed-4b15-6c5c-35e6-da8cea7b614c', 2, '−1 / cos² x', false),
('eefe7d8f-ee71-ec43-3314-f80c65b6ef1c', '7c65a6ed-4b15-6c5c-35e6-da8cea7b614c', 3, '1 / sin² x', false),
('96ec701e-591a-607a-9dd4-47b87dc9fe74', '7c65a6ed-4b15-6c5c-35e6-da8cea7b614c', 4, '1 + cos² x', false),
('a6df5719-b026-f008-5b25-334e52abcff4', '203870ee-b222-59f7-37fc-8a6d9e554328', 1, 'x · eˣ⁻¹', false),
('a07a5671-9b60-0c4f-ab54-ff2b2b69bc7c', '203870ee-b222-59f7-37fc-8a6d9e554328', 2, 'eˣ⁻¹', false),
('7183dc31-38cf-eed0-630f-f95e4320f8c5', '203870ee-b222-59f7-37fc-8a6d9e554328', 3, '1 / eˣ', false),
('7e7857a0-71d7-0c7c-4b07-b6e3eed658c2', '203870ee-b222-59f7-37fc-8a6d9e554328', 4, 'eˣ', true),
('04c44b9e-2416-4f43-3171-22f41f6c582d', 'd487dec9-8f9e-df6d-d08c-eb95e0e69062', 1, 'aˣ / ln a', false),
('44e8af72-4bb3-bbe1-9a0b-d1a9fd2b9bff', 'd487dec9-8f9e-df6d-d08c-eb95e0e69062', 2, 'x · aˣ⁻¹', false),
('c8b44270-7ed7-8b56-a460-133c7903b42b', 'd487dec9-8f9e-df6d-d08c-eb95e0e69062', 3, 'aˣ', false),
('89b6643e-9963-4d96-e516-085202c88aca', 'd487dec9-8f9e-df6d-d08c-eb95e0e69062', 4, 'aˣ · ln a', true),
('f5cef6d2-4dac-4a08-28cc-c955db7a3fbb', '32bb1992-6e70-4ec9-64bf-89482423a307', 1, '1 / x', true),
('4f03411f-ffa4-1b1b-6244-fb7bb8f9b6c9', '32bb1992-6e70-4ec9-64bf-89482423a307', 2, 'x', false),
('52ae6aac-75f3-8ed7-8a8d-da3cc15dadbe', '32bb1992-6e70-4ec9-64bf-89482423a307', 3, 'ln x / x', false),
('66ae8bdd-97b8-f026-5131-e9b7bd7e73ed', '32bb1992-6e70-4ec9-64bf-89482423a307', 4, '−1 / x', false),
('e82a8a40-db51-12c8-3592-91e4892992a6', 'bc325207-a98c-b420-95cf-b8545ab2d18d', 1, '1 / x', false),
('734800c5-d2e9-9fd4-30e9-c260d9403b59', 'bc325207-a98c-b420-95cf-b8545ab2d18d', 2, 'a / x', false),
('64f39f9d-cd57-5d70-f511-490c382a0aee', 'bc325207-a98c-b420-95cf-b8545ab2d18d', 3, '1 / (x · ln a)', true),
('8988afd1-06dd-a43b-f979-593e9c7c066f', 'bc325207-a98c-b420-95cf-b8545ab2d18d', 4, 'ln a / x', false),
('3a7dc38f-a89f-24af-6e40-2194652a845a', 'deeeefe0-df62-b29d-ce5c-33f19f05f2cb', 1, '1', false),
('258c5f88-641f-eba3-8662-47e68710d02f', 'deeeefe0-df62-b29d-ce5c-33f19f05f2cb', 2, 'a konstans', false),
('6393ec4f-4712-c989-6f54-3ba3bb8583e9', 'deeeefe0-df62-b29d-ce5c-33f19f05f2cb', 3, 'nem létezik', false),
('3c9bcbc3-5448-62b1-1130-ee200e63cd47', 'deeeefe0-df62-b29d-ce5c-33f19f05f2cb', 4, '0', true),
('747ee71d-6c3a-dc94-9b3d-fea84a366012', 'cbb12367-1f3f-649d-bfdb-a9a1d3f9b2b7', 1, '(f + g)′ = f′ + g′ és (c · f)′ = c · f′', true),
('a769637f-b458-1cf5-a144-8b6376e05f16', 'cbb12367-1f3f-649d-bfdb-a9a1d3f9b2b7', 2, '(f + g)′ = f′ · g′ és (c · f)′ = c · f', false),
('1fd3c8bd-b86d-e1c0-8ac0-cf571a551c4f', 'cbb12367-1f3f-649d-bfdb-a9a1d3f9b2b7', 3, '(f + g)′ = f′ + g és (c · f)′ = f′', false),
('873e5125-7448-7cff-9987-dfa45c5a3a6b', 'cbb12367-1f3f-649d-bfdb-a9a1d3f9b2b7', 4, '(f + g)′ = f · g′ + f′ · g', false),
('23042c24-e09c-aa14-9daa-cd1bed5725d6', 'bd735a28-0bd0-71ed-59ba-86d2b431d5bc', 1, '(f · g)′ = f′ · g + f · g′', true),
('3e68bc4e-3ce6-eacc-756a-a4008b19ca63', 'bd735a28-0bd0-71ed-59ba-86d2b431d5bc', 2, '(f · g)′ = f′ · g′', false),
('bcdb8509-a014-cadb-c0fd-c6a8a7972148', 'bd735a28-0bd0-71ed-59ba-86d2b431d5bc', 3, '(f · g)′ = f′ · g − f · g′', false),
('41932d8e-c5ce-703b-1c3f-af79c8a6934a', 'bd735a28-0bd0-71ed-59ba-86d2b431d5bc', 4, '(f · g)′ = f · g′', false),
('41679df3-6b32-d343-525a-66d407ce79a3', '48df137c-f845-f72c-0dfb-7ab5253167ad', 1, '(f / g)′ = (f · g′ − f′ · g) / g²', false),
('50e19a6d-a407-77af-2436-e49e329dcc5e', '48df137c-f845-f72c-0dfb-7ab5253167ad', 2, '(f / g)′ = (f′ · g − f · g′) / g²', true),
('9a5b7f78-b382-2058-9838-953e86c7ee40', '48df137c-f845-f72c-0dfb-7ab5253167ad', 3, '(f / g)′ = (f′ · g + f · g′) / g²', false),
('c99b455a-baa1-3cd0-8cdd-dc783dcecc45', '48df137c-f845-f72c-0dfb-7ab5253167ad', 4, '(f / g)′ = f′ / g′', false),
('68149ed8-1c47-05d1-8dc5-232e1c0d2729', '5e7befdb-afa9-2bcb-0772-e047a19bf1b9', 1, '(f(g(x)))′ = f′(g(x)) · g′(x)', true),
('9736ad00-7495-0ebd-b740-5090d6fa6f28', '5e7befdb-afa9-2bcb-0772-e047a19bf1b9', 2, '(f(g(x)))′ = f′(x) · g′(x)', false),
('eca965fc-28a7-e2fe-1bcd-f294bfe2e8c9', '5e7befdb-afa9-2bcb-0772-e047a19bf1b9', 3, '(f(g(x)))′ = f′(g(x)) + g′(x)', false),
('cc86e057-8bd6-276f-ffae-92becb3dd399', '5e7befdb-afa9-2bcb-0772-e047a19bf1b9', 4, '(f(g(x)))′ = f(g′(x))', false),
('4999009d-b91c-a654-a26c-cb7b623550f5', '864acdad-6d22-637c-8ffd-ebee9fa4a0e0', 1, '2x · sin(x²)', false),
('0fea48f6-6cb8-4f39-94ea-f433dbc5c92a', '864acdad-6d22-637c-8ffd-ebee9fa4a0e0', 2, '−2x · cos(x²)', false),
('2de8997a-0c91-13d7-268b-f6eb7b207457', '864acdad-6d22-637c-8ffd-ebee9fa4a0e0', 3, '2x · cos(x²)', true),
('7bf2bcfe-bfc7-1c30-db36-6c881832d1f5', '864acdad-6d22-637c-8ffd-ebee9fa4a0e0', 4, 'cos(x²)', false),
('ce423662-78e9-4fbb-0fa1-2b3df6344e8f', '51aed041-427b-6078-af0c-62bf737942c9', 1, '2x · sin x + x² · cos x', true),
('dca51cd0-52d1-77e1-b2eb-eb62ff2636f2', '51aed041-427b-6078-af0c-62bf737942c9', 2, '2x · cos x', false),
('2137b54f-08dd-ecca-f525-0a66622287cf', '51aed041-427b-6078-af0c-62bf737942c9', 3, 'x² · cos x', false),
('8a123dd5-dd61-e8dc-46f9-f3fc4b9e317b', '51aed041-427b-6078-af0c-62bf737942c9', 4, '2x · sin x − x² · cos x', false),
('84069521-18bd-91a2-00b3-da3ba71d83f0', '813e5ad8-576b-485c-5380-9c9ebbb80fff', 1, '(cos x − sin x) / x', false),
('afaae27c-441f-c8ef-7610-636b7b880cb8', '813e5ad8-576b-485c-5380-9c9ebbb80fff', 2, 'cos x / x²', false),
('2ad4aa19-aa2c-5c29-93cc-9d86756870c1', '813e5ad8-576b-485c-5380-9c9ebbb80fff', 3, '(x · cos x − sin x) / x²', true),
('6c92e6bf-248a-6fb9-292a-727538945f0f', '813e5ad8-576b-485c-5380-9c9ebbb80fff', 4, '(x · cos x + sin x) / x²', false),
('4c59095f-ed21-65f9-7b89-bc70799ae96e', '09b42afb-b1b5-4ad1-10b2-9d252fd1b6ed', 1, 'y = 3x − 9', false),
('ae3781de-f02c-487e-cfa4-08adaf483ce6', '09b42afb-b1b5-4ad1-10b2-9d252fd1b6ed', 2, 'y = 2x − 3', false),
('c746386d-07e6-27c1-a7c8-f782fdcefdcd', '09b42afb-b1b5-4ad1-10b2-9d252fd1b6ed', 3, 'y = 6x − 9', true),
('e986576b-7033-09bb-3018-42bbaf960d7f', '09b42afb-b1b5-4ad1-10b2-9d252fd1b6ed', 4, 'y = 6x + 9', false),
('b869c496-cf43-8581-65b5-6c97065bfcc2', '8783ee06-2980-b548-9916-e7011880f8d3', 1, 'f konstans az intervallumon', false),
('205ca663-f2a7-4994-8269-2318d16ebd0b', '8783ee06-2980-b548-9916-e7011880f8d3', 2, 'f-nek ott lokális maximuma van', false),
('19d94ea3-08b2-0c18-891d-abd3503be8b8', '8783ee06-2980-b548-9916-e7011880f8d3', 3, 'f szigorúan monoton növekvő az intervallumon', true),
('36ea5953-92d2-0fef-77d7-1bc000691de8', '8783ee06-2980-b548-9916-e7011880f8d3', 4, 'f szigorúan monoton csökkenő az intervallumon', false),
('b7a0395c-c6dc-15e1-2db5-4ad5fdf55732', 'bcfd5c90-1ef4-8d26-1b07-2b6a800d493d', 1, 'f′(a) = 0', true),
('033ec202-1bfa-f45e-2c25-d7d1a7d4173c', 'bcfd5c90-1ef4-8d26-1b07-2b6a800d493d', 2, 'f′(a) > 0', false),
('e78308c2-c6fb-46dd-7c7d-38decd31b515', 'bcfd5c90-1ef4-8d26-1b07-2b6a800d493d', 3, 'f′(a) < 0', false),
('ce74e5eb-813c-6cdf-b66f-eaf501f96002', 'bcfd5c90-1ef4-8d26-1b07-2b6a800d493d', 4, 'f″(a) = 0', false),
('432bc00b-9994-b5b2-a71f-bb22e923b8c5', 'e8bc9477-0837-276a-5d61-23be2c9091ce', 1, 'Ha f′ előjelet vált negatívról pozitívra a-nál, vagy f″(a) > 0', true),
('366049db-083b-4059-8378-7681103fa680', 'e8bc9477-0837-276a-5d61-23be2c9091ce', 2, 'Ha f′ előjelet vált pozitívról negatívra a-nál, vagy f″(a) > 0', false),
('b1f35df7-cffb-b443-9b12-d1a7c69a110c', 'e8bc9477-0837-276a-5d61-23be2c9091ce', 3, 'Ha f″(a) < 0', false),
('46cd28b0-950f-133f-6a3f-96e57b3fbe89', 'e8bc9477-0837-276a-5d61-23be2c9091ce', 4, 'Ha f′ nem vált előjelet', false),
('e6ea889b-1fd9-2a63-ff38-815065a549d4', '6233b94b-7b36-45d0-3878-8cf4f1c78025', 1, 'Ha f″(a) > 0', false),
('2563befa-7736-3d23-2286-a889da237322', '6233b94b-7b36-45d0-3878-8cf4f1c78025', 2, 'Ha f′ nem vált előjelet', false),
('0883fc25-bd87-6d6b-f3b2-c94f09a8e1ec', '6233b94b-7b36-45d0-3878-8cf4f1c78025', 3, 'Ha f′ előjelet vált pozitívról negatívra a-nál, vagy f″(a) < 0', true),
('4668ca80-f1c7-2791-0cbb-170d0f7ef648', '6233b94b-7b36-45d0-3878-8cf4f1c78025', 4, 'Ha f′ előjelet vált negatívról pozitívra a-nál, vagy f″(a) < 0', false),
('a18eebdc-0e64-b4a3-bc2c-6aed640aed77', '7da43538-71ba-7189-889a-16a9cf5b329a', 1, 'Ha f″(x) ≤ 0 az intervallumon', false),
('b60b3407-904a-d577-4af2-a93e7a4e7435', '7da43538-71ba-7189-889a-16a9cf5b329a', 2, 'Ha f(x) ≥ 0 az intervallumon', false),
('09c01e20-cf1f-d61f-2334-f47c31b18866', '7da43538-71ba-7189-889a-16a9cf5b329a', 3, 'Ha f″(x) ≥ 0 az intervallumon', true),
('dc2bd9ff-0fd9-860e-9c13-6e8ca9292e39', '7da43538-71ba-7189-889a-16a9cf5b329a', 4, 'Ha f′(x) ≥ 0 az intervallumon', false),
('91559a34-3bb0-eb67-53ce-5d6263d6e535', '0e06f600-5019-28d2-9f57-fb8e7ae62a14', 1, 'Olyan pont, ahol a függvény konvexből konkávba vagy konkávból konvexbe vált', true),
('f7df1a08-54b6-9050-c2b5-666216d1df7c', '0e06f600-5019-28d2-9f57-fb8e7ae62a14', 2, 'Olyan pont, ahol f′(x) = 0', false),
('2d2b3c33-b3e3-1c24-dfc0-55bc433708b4', '0e06f600-5019-28d2-9f57-fb8e7ae62a14', 3, 'Olyan pont, ahol f(x) = 0', false),
('f6697823-3d99-a6c5-0909-9d9fb9802e31', '0e06f600-5019-28d2-9f57-fb8e7ae62a14', 4, 'Olyan pont, ahol f nem folytonos', false),
('e165751e-5939-1d01-80ef-b9fe609fb77c', 'c5a5e739-deaf-44b0-0e62-99a04e5ad1d7', 1, 'x = 0, értéke 0', false),
('34e51217-1b55-d40a-7f3f-f8d08f7c18d6', 'c5a5e739-deaf-44b0-0e62-99a04e5ad1d7', 2, 'x = 1, értéke −2', true),
('bf344127-6a40-20c7-a885-b2e6bfdb8653', 'c5a5e739-deaf-44b0-0e62-99a04e5ad1d7', 3, 'x = −1, értéke 2', false),
('92aa9235-880f-b474-3d66-abe5ca9d61b3', 'c5a5e739-deaf-44b0-0e62-99a04e5ad1d7', 4, 'x = 1, értéke 2', false),
('74073766-17d0-b0ce-40ad-575891b43e55', '5ff98af2-b316-9615-e738-07f97ae746c5', 1, '100 m²', false),
('b204f10f-4844-87f8-b37f-e18af7abb6d6', '5ff98af2-b316-9615-e738-07f97ae746c5', 2, '75 m²', false),
('b9b92c5c-2176-d297-0e71-3da992d33e2e', '5ff98af2-b316-9615-e738-07f97ae746c5', 3, '50 m²', true),
('766de293-3f35-1aa5-d960-9d681c1c7aca', '5ff98af2-b316-9615-e738-07f97ae746c5', 4, '25 m²', false),
('d6999914-38ab-bc23-8942-6b75d8e70fea', '3ae44cc2-64b5-12c9-38a6-2ec1dd9e187d', 1, '100 cm²', false),
('0f6ea8fe-5d76-0a7f-7d42-dc66b06a5658', '3ae44cc2-64b5-12c9-38a6-2ec1dd9e187d', 2, '25 cm²', true),
('33795d01-80d3-30c4-38a8-58de55c6489f', '3ae44cc2-64b5-12c9-38a6-2ec1dd9e187d', 3, '20 cm²', false),
('7ce1bb9e-d1bd-24b1-74e7-0fe23495d1fb', '3ae44cc2-64b5-12c9-38a6-2ec1dd9e187d', 4, '50 cm²', false),
('11a43330-d0ee-6255-2541-5bbb25731a98', '0b401cc2-553c-9d25-8770-d039ea324c24', 1, 'Ha f folytonos [a; b]-n, deriválható (a; b)-n, és f(a) = f(b), akkor van olyan c ∈ (a; b), amelyre f′(c) = 0', true),
('79c03728-3dc4-b495-be7f-d50af1047bd2', '0b401cc2-553c-9d25-8770-d039ea324c24', 2, 'Ha f folytonos [a; b]-n, akkor f′(c) = 0 valamely c-re', false),
('d1bb2a99-86ee-e6bc-d993-14045cbcca1c', '0b401cc2-553c-9d25-8770-d039ea324c24', 3, 'Ha f(a) = f(b), akkor f konstans', false),
('18e05b81-af44-71af-f69b-6c27e8e4230b', '0b401cc2-553c-9d25-8770-d039ea324c24', 4, 'Ha f deriválható, akkor f′(x) = 0 minden x-re', false),
('052584e6-34b8-f5d7-60dd-3c9c509ee2a4', '66edc5eb-8dbc-22ce-aa2d-5af91d19bc40', 1, 'Van olyan c, amelyre f′(c) = f(a) + f(b)', false),
('0a40168e-80e1-2384-3beb-cb9c63884781', '66edc5eb-8dbc-22ce-aa2d-5af91d19bc40', 2, 'Minden c-re f′(c) = (f(b) − f(a)) / (b − a)', false),
('49b294fd-fad3-a43f-5310-13add2919977', '66edc5eb-8dbc-22ce-aa2d-5af91d19bc40', 3, 'f′(c) = 0 valamely c-re bármely függvényre', false),
('4c7988ab-bfe8-fc75-a5c4-569401dc3a69', '66edc5eb-8dbc-22ce-aa2d-5af91d19bc40', 4, 'Van olyan c ∈ (a; b), amelyre f′(c) = (f(b) − f(a)) / (b − a)', true),
('8c9b32f4-bd0d-217b-d46b-07e6ffb6cd86', '5d6b0883-3d19-7679-1ece-8115e49f80d0', 1, '(xⁿ − aⁿ) / (x − a) = n · xⁿ, ami x → a esetén n · aⁿ-hez tart', false),
('a7db6814-7572-3be6-5c6d-3eef86e49f87', '5d6b0883-3d19-7679-1ece-8115e49f80d0', 2, '(xⁿ − aⁿ) / (x − a) = xⁿ / x, ami x → a esetén aⁿ⁻¹-hez tart', false),
('1e8a8522-f851-6f32-68d5-f6780c9ca518', '5d6b0883-3d19-7679-1ece-8115e49f80d0', 3, '(xⁿ − aⁿ) / (x − a) = xⁿ⁻¹ + xⁿ⁻²a + … + aⁿ⁻¹, ami x → a esetén n · aⁿ⁻¹-hez tart', true),
('02f40d2f-4042-fe8b-74cc-98b1b8db8a4f', '5d6b0883-3d19-7679-1ece-8115e49f80d0', 4, '(xⁿ − aⁿ) / (x − a) = xⁿ⁻¹ − aⁿ⁻¹, ami x → a esetén 0-hoz tart', false),
('ad0625fd-38cd-dd85-cd62-2ac02fb63458', 'ac41251c-63ce-38cc-300d-b0d348634e32', 1, '(f(x)g(x) − f(a)g(a)) / (x − a) = f(x) · (g(x) − g(a))/(x − a) + g(a) · (f(x) − f(a))/(x − a), ami f(a)g′(a) + g(a)f′(a)-hoz tart', true),
('83c6a77e-0908-49d9-6538-a4d6cb461068', 'ac41251c-63ce-38cc-300d-b0d348634e32', 2, '(f(x)g(x) − f(a)g(a)) / (x − a) = (f(x) − f(a))/(x − a) · (g(x) − g(a))/(x − a), ami f′(a) · g′(a)-hoz tart', false),
('003f907e-9340-4939-eda2-4107e1baf45c', 'ac41251c-63ce-38cc-300d-b0d348634e32', 3, '(f(x)g(x) − f(a)g(a)) / (x − a) = f(x) + g(x), ami f(a) + g(a)-hoz tart', false),
('1667a3f3-315d-600a-e06e-6a214805009c', 'ac41251c-63ce-38cc-300d-b0d348634e32', 4, '(f(x)g(x) − f(a)g(a)) / (x − a) = f′(x) · g(x), ami f′(a) · g(a)-hoz tart', false),
('5142673c-a60b-d045-55b5-a959d914d05b', 'e7317eac-fbdb-1243-4533-4fdecfbcfa44', 1, '(sin(x + h) − sin x) / h = sin x · (cos h − 1)/h − cos x · sin h/h, ami −cos x-hez tart', false),
('35e6ff9c-2455-152f-99e9-a07c56343311', 'e7317eac-fbdb-1243-4533-4fdecfbcfa44', 2, '(sin(x + h) − sin x) / h = sin h/h, ami 1-hez tart', false),
('d7b57bd8-4ede-74fc-946a-faaa00cc8570', 'e7317eac-fbdb-1243-4533-4fdecfbcfa44', 3, '(sin(x + h) − sin x) / h = cos h, ami 1-hez tart', false),
('d43a3faf-6fa8-eca6-5da1-c254cfc739ad', 'e7317eac-fbdb-1243-4533-4fdecfbcfa44', 4, '(sin(x + h) − sin x) / h = sin x · (cos h − 1)/h + cos x · sin h/h, ami cos x-hez tart', true),
('01a516bf-3e62-88d6-72a2-12c2cae7a789', '12242918-a443-6af5-83bb-ff95ebaea5e1', 1, 'eˣ', false),
('6492b2f4-4274-77c1-02ec-c3686404dd9a', '12242918-a443-6af5-83bb-ff95ebaea5e1', 2, 'eˣ(x − 1)', false),
('8c48ff80-a9c5-f54e-a9c3-b6633e91bb25', '12242918-a443-6af5-83bb-ff95ebaea5e1', 3, 'eˣ(x + 1)', true),
('15bf161f-d8ef-a0c5-dd15-654a1ea74cd6', '12242918-a443-6af5-83bb-ff95ebaea5e1', 4, 'eˣ · x', false),
('fe70945d-4d12-8b79-fd19-5151cb86e8b7', 'b99f1b83-64b2-1f86-8593-af0ba7f09a86', 1, '2 / x', true),
('62b16ef9-900b-9047-5076-973fe5ba4081', 'b99f1b83-64b2-1f86-8593-af0ba7f09a86', 2, '1 / x²', false),
('635c1e73-bdb5-feaf-8091-a8de67353a8a', 'b99f1b83-64b2-1f86-8593-af0ba7f09a86', 3, '2x', false),
('af8e2abb-f6de-4c60-644b-ae3e6d4b61ef', 'b99f1b83-64b2-1f86-8593-af0ba7f09a86', 4, '1 / x', false),
('5d58aa2c-d73d-74b2-8ff9-94736c0f8984', '1c130ca9-6748-1bb4-2305-b7744e6e7a22', 1, '6x(x² + 1)³', false),
('49a213ec-28c9-cd09-bc95-c31fd838f532', '1c130ca9-6748-1bb4-2305-b7744e6e7a22', 2, '6x(x² + 1)²', true),
('43f03f3f-e813-8a6a-3107-f71fd6d16d05', '1c130ca9-6748-1bb4-2305-b7744e6e7a22', 3, '3(x² + 1)²', false),
('4f12b612-9f05-8f7d-d554-0f01324b3483', '1c130ca9-6748-1bb4-2305-b7744e6e7a22', 4, '3x²(x² + 1)²', false),
('566e001c-d199-c12c-ec06-0951506d76ad', '82f944f7-506d-ca21-4562-e90b816c3811', 1, '4x³ − 2x', false),
('99ff8bf7-29a9-5aa8-c88c-ad5b802afee4', '82f944f7-506d-ca21-4562-e90b816c3811', 2, 'x³ − 4x', false),
('53ce40a8-e340-f65c-3fbc-7e65c23dc0c7', '82f944f7-506d-ca21-4562-e90b816c3811', 3, '4x − 4', false),
('a1420283-aae1-edb5-acd0-1d65e80386cc', '82f944f7-506d-ca21-4562-e90b816c3811', 4, '4x³ − 4x', true),
('d80493a1-2ad5-c04e-9447-f4f1a4c9b4fc', '0a451eac-4da5-3a40-cf16-84287f22f0f7', 1, '5', false),
('7adf3a5b-23a8-c4d3-46fd-707baa32bd50', '0a451eac-4da5-3a40-cf16-84287f22f0f7', 2, '7', true),
('0e05a156-0c6c-6c69-623e-764407e494ee', '0a451eac-4da5-3a40-cf16-84287f22f0f7', 3, '12', false),
('4380aa53-a32c-41c9-0d6b-6cbcd80e7070', '0a451eac-4da5-3a40-cf16-84287f22f0f7', 4, '2', false),
('9b00eeb8-12cd-bc8a-8c95-08160c8d4eb9', 'f27e1b0a-9350-d3d8-b4cd-7435e696c85a', 1, '1 / x³', false),
('1844bb7c-9606-d993-9756-bf47d345dc74', 'f27e1b0a-9350-d3d8-b4cd-7435e696c85a', 2, '−2 / x³', true),
('ae603d62-6514-b3ee-3dac-4fcfd065ec27', 'f27e1b0a-9350-d3d8-b4cd-7435e696c85a', 3, '2 / x³', false),
('9add31c6-7e8e-8f1f-fb1d-2546e0dcd97c', 'f27e1b0a-9350-d3d8-b4cd-7435e696c85a', 4, '−1 / x', false),
('ddbcacd3-ca39-1bd6-8923-a6d89673352a', 'be471769-38ae-2b76-207b-a743eefd0ad5', 1, 'eˣ · sin x', false),
('65508278-fa02-43c6-d24d-6dd328828996', 'be471769-38ae-2b76-207b-a743eefd0ad5', 2, 'eˣ(sin x + cos x)', true),
('b723d835-c68f-7c01-50e6-a7a76a5ad7c9', 'be471769-38ae-2b76-207b-a743eefd0ad5', 3, 'eˣ · cos x', false),
('1eeddda3-af15-b92d-3669-42943253e088', 'be471769-38ae-2b76-207b-a743eefd0ad5', 4, 'eˣ(sin x − cos x)', false),
('ffe3ef23-5291-2644-e04f-c90b77ca6dc7', '4e439116-f517-2e46-ac99-29cd61fff2cd', 1, 'tg x', false),
('4fdce39e-3e0a-cd68-5057-874f18de9505', '4e439116-f517-2e46-ac99-29cd61fff2cd', 2, '1 / sin x', false),
('8cf372f1-3bd1-f491-d630-bdd3da1f602e', '4e439116-f517-2e46-ac99-29cd61fff2cd', 3, 'cos x', false),
('8e694bb3-9772-0e7e-5121-8c8c94cd3355', '4e439116-f517-2e46-ac99-29cd61fff2cd', 4, 'ctg x', true),
('84f7f770-3315-b646-ed19-ffb39da68bf2', '1fcfddbd-6d8b-1a13-c4b9-20ca12915797', 1, '1 / (x + 1)²', true),
('d7a7056a-3a82-e969-21cb-0ebcb4f04094', '1fcfddbd-6d8b-1a13-c4b9-20ca12915797', 2, '1 / (x + 1)', false),
('d07fd0d1-425a-ff89-9fc9-de3aa93226a4', '1fcfddbd-6d8b-1a13-c4b9-20ca12915797', 3, 'x / (x + 1)²', false),
('66cd296b-55c8-4104-3627-31bfc418c09d', '1fcfddbd-6d8b-1a13-c4b9-20ca12915797', 4, '−1 / (x + 1)²', false),
('798cc322-99b7-a536-348f-d5605be770f3', '27653369-3386-3aa0-ac49-00dacba7594c', 1, 'x = 0', false),
('8dba3fd3-df0c-7e39-697d-67134e2d06b3', '27653369-3386-3aa0-ac49-00dacba7594c', 2, 'x = 2', false),
('9bc979ad-fd12-b8cd-5138-e9533f430e67', '27653369-3386-3aa0-ac49-00dacba7594c', 3, 'x = 1', true),
('006e7397-24e0-7d68-4ea8-6d2811ceb748', '27653369-3386-3aa0-ac49-00dacba7594c', 4, 'x = 3', false),
('4bd02cc5-4b54-374f-da16-62ed877d4b26', 'a5fa9394-97d4-e2b8-1fc8-c1c62348ec0c', 1, '(−2; 0)', true),
('b4d0e8b2-1190-3806-60db-9cb7c4a60ecc', 'a5fa9394-97d4-e2b8-1fc8-c1c62348ec0c', 2, '(0; ∞)', false),
('0b0fa5f0-0cae-60ff-67c0-7477a50bcdb2', 'a5fa9394-97d4-e2b8-1fc8-c1c62348ec0c', 3, '(−∞; −2)', false),
('a693dd0f-baf4-c497-6693-2c42d57935e9', 'a5fa9394-97d4-e2b8-1fc8-c1c62348ec0c', 4, '(−∞; 0)', false),
('06be0a06-cb8c-3c54-88f8-31bd5413b4cb', '360952ac-4f7f-2adf-0fa0-2d412db2629d', 1, 'x = −1', false),
('38ce2e81-3f86-5235-adc9-c96096f11ec6', '360952ac-4f7f-2adf-0fa0-2d412db2629d', 2, 'x = 0', true),
('3f581f2a-5aeb-acab-9404-6d6160b53bdc', '360952ac-4f7f-2adf-0fa0-2d412db2629d', 3, 'x = 1', false),
('3240bc30-1d55-8c66-305d-bd44ee3740c0', '360952ac-4f7f-2adf-0fa0-2d412db2629d', 4, 'Nincs', false),
('2aa5dd35-4863-776e-03c7-b5c75733554e', 'a6ba09b7-9bd3-6937-ea1c-a4ca774d5e2b', 1, '12', true),
('5310ab80-f119-3a43-39c2-bae1728db7a9', 'a6ba09b7-9bd3-6937-ea1c-a4ca774d5e2b', 2, '6', false),
('9beb444d-0579-9f13-7a51-25eadda61717', 'a6ba09b7-9bd3-6937-ea1c-a4ca774d5e2b', 3, '8', false),
('331c4366-73b9-c66e-8c6e-4fcd925af2fe', 'a6ba09b7-9bd3-6937-ea1c-a4ca774d5e2b', 4, '3', false),
('9c209bda-f31a-7091-b564-2831c4c4b520', 'f9b46a99-d65e-ec3c-8ab3-4d8a03056d61', 1, 'y = ln x', false),
('09bce3e0-3302-0903-41f8-92dc45bd694b', 'f9b46a99-d65e-ec3c-8ab3-4d8a03056d61', 2, 'y = 1 − x', false),
('e382d2b7-cdad-1560-6f78-640e35e30356', 'f9b46a99-d65e-ec3c-8ab3-4d8a03056d61', 3, 'y = x − 1', true),
('e54aa2d3-7a12-6da9-a69f-f2602fc2c4b8', 'f9b46a99-d65e-ec3c-8ab3-4d8a03056d61', 4, 'y = x', false),
('a1badf51-a7ed-abae-1d7c-a1cd8993c9b9', '747dbc9b-df4d-bdbd-429e-0c3b1d8f00d8', 1, '24 cm', true),
('e2605467-f58e-06a6-4127-7a8d9005ea59', '747dbc9b-df4d-bdbd-429e-0c3b1d8f00d8', 2, '18 cm', false),
('890c440a-0580-3050-5ad3-918ee92f7e98', '747dbc9b-df4d-bdbd-429e-0c3b1d8f00d8', 3, '36 cm', false),
('b5ddf249-c4d2-0bf9-2fa6-427a329fba67', '747dbc9b-df4d-bdbd-429e-0c3b1d8f00d8', 4, '12 cm', false),
('294375ff-25d8-7680-24c5-42eeedf6d24a', 'cf4b0c59-2f66-618f-9ed7-de3b0cc36cef', 1, 'Nem létezik', false),
('a3ad5717-ef80-a1a9-f6dd-9c10d9b2b9c6', 'cf4b0c59-2f66-618f-9ed7-de3b0cc36cef', 2, '4', true),
('cf8bd0be-f548-47c1-0df3-739bdfeaf04d', 'cf4b0c59-2f66-618f-9ed7-de3b0cc36cef', 3, '0', false),
('a9c3826a-55af-e519-f25e-1d5fb10dfa7c', 'cf4b0c59-2f66-618f-9ed7-de3b0cc36cef', 4, '2', false),
('c2c6b381-4261-21d7-614f-db264994bc06', 'd7ea2bee-2652-6481-fadd-30b1eb0b50ac', 1, 'Nem létezik', false),
('5d80f1c2-3e52-5c73-5cf5-11f51bda4875', 'd7ea2bee-2652-6481-fadd-30b1eb0b50ac', 2, '0', true),
('9c5b83bf-d812-e17c-bc67-74a7c9a30107', 'd7ea2bee-2652-6481-fadd-30b1eb0b50ac', 3, '1', false),
('107840cf-2446-1c06-21d9-040bb78ce924', 'd7ea2bee-2652-6481-fadd-30b1eb0b50ac', 4, '∞', false),
('36eb8975-ca53-8b82-529f-6f956402b6f1', '167cd6c1-451e-b9de-17af-1d1384513207', 1, '0', false),
('597feee8-66fa-fcac-16aa-301801799b5f', '167cd6c1-451e-b9de-17af-1d1384513207', 2, '∞', false),
('dec117c0-1b5c-2781-ff22-ed686c03cc34', '167cd6c1-451e-b9de-17af-1d1384513207', 3, 'Nem létezik', false),
('39afdceb-e66e-ef3a-9bbe-62c366b8ebf4', '167cd6c1-451e-b9de-17af-1d1384513207', 4, '1', true),
('e44008a0-3ad6-01f7-ceb1-498256f47a9e', 'bf9d3f00-bab7-b307-87ac-1094e94bf1e9', 1, 'Ha f ≤ g, akkor lim f = lim g', false),
('bad1cd01-04d1-db34-0206-50f4a4ded9d5', 'bf9d3f00-bab7-b307-87ac-1094e94bf1e9', 2, 'Ha lim f = lim h, akkor f = h', false),
('c4288bac-aaf6-f6df-2503-3497722a756a', 'bf9d3f00-bab7-b307-87ac-1094e94bf1e9', 3, 'Ha f ≤ g ≤ h, és lim f = lim h = A, akkor lim g = A', true),
('fe5a0bf0-8712-35ef-95ce-33a7e4d93169', 'bf9d3f00-bab7-b307-87ac-1094e94bf1e9', 4, 'Ha f ≤ g ≤ h, akkor lim g = lim f + lim h', false),
('91099ccd-b12a-7cbb-3212-ef3e61aba1b9', '58491afe-36ca-fcd8-3dc1-d239831c7428', 1, 'Ha lim f = lim g = 0, és f′/g′ határértéke létezik, akkor lim f/g = lim f′/g′', true),
('8b3b90fa-d015-0ca9-3c13-2633efa63b17', '58491afe-36ca-fcd8-3dc1-d239831c7428', 2, 'lim f/g = lim f · g', false),
('99210e4e-5b9c-0827-1beb-02a24e1aa0d9', '58491afe-36ca-fcd8-3dc1-d239831c7428', 3, 'lim f/g = lim f′ · g′', false),
('0486bf62-49e0-06fc-442f-75a5c147890b', '58491afe-36ca-fcd8-3dc1-d239831c7428', 4, 'lim f/g = f(a) / g(a) mindig', false),
('c625674b-22ac-5b23-c6ae-523d7fee2608', 'd63c3df4-bf5e-56b3-7a36-6a3a7c3435f8', 1, 'f(x) − f(a) = ((f(x) − f(a)) / (x − a)) + (x − a) → f′(a)', false),
('c52f1ce5-bfad-4c23-600c-ea1a4c409e4e', 'd63c3df4-bf5e-56b3-7a36-6a3a7c3435f8', 2, 'f(x) − f(a) = f′(x) · (x − a) → ∞', false),
('db8d2426-4f8e-bfd1-7315-5207eec415c4', 'd63c3df4-bf5e-56b3-7a36-6a3a7c3435f8', 3, 'f(x) − f(a) = f′(a) / (x − a) → 0', false),
('fc787f19-e006-1f0e-da28-cc6662d51d8f', 'd63c3df4-bf5e-56b3-7a36-6a3a7c3435f8', 4, 'f(x) − f(a) = ((f(x) − f(a)) / (x − a)) · (x − a) → f′(a) · 0 = 0', true),
('335e7e45-c45b-308b-80d2-e3c9c02e7c28', 'adce8c20-6a00-84b1-e1ce-a442b5d470a3', 1, 'f/g = f − g, ezért (f/g)′ = f′ − g′', false),
('2e3b5e85-411b-4973-3ad4-b76004e268ea', 'adce8c20-6a00-84b1-e1ce-a442b5d470a3', 2, 'f/g = f · (1/g), és (1/g)′ = −g′/g², így (f/g)′ = f′/g − f g′/g² = (f′g − fg′)/g²', true),
('8d1354c8-1589-d0a0-a868-161784c75659', 'adce8c20-6a00-84b1-e1ce-a442b5d470a3', 3, 'f/g = f + (1/g), és (1/g)′ = −g′/g, így (f/g)′ = f′ − g′/g', false),
('98e29f47-652f-f3ee-47f6-83700a41a314', 'adce8c20-6a00-84b1-e1ce-a442b5d470a3', 4, 'f/g = f · g, ezért (f/g)′ = f′ · g′', false),
('5802bcce-9ea4-0080-be08-54b1f0e68f68', '5cf727e7-ed97-3b24-9286-cf554c4cf5c8', 1, '(c f(x) − c f(a)) / (x − a) = c + (f(x) − f(a)) / (x − a)', false),
('821702e8-e73d-7ae6-6579-97dc811326b8', '5cf727e7-ed97-3b24-9286-cf554c4cf5c8', 2, '(c f(x) − c f(a)) / (x − a) = f(x) − f(a)', false),
('1b7e7dd1-8987-67bb-2562-a02185cc315b', '5cf727e7-ed97-3b24-9286-cf554c4cf5c8', 3, '(c f(x) − c f(a)) / (x − a) = c · f′(x)', false),
('04c5d47a-b163-0db9-38d7-a17bae8e6b8e', '5cf727e7-ed97-3b24-9286-cf554c4cf5c8', 4, '(c f(x) − c f(a)) / (x − a) = c · (f(x) − f(a)) / (x − a), és a határérték a konstanst kiemeli', true);
insert into public.oral_topics (slug, name, description, sort_order) values ('integralszamitas', 'Integrálszámítás', 'Primitív függvény, határozatlan és határozott integrál, területszámítás, forgástest térfogata.', 15)
on conflict (slug) do update set name = excluded.name, description = excluded.description, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'b9b53e75-91af-dbeb-3e58-c844bda20af0', id, 'fogalom', 'Mi a primitív függvény (határozatlan integrál) fogalma?', null, 'Egy függvény primitív függvényei csak konstansban különböznek.', 1 from public.oral_topics where slug = 'integralszamitas'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '8f1850bf-98d1-435a-7239-1da1ce2c63d0', id, 'fogalom', 'Mit jelöl az ∫ f(x) dx?', null, 'A C tetszőleges konstans.', 2 from public.oral_topics where slug = 'integralszamitas'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'cb50a31c-f1a9-705f-358b-caec414d0f3b', id, 'keplet', 'Mi az xⁿ (n ≠ −1) primitív függvénye?', null, 'A deriválás megfordításával.', 3 from public.oral_topics where slug = 'integralszamitas'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'f8676f7a-3a92-89c4-9aa7-42157833d52a', id, 'keplet', 'Mi az 1/x primitív függvénye (x > 0)?', null, 'Az ln x deriváltja 1/x. Általánosan ln|x| + C (x ≠ 0).', 4 from public.oral_topics where slug = 'integralszamitas'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '380ca03a-f9b4-77e3-bbfb-b5852ed4d30b', id, 'keplet', 'Mi az eˣ primitív függvénye?', null, 'Az eˣ deriváltja önmaga.', 5 from public.oral_topics where slug = 'integralszamitas'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '14841623-f358-4127-09c9-7f33337de7c1', id, 'keplet', 'Mi az aˣ (a > 0, a ≠ 1) primitív függvénye?', null, 'Az (aˣ / ln a)′ = aˣ.', 6 from public.oral_topics where slug = 'integralszamitas'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'c9e1bbd0-4e10-848e-928c-3c4c6e108793', id, 'keplet', 'Mi a sin x primitív függvénye?', null, 'A (−cos x)′ = sin x.', 7 from public.oral_topics where slug = 'integralszamitas'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '751b545f-c61d-939c-e544-6b19de415f67', id, 'keplet', 'Mi a cos x primitív függvénye?', null, 'A sin x deriváltja cos x.', 8 from public.oral_topics where slug = 'integralszamitas'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '03632206-8098-6f98-7500-43680119e909', id, 'keplet', 'Mi az 1 / cos² x primitív függvénye?', null, 'A tg x deriváltja 1 / cos² x.', 9 from public.oral_topics where slug = 'integralszamitas'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '8a2ae269-dcdb-5abb-8cac-f8243217fcd3', id, 'keplet', 'Mi az 1 / (1 + x²) primitív függvénye?', null, 'Az arkusz tangens deriváltja 1 / (1 + x²).', 10 from public.oral_topics where slug = 'integralszamitas'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '26aabfb4-047d-8559-6f57-8ddeb3f31110', id, 'tetel', 'Mit mond ki a Newton–Leibniz-tétel?', null, 'Az integrál a primitív függvény két pontbeli értékének különbsége.', 11 from public.oral_topics where slug = 'integralszamitas'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '9b4579a3-04cc-d5c8-055d-f9e6b34ab9e1', id, 'keplet', 'Mennyi ∫₀³ x² dx?', null, 'A primitív függvény x³/3, így 27/3 − 0 = 9.', 12 from public.oral_topics where slug = 'integralszamitas'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '4ccbb3a3-b2df-9e51-c5bf-f5ecf817dc3e', id, 'keplet', 'Mennyi ∫₀^π sin x dx?', null, '[−cos x]₀^π = −cos π + cos 0 = 1 + 1 = 2.', 13 from public.oral_topics where slug = 'integralszamitas'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'bc2c4288-acc9-d8c4-407c-d0d7d48f78ed', id, 'keplet', 'Mennyi ∫₁^e (1/x) dx?', null, '[ln x]₁^e = ln e − ln 1 = 1.', 14 from public.oral_topics where slug = 'integralszamitas'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '7c2cd718-bc12-cb45-d7e9-4d19299f8110', id, 'keplet', 'Mennyi ∫₁² 3x² dx?', null, '[x³]₁² = 8 − 1 = 7.', 15 from public.oral_topics where slug = 'integralszamitas'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'f1e3af92-0043-517f-cc6c-6d8e2c4e5acd', id, 'fogalom', 'Mi a határozott integrál geometriai jelentése f(x) ≥ 0 esetén?', null, 'Ha f negatív, az integrál a terület ellentettjét (előjeles terület) adja.', 16 from public.oral_topics where slug = 'integralszamitas'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '4a81e1fc-28ad-9768-2308-bf98f4e55963', id, 'keplet', 'Mi az f és g függvények közötti terület, ha f(x) ≥ g(x) az [a; b] intervallumon?', null, 'A felső függvényből vonjuk le az alsót.', 17 from public.oral_topics where slug = 'integralszamitas'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'df33498a-1a86-4f6b-aaf6-26671dab3e91', id, 'keplet', 'Mekkora az y = x és y = x² görbék által közrefogott terület?', null, 'A metszéspontok x = 0 és x = 1, a terület ∫₀¹ (x − x²) dx = 1/2 − 1/3 = 1/6.', 18 from public.oral_topics where slug = 'integralszamitas'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '66423fe5-7be7-b5ca-6d1b-d22841aa7d67', id, 'tetel', 'Mi a forgástest térfogatának képlete, ha az y = f(x) görbét az x tengely körül forgatjuk [a; b]-n?', null, 'A forgástest vékony korongokból áll, amelyek térfogata π · f(x)² dx.', 19 from public.oral_topics where slug = 'integralszamitas'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '1e148c7c-4630-77d8-275d-d9676ecc856f', id, 'keplet', 'Mekkora az y = x egyenes x ∈ [0; 3] szakaszának x tengely körüli forgatásával kapott test térfogata?', null, 'V = π ∫₀³ x² dx = π · 9 = 9π.', 20 from public.oral_topics where slug = 'integralszamitas'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'e92689be-e8eb-6fd0-ffd8-f93de924bea2', id, 'bizonyitas', 'Hogyan vezethető le a gömb térfogata integrálással?', null, 'A [−r; r] intervallum szimmetriája miatt az integrál kétszerese a [0; r]-en vett integrálnak.', 21 from public.oral_topics where slug = 'integralszamitas'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '84a8b7a2-b95b-c628-528e-73c629f356d2', id, 'bizonyitas', 'Hogyan vezethető le a kúp térfogata integrálással?', null, 'Az integrál (r/m)² · m³ / 3 = r² m / 3, π-vel szorozva adódik a kúp térfogata.', 22 from public.oral_topics where slug = 'integralszamitas'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'd67f426b-6fb6-746b-93de-887c1644b7df', id, 'tetel', 'Mi az integrálszámítás első alaptétele?', null, 'Ez az integrálás és deriválás kapcsolatát fejezi ki.', 23 from public.oral_topics where slug = 'integralszamitas'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'd509dbd9-2dce-2a13-2bc6-376eb9108016', id, 'tetel', 'Mi a helyettesítéses integrálás szabálya?', null, 'A láncszabály megfordítása.', 24 from public.oral_topics where slug = 'integralszamitas'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'd633ae89-9808-a757-5646-70657b554925', id, 'keplet', 'Mennyi ∫₀¹ 2x · cos(x²) dx?', null, 'Helyettesítés: u = x², du = 2x dx, az integrál ∫₀¹ cos u du = sin 1.', 25 from public.oral_topics where slug = 'integralszamitas'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'fc17d795-5cfa-dcb4-b4ad-d745b84f8a3d', id, 'tetel', 'Mi a parciális integrálás szabálya?', null, 'A szorzat deriválási szabályának megfordítása.', 26 from public.oral_topics where slug = 'integralszamitas'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '33c86ae9-1910-388e-f8ea-4ef226067000', id, 'keplet', 'Mennyi ∫₀¹ x · eˣ dx?', null, 'Parciális integrálás: [x eˣ − eˣ]₀¹ = (e − e) − (0 − 1) = 1.', 27 from public.oral_topics where slug = 'integralszamitas'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '5d9649fe-4994-a49c-e25f-40e46af5e917', id, 'fogalom', 'Mi az integrálszámítás középértéktétele szerinti átlagérték egy f függvényre [a; b]-n?', null, 'A határozott integrál és az intervallum hosszának hányadosa.', 28 from public.oral_topics where slug = 'integralszamitas'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'bc9d9c75-e415-75fc-5c5a-37a88443ee4f', id, 'keplet', 'Mennyi az f(x) = x² függvény átlagértéke [0; 3]-on?', null, '(1/3) · ∫₀³ x² dx = 9/3 = 3.', 29 from public.oral_topics where slug = 'integralszamitas'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '19e7fea5-1577-a612-c92f-5c2834530099', id, 'tetel', 'Mit állít az integrál additivitása?', null, 'Az intervallum szétvágható, az integrál ennek megfelelően összeadódik.', 30 from public.oral_topics where slug = 'integralszamitas'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'c91f9812-cadf-7353-6421-d20f4bf2087b', id, 'tetel', 'Mit mond ki az integrál linearitása?', null, 'Az integrál konstans szorzót kiemelhetjük, összegeket tagonként integrálhatunk.', 31 from public.oral_topics where slug = 'integralszamitas'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '41ca5701-8b22-2d51-2fe7-32a38659afbe', id, 'keplet', 'Mennyi ∫₀¹ 1/(1 + x²) dx?', null, '[arctg x]₀¹ = π/4 − 0.', 32 from public.oral_topics where slug = 'integralszamitas'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'c226a080-b9ae-3f34-d45c-e67854632f4f', id, 'fogalom', 'Mi az improprius integrál?', null, 'Például ∫₁^∞ 1/x² dx = lim ∫₁ᵇ 1/x² dx = 1.', 33 from public.oral_topics where slug = 'integralszamitas'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'e6bdaed4-f1e0-28e9-1e92-dc5070228a37', id, 'keplet', 'Mennyi ∫₁^∞ 1/x² dx?', null, '[−1/x]₁^b → 1 − 1/b → 1.', 34 from public.oral_topics where slug = 'integralszamitas'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '87b8961f-e131-5f3d-ae6b-fb0c98ac72ea', id, 'keplet', 'Mi az y = f(x) görbe [a; b] fölötti ívhosszának képlete?', null, 'Az ívhossz a differenciális hosszúságelem √(dx² + dy²)-ból adódik.', 35 from public.oral_topics where slug = 'integralszamitas'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'caf8a96f-e857-af1a-9a11-08a9a6ca2c56', id, 'bizonyitas', 'Hogyan bizonyítható a Newton–Leibniz-tétel az első alaptételből?', null, 'Két függvény, amelynek deriváltja megegyezik, konstansban különbözik.', 36 from public.oral_topics where slug = 'integralszamitas'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'e1bb25fd-1a14-de62-282c-8bf4e2b00dc2', id, 'keplet', 'Mennyi a ∫ (3x² + 2x) dx?', null, 'Tagonkénti integrálás: 3 · x³/3 + 2 · x²/2.', 37 from public.oral_topics where slug = 'integralszamitas'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'eed216f7-a551-cb01-9bb9-5d01d8b829ae', id, 'keplet', 'Mennyi az f(x) = x · sin x egyik primitív függvénye?', null, 'Parciális integrálással: −x cos x + ∫ cos x dx = −x cos x + sin x.', 38 from public.oral_topics where slug = 'integralszamitas'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '0c61f67c-525a-7a55-942f-c7297f5e131d', id, 'keplet', 'Mennyi ∫₀² (x + 1) dx?', null, '[x²/2 + x]₀² = 2 + 2 = 4.', 39 from public.oral_topics where slug = 'integralszamitas'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '970a2dd2-7fd6-09f8-d22e-85add9de0f84', id, 'keplet', 'Mennyi ∫₀¹ eˣ dx?', null, '[eˣ]₀¹ = e − 1.', 40 from public.oral_topics where slug = 'integralszamitas'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'd1fb2896-a3a9-d0aa-4c15-56814829f643', id, 'keplet', 'Mennyi ∫₁⁴ √x dx?', null, '[(2/3) x^(3/2)]₁⁴ = (2/3)(8 − 1) = 14/3.', 41 from public.oral_topics where slug = 'integralszamitas'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '70ccf02f-7f0b-7a07-a639-694b8c257d3b', id, 'keplet', 'Mennyi ∫₀^(π/2) cos x dx?', null, '[sin x]₀^(π/2) = 1 − 0.', 42 from public.oral_topics where slug = 'integralszamitas'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '4bae8e4f-7048-c53f-741a-07c3e1c474c9', id, 'keplet', 'Mennyi ∫ 1/x² dx (x ≠ 0)?', null, '1/x² = x⁻², primitívja x⁻¹ / (−1).', 43 from public.oral_topics where slug = 'integralszamitas'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '354ec72e-36c2-1ce8-713e-b93b125bb4ed', id, 'keplet', 'Mennyi ∫₀¹ (3x² − 2x) dx?', null, '[x³ − x²]₀¹ = 1 − 1 = 0.', 44 from public.oral_topics where slug = 'integralszamitas'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '543f027e-d8d4-237a-2ed2-dc35207e34a7', id, 'keplet', 'Mekkora az y = x² és y = 2x által közrefogott terület?', null, 'A metszéspontok 0 és 2, ∫₀² (2x − x²) dx = 4 − 8/3 = 4/3.', 45 from public.oral_topics where slug = 'integralszamitas'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '49eab8fa-6821-fb14-d781-0ee7771aa2f8', id, 'keplet', 'Mekkora az y = sin x grafikonja és az x tengely közötti terület [0; π]-n?', null, '∫₀^π sin x dx = 2.', 46 from public.oral_topics where slug = 'integralszamitas'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'dd178068-bc76-49e5-fea2-57373d977480', id, 'keplet', 'Mennyi az ∫₋₁¹ x³ dx értéke?', null, 'Páratlan függvény szimmetrikus intervallumon vett integrálja 0.', 47 from public.oral_topics where slug = 'integralszamitas'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'a6f48461-d22a-f037-a3fd-29181c590700', id, 'tetel', 'Mit állít a páros függvény integráljáról a szimmetrikus intervallumon?', null, 'A grafikon az y tengelyre szimmetrikus, a két fél terület egyenlő.', 48 from public.oral_topics where slug = 'integralszamitas'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '582b9f4e-e44e-38b1-141c-987dbbe1c5b5', id, 'keplet', 'Mekkora az y = √x görbe x tengely körüli forgatásával kapott test térfogata [0; 4]-en?', null, 'V = π ∫₀⁴ x dx = π · 8 = 8π.', 49 from public.oral_topics where slug = 'integralszamitas'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'd0db9b89-8771-4ebd-3cff-b2256bab875a', id, 'keplet', 'Mennyi az 1/x primitív függvénye x < 0-ra?', null, 'A ln|x| deriváltja minden x ≠ 0-ra 1/x.', 50 from public.oral_topics where slug = 'integralszamitas'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '3a38463b-152c-b2ab-200f-e0c7dc970e4b', id, 'keplet', 'Egy test sebessége v(t) = 3t m/s. Mekkora utat tesz meg 0-tól 4 s-ig?', null, 's = ∫₀⁴ 3t dt = [1,5t²]₀⁴ = 24.', 51 from public.oral_topics where slug = 'integralszamitas'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select '3d5b8d66-1223-0bf0-8103-dc6da7d1b845', id, 'fogalom', 'Mi a Riemann-integrál alsó és felső közelítő összege?', null, 'Ha a két összeg közös határértéke létezik, ez a határozott integrál.', 52 from public.oral_topics where slug = 'integralszamitas'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'a6a781f6-51fd-756b-a3f1-313510e44c5e', id, 'keplet', 'Mennyi ∫₀¹ 2x · (x² + 1)³ dx?', null, 'u = x² + 1, ∫₁² u³ du = (16 − 1) / 4 = 15/4.', 53 from public.oral_topics where slug = 'integralszamitas'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
insert into public.oral_questions (id, topic_id, kind, prompt, hint, explanation, sort_order) select 'b0bd9fd1-996c-6099-3f37-cfb0fd4443a2', id, 'bizonyitas', 'Hogyan bizonyítható, hogy az xⁿ primitív függvénye xⁿ⁺¹/(n + 1) (n ≠ −1)?', null, 'A primitív függvény definíciója szerint a deriváltnak kell visszaadnia az eredeti függvényt.', 54 from public.oral_topics where slug = 'integralszamitas'
on conflict (id) do update set kind = excluded.kind, prompt = excluded.prompt, hint = excluded.hint, explanation = excluded.explanation, sort_order = excluded.sort_order;
delete from public.oral_question_options where question_id in ('b9b53e75-91af-dbeb-3e58-c844bda20af0','8f1850bf-98d1-435a-7239-1da1ce2c63d0','cb50a31c-f1a9-705f-358b-caec414d0f3b','f8676f7a-3a92-89c4-9aa7-42157833d52a','380ca03a-f9b4-77e3-bbfb-b5852ed4d30b','14841623-f358-4127-09c9-7f33337de7c1','c9e1bbd0-4e10-848e-928c-3c4c6e108793','751b545f-c61d-939c-e544-6b19de415f67','03632206-8098-6f98-7500-43680119e909','8a2ae269-dcdb-5abb-8cac-f8243217fcd3','26aabfb4-047d-8559-6f57-8ddeb3f31110','9b4579a3-04cc-d5c8-055d-f9e6b34ab9e1','4ccbb3a3-b2df-9e51-c5bf-f5ecf817dc3e','bc2c4288-acc9-d8c4-407c-d0d7d48f78ed','7c2cd718-bc12-cb45-d7e9-4d19299f8110','f1e3af92-0043-517f-cc6c-6d8e2c4e5acd','4a81e1fc-28ad-9768-2308-bf98f4e55963','df33498a-1a86-4f6b-aaf6-26671dab3e91','66423fe5-7be7-b5ca-6d1b-d22841aa7d67','1e148c7c-4630-77d8-275d-d9676ecc856f','e92689be-e8eb-6fd0-ffd8-f93de924bea2','84a8b7a2-b95b-c628-528e-73c629f356d2','d67f426b-6fb6-746b-93de-887c1644b7df','d509dbd9-2dce-2a13-2bc6-376eb9108016','d633ae89-9808-a757-5646-70657b554925','fc17d795-5cfa-dcb4-b4ad-d745b84f8a3d','33c86ae9-1910-388e-f8ea-4ef226067000','5d9649fe-4994-a49c-e25f-40e46af5e917','bc9d9c75-e415-75fc-5c5a-37a88443ee4f','19e7fea5-1577-a612-c92f-5c2834530099','c91f9812-cadf-7353-6421-d20f4bf2087b','41ca5701-8b22-2d51-2fe7-32a38659afbe','c226a080-b9ae-3f34-d45c-e67854632f4f','e6bdaed4-f1e0-28e9-1e92-dc5070228a37','87b8961f-e131-5f3d-ae6b-fb0c98ac72ea','caf8a96f-e857-af1a-9a11-08a9a6ca2c56','e1bb25fd-1a14-de62-282c-8bf4e2b00dc2','eed216f7-a551-cb01-9bb9-5d01d8b829ae','0c61f67c-525a-7a55-942f-c7297f5e131d','970a2dd2-7fd6-09f8-d22e-85add9de0f84','d1fb2896-a3a9-d0aa-4c15-56814829f643','70ccf02f-7f0b-7a07-a639-694b8c257d3b','4bae8e4f-7048-c53f-741a-07c3e1c474c9','354ec72e-36c2-1ce8-713e-b93b125bb4ed','543f027e-d8d4-237a-2ed2-dc35207e34a7','49eab8fa-6821-fb14-d781-0ee7771aa2f8','dd178068-bc76-49e5-fea2-57373d977480','a6f48461-d22a-f037-a3fd-29181c590700','582b9f4e-e44e-38b1-141c-987dbbe1c5b5','d0db9b89-8771-4ebd-3cff-b2256bab875a','3a38463b-152c-b2ab-200f-e0c7dc970e4b','3d5b8d66-1223-0bf0-8103-dc6da7d1b845','a6a781f6-51fd-756b-a3f1-313510e44c5e','b0bd9fd1-996c-6099-3f37-cfb0fd4443a2');
insert into public.oral_question_options (id, question_id, position, text, is_correct) values
('6b4afbac-f409-39bc-1f7e-26f3904efd09', 'b9b53e75-91af-dbeb-3e58-c844bda20af0', 1, 'F primitív függvénye f-nek, ha F′(x) = f(x)', true),
('e2ca0452-fedb-1a8b-3be4-2b6d225570dc', 'b9b53e75-91af-dbeb-3e58-c844bda20af0', 2, 'F primitív függvénye f-nek, ha F(x) = f′(x)', false),
('8ebb0cac-7726-b230-400d-df17c653124e', 'b9b53e75-91af-dbeb-3e58-c844bda20af0', 3, 'F primitív függvénye f-nek, ha F(x) = f(x) + c', false),
('71bc515a-e398-9eb8-fd06-16e2f7a61f10', 'b9b53e75-91af-dbeb-3e58-c844bda20af0', 4, 'F primitív függvénye f-nek, ha F(x) = f(x)²', false),
('fea51df2-a332-5625-1e8d-0857803e729e', '8f1850bf-98d1-435a-7239-1da1ce2c63d0', 1, 'Az f függvény összes primitív függvényét (F(x) + C)', true),
('746b0e6c-8133-3675-24f3-55137922877d', '8f1850bf-98d1-435a-7239-1da1ce2c63d0', 2, 'Az f függvény deriváltját', false),
('ded96e3c-cc56-4223-6abf-1d5ed2d45662', '8f1850bf-98d1-435a-7239-1da1ce2c63d0', 3, 'Az f függvény grafikonja alatti területet [a; b]-n', false),
('8ebb94f2-c113-9311-fb9a-bae8bc3a7ec6', '8f1850bf-98d1-435a-7239-1da1ce2c63d0', 4, 'Az f függvény legnagyobb értékét', false),
('3860ecaa-82d0-39ec-06bf-eabfd6cd4a19', 'cb50a31c-f1a9-705f-358b-caec414d0f3b', 1, 'n · xⁿ⁻¹ + C', false),
('8e2a3b33-4cd6-2a0a-e22f-424487df81fc', 'cb50a31c-f1a9-705f-358b-caec414d0f3b', 2, 'xⁿ⁺¹ + C', false),
('29b05b69-89de-a0af-730e-11304725fa2e', 'cb50a31c-f1a9-705f-358b-caec414d0f3b', 3, 'xⁿ⁺¹ / (n + 1) + C', true),
('e1e87c4a-f15c-9f59-cf51-4943dcf43381', 'cb50a31c-f1a9-705f-358b-caec414d0f3b', 4, 'xⁿ⁻¹ / (n − 1) + C', false),
('ea6a9d68-d286-5ff7-7a42-06235102d5e4', 'f8676f7a-3a92-89c4-9aa7-42157833d52a', 1, 'x · ln x + C', false),
('1892e2c2-0f82-9ad8-0157-3630ae85bfc3', 'f8676f7a-3a92-89c4-9aa7-42157833d52a', 2, 'ln x + C', true),
('c6fc164b-7765-b4f5-b067-03e582351afa', 'f8676f7a-3a92-89c4-9aa7-42157833d52a', 3, '−1/x² + C', false),
('3b927656-0cc1-cef1-c4b0-2a49d1f51e05', 'f8676f7a-3a92-89c4-9aa7-42157833d52a', 4, '1/x² + C', false),
('05fb9b45-4c40-2c2b-cf44-265a04d70145', '380ca03a-f9b4-77e3-bbfb-b5852ed4d30b', 1, 'x · eˣ + C', false),
('bba9c0a9-fe65-c1b0-7a3f-42978254989b', '380ca03a-f9b4-77e3-bbfb-b5852ed4d30b', 2, 'eˣ / x + C', false),
('d20db037-bdc3-7267-793d-ff5ec8b98c56', '380ca03a-f9b4-77e3-bbfb-b5852ed4d30b', 3, 'eˣ + C', true),
('dd45a37a-6551-ef3a-8ef9-e80ac803e6eb', '380ca03a-f9b4-77e3-bbfb-b5852ed4d30b', 4, 'eˣ⁺¹ / (x + 1) + C', false),
('7e3d1a18-db25-b5b9-70ee-271a03bd03ea', '14841623-f358-4127-09c9-7f33337de7c1', 1, 'aˣ · ln a + C', false),
('afd9aafc-a5cf-5a0a-d8a0-ce28eb025b74', '14841623-f358-4127-09c9-7f33337de7c1', 2, 'aˣ⁺¹ / (x + 1) + C', false),
('6ec57799-dfde-f606-b4bf-100fcee0caf2', '14841623-f358-4127-09c9-7f33337de7c1', 3, 'a · x + C', false),
('3ffe8e34-241f-86c9-d022-422fe06ce3a8', '14841623-f358-4127-09c9-7f33337de7c1', 4, 'aˣ / ln a + C', true),
('f21d7a7b-5846-adb3-56d2-0bb1b36f2944', 'c9e1bbd0-4e10-848e-928c-3c4c6e108793', 1, 'tg x + C', false),
('80273213-c85a-b7be-2376-04c2012da87f', 'c9e1bbd0-4e10-848e-928c-3c4c6e108793', 2, '−cos x + C', true),
('571e4b3a-4687-63a7-0f78-0d17959e00c7', 'c9e1bbd0-4e10-848e-928c-3c4c6e108793', 3, 'cos x + C', false),
('ad669e9a-74f1-60e4-5fdf-e37003c2d6f4', 'c9e1bbd0-4e10-848e-928c-3c4c6e108793', 4, 'sin x + C', false),
('a3ff486b-ba4a-105b-274a-2c6e35f02ca3', '751b545f-c61d-939c-e544-6b19de415f67', 1, 'sin x + C', true),
('4325a117-c975-4562-48aa-e129ae2f5e63', '751b545f-c61d-939c-e544-6b19de415f67', 2, '−sin x + C', false),
('d231e03b-580e-d3cb-0e2d-2f39c47cb8a2', '751b545f-c61d-939c-e544-6b19de415f67', 3, 'cos x + C', false),
('44ff1a7e-0c1c-f987-ce86-71ed6f49c1c7', '751b545f-c61d-939c-e544-6b19de415f67', 4, 'tg x + C', false),
('e7188641-27b6-a416-95a1-92cddae29f8b', '03632206-8098-6f98-7500-43680119e909', 1, 'ctg x + C', false),
('cdeb5111-49b1-65cc-e89a-ffdb8b1c86e5', '03632206-8098-6f98-7500-43680119e909', 2, '1 / sin x + C', false),
('8e3e670e-c643-e8f2-197e-00858714035b', '03632206-8098-6f98-7500-43680119e909', 3, 'tg x + C', true),
('c0589556-cc54-9760-381d-fd03bff4c5cd', '03632206-8098-6f98-7500-43680119e909', 4, '−tg x + C', false),
('f5fe143d-2973-7632-d2c9-2a0338945e39', '8a2ae269-dcdb-5abb-8cac-f8243217fcd3', 1, '1 / (2x) + C', false),
('4cb6aef5-a49b-9ba1-eada-cb41553f7c2a', '8a2ae269-dcdb-5abb-8cac-f8243217fcd3', 2, 'ln(1 + x²) + C', false),
('5a3d3793-3b5c-5cab-a4a9-8c36fc9664c0', '8a2ae269-dcdb-5abb-8cac-f8243217fcd3', 3, 'arctg x + C', true),
('88f043c9-40f8-01b2-a485-7c5e49971a0e', '8a2ae269-dcdb-5abb-8cac-f8243217fcd3', 4, 'arcsin x + C', false),
('5525f469-5f70-2c08-2d9c-7d624cc11bb7', '26aabfb4-047d-8559-6f57-8ddeb3f31110', 1, '∫ₐᵇ f(x) dx = F(b) + F(a)', false),
('67591744-ceac-6228-930e-aecc1ad53091', '26aabfb4-047d-8559-6f57-8ddeb3f31110', 2, '∫ₐᵇ f(x) dx = f(b) − f(a)', false),
('67d8c719-f107-bf55-5d8a-2ff108de9243', '26aabfb4-047d-8559-6f57-8ddeb3f31110', 3, 'Ha F primitív függvénye f-nek [a; b]-n, akkor ∫ₐᵇ f(x) dx = F(b) − F(a)', true),
('6e0fab85-98a7-d97c-401c-c3896adfd536', '26aabfb4-047d-8559-6f57-8ddeb3f31110', 4, '∫ₐᵇ f(x) dx = F(a) − F(b)', false),
('f52945c6-808f-4b14-b15e-d376de83cb12', '9b4579a3-04cc-d5c8-055d-f9e6b34ab9e1', 1, '3', false),
('b0048e67-9ffb-265c-61be-5fadb2f76609', '9b4579a3-04cc-d5c8-055d-f9e6b34ab9e1', 2, '9/2', false),
('8a2cf743-b397-f9f4-aed9-aa31de210c6e', '9b4579a3-04cc-d5c8-055d-f9e6b34ab9e1', 3, '9', true),
('a3f20589-6e7c-7868-3989-79abb38f56ff', '9b4579a3-04cc-d5c8-055d-f9e6b34ab9e1', 4, '27', false),
('5283d2ec-4c56-2d65-5021-02fe2dc22737', '4ccbb3a3-b2df-9e51-c5bf-f5ecf817dc3e', 1, '0', false),
('de6cdf22-3c11-8b07-2b05-f085615c9037', '4ccbb3a3-b2df-9e51-c5bf-f5ecf817dc3e', 2, '1', false),
('fd965037-bf03-ea52-ce64-8bd30eb5f9f8', '4ccbb3a3-b2df-9e51-c5bf-f5ecf817dc3e', 3, '−2', false),
('f1b1349b-3865-9112-68a0-479bdd77c1ba', '4ccbb3a3-b2df-9e51-c5bf-f5ecf817dc3e', 4, '2', true),
('b34d9af6-0c18-b44e-665b-08cbab5ece53', 'bc2c4288-acc9-d8c4-407c-d0d7d48f78ed', 1, '1', true),
('7f204fc3-4213-39da-efa4-013fc73d8ba0', 'bc2c4288-acc9-d8c4-407c-d0d7d48f78ed', 2, 'e', false),
('e3cf0c5d-5c69-7d08-49ed-82dbd0188fc7', 'bc2c4288-acc9-d8c4-407c-d0d7d48f78ed', 3, '0', false),
('a4f9c117-27b7-9469-ef03-dc35b9e08845', 'bc2c4288-acc9-d8c4-407c-d0d7d48f78ed', 4, 'e − 1', false),
('f1e51538-f429-c427-f5a8-4ac3008d6fe2', '7c2cd718-bc12-cb45-d7e9-4d19299f8110', 1, '8', false),
('42fad0f3-ff22-a5ca-3dbe-f2c1fae1e9c8', '7c2cd718-bc12-cb45-d7e9-4d19299f8110', 2, '7', true),
('c9daaddb-966a-e2e5-621e-d02c246cfd08', '7c2cd718-bc12-cb45-d7e9-4d19299f8110', 3, '3', false),
('66c0c339-3c6c-52d4-6aea-44954791878c', '7c2cd718-bc12-cb45-d7e9-4d19299f8110', 4, '9', false),
('e20f03ff-9837-129c-4e25-b9b7f791e9be', 'f1e3af92-0043-517f-cc6c-6d8e2c4e5acd', 1, 'Az f grafikonjának hossza', false),
('dcc029ab-2a28-b68a-1fa1-2672cb96803c', 'f1e3af92-0043-517f-cc6c-6d8e2c4e5acd', 2, 'Az f legnagyobb értéke [a; b]-n', false),
('fb7daf7f-693e-3a2b-d47e-ce4eb57396b1', 'f1e3af92-0043-517f-cc6c-6d8e2c4e5acd', 3, 'Az f derivált értéke b-ben', false),
('4ce5dad9-e3b8-0dee-53cf-16cc6e264452', 'f1e3af92-0043-517f-cc6c-6d8e2c4e5acd', 4, 'Az f grafikonja, az x tengely és az x = a, x = b egyenesek által határolt síkidom területe', true),
('b0cd2b92-9ef9-1634-6f5a-d52294d3e644', '4a81e1fc-28ad-9768-2308-bf98f4e55963', 1, '∫ₐᵇ (f(x) + g(x)) dx', false),
('6d19bd8b-6765-2b2a-5e63-c357ed1b4116', '4a81e1fc-28ad-9768-2308-bf98f4e55963', 2, '∫ₐᵇ f(x) · g(x) dx', false),
('27d11349-b54b-834a-8fe2-eb75c49b4ecc', '4a81e1fc-28ad-9768-2308-bf98f4e55963', 3, '∫ₐᵇ (g(x) − f(x)) dx', false),
('efc0adf2-f00b-0f04-01b3-37c4b3949966', '4a81e1fc-28ad-9768-2308-bf98f4e55963', 4, '∫ₐᵇ (f(x) − g(x)) dx', true),
('4d2e9e3b-106c-bd3c-033b-814f2391a6cf', 'df33498a-1a86-4f6b-aaf6-26671dab3e91', 1, '1/6', true),
('17830b32-6725-2a5b-6909-aeadd5c5ef90', 'df33498a-1a86-4f6b-aaf6-26671dab3e91', 2, '1/3', false),
('22146d6b-c51c-4ee1-f4c9-e24cb245bbe7', 'df33498a-1a86-4f6b-aaf6-26671dab3e91', 3, '1/2', false),
('a2361df3-a056-02aa-afe5-413cde714934', 'df33498a-1a86-4f6b-aaf6-26671dab3e91', 4, '1/4', false),
('c8c3d236-7b7a-e9b2-a238-093a748af1d0', '66423fe5-7be7-b5ca-6d1b-d22841aa7d67', 1, 'V = 2π · ∫ₐᵇ f(x) dx', false),
('08cf5b0e-f807-ed0d-d8d5-9d01e4135414', '66423fe5-7be7-b5ca-6d1b-d22841aa7d67', 2, 'V = π · ∫ₐᵇ f(x)² dx', true),
('082a2597-b1ae-c334-e627-aa2ae7cdcf4d', '66423fe5-7be7-b5ca-6d1b-d22841aa7d67', 3, 'V = ∫ₐᵇ f(x)² dx', false),
('68d382fd-3154-175e-1750-6a4c9e0d1f01', '66423fe5-7be7-b5ca-6d1b-d22841aa7d67', 4, 'V = π · ∫ₐᵇ f(x) dx', false),
('2576ad1d-ed31-a1ff-1fab-565a0c2808a1', '1e148c7c-4630-77d8-275d-d9676ecc856f', 1, 'π', false),
('770f8de6-69a8-b2e3-5ca7-70f01d422ad2', '1e148c7c-4630-77d8-275d-d9676ecc856f', 2, '9π', true),
('45f73e8f-9234-bfcf-33df-c98afcfd965f', '1e148c7c-4630-77d8-275d-d9676ecc856f', 3, '27π', false),
('3714e0b2-5d8a-ab5e-01a5-c24f39e259fd', '1e148c7c-4630-77d8-275d-d9676ecc856f', 4, '3π', false),
('6450b0ed-6be2-9794-782c-1c6036f8fdbf', 'e92689be-e8eb-6fd0-ffd8-f93de924bea2', 1, 'A gömb az y = √(r² − x²) félkör x tengely körüli forgatásával keletkezik: V = ∫₋ᵣʳ (r² − x²) dx = 4r³/3', false),
('fd6ff875-344c-9eae-0892-247fbeb35963', 'e92689be-e8eb-6fd0-ffd8-f93de924bea2', 2, 'A gömb az y = r² − x² görbe forgatásával keletkezik: V = π ∫₋ᵣʳ (r² − x²)² dx', false),
('7a48a4a2-228e-4a86-b64d-307268a9bcbc', 'e92689be-e8eb-6fd0-ffd8-f93de924bea2', 3, 'A gömb az y = √(r² − x²) félkör x tengely körüli forgatásával keletkezik: V = π ∫₋ᵣʳ (r² − x²) dx = π (2r³ − 2r³/3) = 4πr³/3', true),
('574e8872-965d-22a2-85bf-a7e27198a7a6', 'e92689be-e8eb-6fd0-ffd8-f93de924bea2', 4, 'A gömb az y = r félkör x tengely körüli forgatásával keletkezik: V = π ∫₋ᵣʳ r² dx = 2πr³', false),
('af7f5336-7aa0-4eb3-041f-2de783717f61', '84a8b7a2-b95b-c628-528e-73c629f356d2', 1, 'Az y = (r/m)x egyenes forgatásával: V = π ∫₀ᵐ (r x / m) dx = π r m / 2', false),
('83321453-72f9-aa40-8c78-6c8ce0ca7e0f', '84a8b7a2-b95b-c628-528e-73c629f356d2', 2, 'Az y = (r/m)x egyenes x tengely körüli forgatásával: V = π ∫₀ᵐ (r x / m)² dx = π r² m / 3', true),
('fb22080f-1a02-5789-c382-d8864d2a8fbc', '84a8b7a2-b95b-c628-528e-73c629f356d2', 3, 'Az y = r egyenes forgatásával: V = π ∫₀ᵐ r² dx = π r² m', false),
('40a54907-8bf0-3cd1-646d-dc1d4c553d17', '84a8b7a2-b95b-c628-528e-73c629f356d2', 4, 'Az y = (r/m)x egyenes forgatásával: V = ∫₀ᵐ (r x / m)² dx = r² m / 3', false),
('01b038dd-94fa-f068-0858-9ba08f127163', 'd67f426b-6fb6-746b-93de-887c1644b7df', 1, 'Ha f folytonos, akkor ∫ₐˣ f(t) dt = f(x)', false),
('077ac948-945c-6439-8da0-cd66d7c26a97', 'd67f426b-6fb6-746b-93de-887c1644b7df', 2, 'Ha f differenciálható, akkor f′ integrálható és ∫ f′ = 0', false),
('88da6ff5-4250-0092-6e85-9fb89ba7ed96', 'd67f426b-6fb6-746b-93de-887c1644b7df', 3, 'Ha f folytonos, akkor F(x) = ∫ₐˣ f(t) dt = f′(x)', false),
('5d22f48b-3a25-bdcd-9678-c46d4f791388', 'd67f426b-6fb6-746b-93de-887c1644b7df', 4, 'Ha f folytonos, akkor F(x) = ∫ₐˣ f(t) dt differenciálható és F′(x) = f(x)', true),
('925d45b7-2d97-2273-5cb8-b32b14cb8de4', 'd509dbd9-2dce-2a13-2bc6-376eb9108016', 1, '∫ f(g(x)) dx = F(g(x)) + C', false),
('c2d57fe1-c0cd-f507-c395-b80ae47ac122', 'd509dbd9-2dce-2a13-2bc6-376eb9108016', 2, '∫ f(g(x)) · g′(x) dx = f(g(x)) + C', false),
('66e2ae55-46e9-076f-ba09-6142a1c7fbc0', 'd509dbd9-2dce-2a13-2bc6-376eb9108016', 3, '∫ f(g(x)) · g(x) dx = F(g(x)) + C', false),
('1e52166b-8bf6-bede-a394-38b824defb0a', 'd509dbd9-2dce-2a13-2bc6-376eb9108016', 4, '∫ f(g(x)) · g′(x) dx = F(g(x)) + C, ahol F′ = f', true),
('162a1e51-56d9-1917-ac89-858308248b25', 'd633ae89-9808-a757-5646-70657b554925', 1, 'sin 1', true),
('cee67440-1575-3926-32e1-2f7a39bc66bb', 'd633ae89-9808-a757-5646-70657b554925', 2, 'cos 1', false),
('45fe5b91-53dd-9b15-1c2a-4295b8269095', 'd633ae89-9808-a757-5646-70657b554925', 3, '1', false),
('1607645d-948b-a00a-4607-33a1d62a1120', 'd633ae89-9808-a757-5646-70657b554925', 4, '2 sin 1', false),
('40d36e5a-d77b-bc58-037b-ef08b43acf94', 'fc17d795-5cfa-dcb4-b4ad-d745b84f8a3d', 1, '∫ f · g′ dx = f′ · g′ − ∫ f · g dx', false),
('f21d81ec-2d16-705c-f1db-cb4197e5ca4b', 'fc17d795-5cfa-dcb4-b4ad-d745b84f8a3d', 2, '∫ f · g′ dx = f · g + ∫ f′ · g dx', false),
('9ebc2197-cb70-fc56-9b9d-f4fa7f44c9e8', 'fc17d795-5cfa-dcb4-b4ad-d745b84f8a3d', 3, '∫ f · g′ dx = f′ · g − ∫ f · g′ dx', false),
('996afec0-2cdb-8634-e0a3-3be1a36e4fb6', 'fc17d795-5cfa-dcb4-b4ad-d745b84f8a3d', 4, '∫ f · g′ dx = f · g − ∫ f′ · g dx', true),
('b7ac28d4-465b-33a2-db58-ab6c773bdb85', '33c86ae9-1910-388e-f8ea-4ef226067000', 1, 'e − 1', false),
('462858c4-103b-386e-c21b-57ca09f0ba16', '33c86ae9-1910-388e-f8ea-4ef226067000', 2, '0', false),
('b2f0dc10-e2f7-0f85-ce8c-7baa3a3364dc', '33c86ae9-1910-388e-f8ea-4ef226067000', 3, '1', true),
('cae51442-36c2-f716-db28-e94cba364e94', '33c86ae9-1910-388e-f8ea-4ef226067000', 4, 'e', false),
('c4e65b26-9ccb-277a-c764-daf90b34c603', '5d9649fe-4994-a49c-e25f-40e46af5e917', 1, '(f(a) + f(b)) / 2', false),
('486c5f29-ea30-69d9-0ebb-c4a966079668', '5d9649fe-4994-a49c-e25f-40e46af5e917', 2, '(b − a) · ∫ₐᵇ f(x) dx', false),
('5755f698-0e75-068a-16a2-26187f3a4243', '5d9649fe-4994-a49c-e25f-40e46af5e917', 3, '(1 / (b − a)) · ∫ₐᵇ f(x) dx', true),
('49c44def-5e8b-ff76-45c1-d2c2066c89ba', '5d9649fe-4994-a49c-e25f-40e46af5e917', 4, '∫ₐᵇ f(x) dx', false),
('fad2e11a-9478-8a21-c1a3-ac1461162f99', 'bc9d9c75-e415-75fc-5c5a-37a88443ee4f', 1, '1', false),
('8b845fcf-5a16-6b9b-a81c-1ba4db79e58e', 'bc9d9c75-e415-75fc-5c5a-37a88443ee4f', 2, '3', true),
('f9898c55-663a-6354-1cca-ae7ac820ecec', 'bc9d9c75-e415-75fc-5c5a-37a88443ee4f', 3, '9', false),
('0c8e2dd3-6f8a-95f4-03cc-48558f19829d', 'bc9d9c75-e415-75fc-5c5a-37a88443ee4f', 4, '9/2', false),
('8395da4c-e910-7c08-a3f2-1400c2c40c04', '19e7fea5-1577-a612-c92f-5c2834530099', 1, '∫ₐᵇ f dx = ∫_a^c f dx · ∫_c^b f dx', false),
('e255252d-2a94-9660-7002-531086038406', '19e7fea5-1577-a612-c92f-5c2834530099', 2, '∫ₐᵇ f dx = ∫_a^c f dx − ∫_c^b f dx', false),
('845c5a44-0bf6-6f37-c2e9-9d20074cbb90', '19e7fea5-1577-a612-c92f-5c2834530099', 3, '∫ₐᵇ f dx = ∫_a^c f dx + ∫ₐᵇ f dx', false),
('b75eda0f-fa66-a965-d120-0873b2a07dff', '19e7fea5-1577-a612-c92f-5c2834530099', 4, '∫ₐᵇ f dx = ∫_a^c f dx + ∫_c^b f dx, ha a < c < b', true),
('7f01e0fc-d89a-e50e-c4c9-578c36585db2', 'c91f9812-cadf-7353-6421-d20f4bf2087b', 1, '∫ (c · f) = c + ∫ f', false),
('02a65a62-bdd2-3d58-1160-e4b626d496db', 'c91f9812-cadf-7353-6421-d20f4bf2087b', 2, '∫ (c · f + d · g) = c ∫ f + d ∫ g', true),
('a91af044-a14a-c91e-9268-f2f95fe945da', 'c91f9812-cadf-7353-6421-d20f4bf2087b', 3, '∫ (f · g) = ∫ f · ∫ g', false),
('cb9bbc1c-9715-c324-3531-789e7862adf2', 'c91f9812-cadf-7353-6421-d20f4bf2087b', 4, '∫ (f + g) = ∫ f · ∫ g', false),
('84697058-ce60-0fb9-adaf-a1528d2d8200', '41ca5701-8b22-2d51-2fe7-32a38659afbe', 1, 'π/4', true),
('41873216-b5af-1d47-7423-e58265a336a3', '41ca5701-8b22-2d51-2fe7-32a38659afbe', 2, 'π/2', false),
('0720cc59-19a6-7b86-ddc2-a007f7eec818', '41ca5701-8b22-2d51-2fe7-32a38659afbe', 3, '1', false),
('255fdac8-7bb3-3761-01fa-354495d280f8', '41ca5701-8b22-2d51-2fe7-32a38659afbe', 4, 'ln 2', false),
('1c9673ba-5de8-63c4-b474-4666931b36d5', 'c226a080-b9ae-3f34-d45c-e67854632f4f', 1, 'Végtelen intervallumon vagy nem korlátos függvényre vett integrál, határértékként értelmezve', true),
('dd84ca27-7228-63c9-2fe4-cd4119bac711', 'c226a080-b9ae-3f34-d45c-e67854632f4f', 2, 'Olyan integrál, amelynek értéke 0', false),
('fc104650-f7da-33c0-f5db-e75372f07763', 'c226a080-b9ae-3f34-d45c-e67854632f4f', 3, 'Olyan integrál, amelynek nincs primitív függvénye', false),
('ed52b90f-c7b4-e39d-5793-ec6e519d331c', 'c226a080-b9ae-3f34-d45c-e67854632f4f', 4, 'Olyan integrál, amelynek az integrálandó függvénye páros', false),
('446004f9-13a7-fade-1a9a-b6b8d59df59f', 'e6bdaed4-f1e0-28e9-1e92-dc5070228a37', 1, '1', true),
('fcfa7afe-f2df-3db6-47a1-45b2b583bec9', 'e6bdaed4-f1e0-28e9-1e92-dc5070228a37', 2, '∞', false),
('5c677c30-6025-c547-9fd2-07ce6c1559a2', 'e6bdaed4-f1e0-28e9-1e92-dc5070228a37', 3, '0', false),
('164cc07b-a1d9-99b0-3eb2-2e5bcfe1f155', 'e6bdaed4-f1e0-28e9-1e92-dc5070228a37', 4, '1/2', false),
('c502c18b-1520-3ddb-a323-e411850894fe', '87b8961f-e131-5f3d-ae6b-fb0c98ac72ea', 1, '∫ₐᵇ √(1 + f(x)²) dx', false),
('aebbb86e-5436-4859-0691-b02cfc676f34', '87b8961f-e131-5f3d-ae6b-fb0c98ac72ea', 2, '∫ₐᵇ √(1 + (f′(x))²) dx', true),
('005d9b9d-ab3d-f896-4dd3-735d4e18e3cb', '87b8961f-e131-5f3d-ae6b-fb0c98ac72ea', 3, '∫ₐᵇ (1 + f′(x)) dx', false),
('28744cbc-3f75-bae6-13d1-8a511d998973', '87b8961f-e131-5f3d-ae6b-fb0c98ac72ea', 4, '∫ₐᵇ f′(x)² dx', false),
('3676c00e-5ce8-6568-75b7-404d3dee3365', 'caf8a96f-e857-af1a-9a11-08a9a6ca2c56', 1, 'F és G = ∫ₐˣ f közös deriváltja f, ezért F = G, így F(b) − F(a) = ∫ₐᵇ f', false),
('08e4e10b-188d-8874-cf62-a87c5c76c0e3', 'caf8a96f-e857-af1a-9a11-08a9a6ca2c56', 2, 'F és G = ∫ₐˣ f közös deriváltja f, ezért F + G konstans, így F(b) + F(a) = ∫ₐᵇ f', false),
('e53d08c9-1145-f8ce-bb23-4bd176c5f4ad', 'caf8a96f-e857-af1a-9a11-08a9a6ca2c56', 3, 'F′ = G′ miatt F(b) · F(a) = ∫ₐᵇ f', false),
('68bb7f9b-4ea1-1944-9c35-9e2f3d571c95', 'caf8a96f-e857-af1a-9a11-08a9a6ca2c56', 4, 'F és G = ∫ₐˣ f közös deriváltja f, ezért F − G konstans, így F(b) − F(a) = G(b) − G(a) = ∫ₐᵇ f', true),
('33be36cb-4c49-66af-53ae-20ca8fc8f4d6', 'e1bb25fd-1a14-de62-282c-8bf4e2b00dc2', 1, '3x³ + x² + C', false),
('2fa3ea7d-8bd3-8b59-ee16-25bb82ede936', 'e1bb25fd-1a14-de62-282c-8bf4e2b00dc2', 2, 'x³ + x² + C', true),
('c62ed253-1c8e-de27-b201-9c062343511a', 'e1bb25fd-1a14-de62-282c-8bf4e2b00dc2', 3, '6x + 2 + C', false),
('51d33979-f86c-ec84-16c1-690c3c8087f4', 'e1bb25fd-1a14-de62-282c-8bf4e2b00dc2', 4, 'x³ + 2x² + C', false),
('2e94dc1f-2519-4cf2-0d23-b65f0f935027', 'eed216f7-a551-cb01-9bb9-5d01d8b829ae', 1, 'x² · cos x / 2', false),
('f4d3562b-207f-7d2c-1c17-12f4158fcbd9', 'eed216f7-a551-cb01-9bb9-5d01d8b829ae', 2, 'sin x − x · cos x', true),
('1b1fa2b1-f7de-416f-58e2-1fac9de7fd56', 'eed216f7-a551-cb01-9bb9-5d01d8b829ae', 3, 'x · cos x − sin x', false),
('c717159e-7a2d-c3dd-e1a4-b83877e7bcf5', 'eed216f7-a551-cb01-9bb9-5d01d8b829ae', 4, '−x · cos x', false),
('f216d1a4-cadd-a8b4-54e3-3c2efe992240', '0c61f67c-525a-7a55-942f-c7297f5e131d', 1, '2', false),
('02aa68cf-a07f-74bb-d484-4128513fc967', '0c61f67c-525a-7a55-942f-c7297f5e131d', 2, '6', false),
('49a90fc2-38b2-ce2c-d7ee-3a62e568fff2', '0c61f67c-525a-7a55-942f-c7297f5e131d', 3, '3', false),
('c7c7a59a-ebbf-7bc2-5872-c5e464a741ba', '0c61f67c-525a-7a55-942f-c7297f5e131d', 4, '4', true),
('8b94834b-fdda-c694-5660-a76332bdc604', '970a2dd2-7fd6-09f8-d22e-85add9de0f84', 1, '1', false),
('de11d3ca-8be3-a050-7cd4-4945c40a956f', '970a2dd2-7fd6-09f8-d22e-85add9de0f84', 2, 'e + 1', false),
('dc03ee70-0eb3-449b-a412-db32c1b08ab9', '970a2dd2-7fd6-09f8-d22e-85add9de0f84', 3, 'e − 1', true),
('1c1ef2c2-bff8-6d77-c4ae-1fb2d554f7c3', '970a2dd2-7fd6-09f8-d22e-85add9de0f84', 4, 'e', false),
('910b664b-fe5d-64bb-e58c-2a93ad4981fd', 'd1fb2896-a3a9-d0aa-4c15-56814829f643', 1, '2', false),
('4911e354-f978-5fc1-c4db-549dfd9ae108', 'd1fb2896-a3a9-d0aa-4c15-56814829f643', 2, '3', false),
('84f9f78c-d083-4571-c2b9-9d5f0334f116', 'd1fb2896-a3a9-d0aa-4c15-56814829f643', 3, '14/3', true),
('45a1a73f-8c1b-a13c-73dc-48ff03bc958b', 'd1fb2896-a3a9-d0aa-4c15-56814829f643', 4, '7/3', false),
('60141fb9-76e1-f278-4ad5-24a8f5794d18', '70ccf02f-7f0b-7a07-a639-694b8c257d3b', 1, '1', true),
('ad76b403-fd78-e225-a492-82b8f4aa77bd', '70ccf02f-7f0b-7a07-a639-694b8c257d3b', 2, '0', false),
('827deb23-ca59-d3bf-8e71-0fa329362ac8', '70ccf02f-7f0b-7a07-a639-694b8c257d3b', 3, '−1', false),
('c2cf1101-3b59-e31f-203e-042ff709b77b', '70ccf02f-7f0b-7a07-a639-694b8c257d3b', 4, 'π/2', false),
('76d9863f-34e6-b516-7b1b-76b861aefa00', '4bae8e4f-7048-c53f-741a-07c3e1c474c9', 1, '−2/x³ + C', false),
('0871f40c-d26c-20e5-86b1-0aee9d63fa2a', '4bae8e4f-7048-c53f-741a-07c3e1c474c9', 2, '−1/x + C', true),
('4373b54d-677b-1977-978b-242a6fef4046', '4bae8e4f-7048-c53f-741a-07c3e1c474c9', 3, '1/x + C', false),
('a344d50c-01af-d8c1-d3ed-0b4097788b35', '4bae8e4f-7048-c53f-741a-07c3e1c474c9', 4, 'ln x² + C', false),
('f2bf509a-4426-fdad-66e6-d9637401b7a7', '354ec72e-36c2-1ce8-713e-b93b125bb4ed', 1, '0', true),
('f131d0a1-18ca-2fdd-cf9b-db3c7ff557ac', '354ec72e-36c2-1ce8-713e-b93b125bb4ed', 2, '1', false),
('edb6c12c-e3da-783a-c034-e661aef9f179', '354ec72e-36c2-1ce8-713e-b93b125bb4ed', 3, '2', false),
('5211d009-9348-fe88-d26c-6ff6077b2c77', '354ec72e-36c2-1ce8-713e-b93b125bb4ed', 4, '−1', false),
('0ac10ce5-c724-d224-2c64-8a98e66927c4', '543f027e-d8d4-237a-2ed2-dc35207e34a7', 1, '8/3', false),
('7041e3fe-56fc-07eb-7d20-947240b57c7d', '543f027e-d8d4-237a-2ed2-dc35207e34a7', 2, '2', false),
('343eabf7-93b5-047b-1058-d037da12668e', '543f027e-d8d4-237a-2ed2-dc35207e34a7', 3, '4', false),
('2872fc4e-665b-c4f1-70a3-f33500eefab2', '543f027e-d8d4-237a-2ed2-dc35207e34a7', 4, '4/3', true),
('f08b2035-4a08-737e-25be-5434f2d92a37', '49eab8fa-6821-fb14-d781-0ee7771aa2f8', 1, '1', false),
('01d71efb-dc84-02d3-d1ea-026f50209701', '49eab8fa-6821-fb14-d781-0ee7771aa2f8', 2, '0', false),
('505a3fda-168b-4ab4-9462-137ee9b33613', '49eab8fa-6821-fb14-d781-0ee7771aa2f8', 3, 'π', false),
('88e244a7-dd9a-1015-2f1b-ddb06cee6972', '49eab8fa-6821-fb14-d781-0ee7771aa2f8', 4, '2', true),
('41439070-350d-4c02-1ea4-0ee058567bd7', 'dd178068-bc76-49e5-fea2-57373d977480', 1, '1/4', false),
('3678a468-866a-db87-2a22-896306222984', 'dd178068-bc76-49e5-fea2-57373d977480', 2, '2', false),
('e3ecdca1-9c79-af89-9d96-63f236f45c35', 'dd178068-bc76-49e5-fea2-57373d977480', 3, '0', true),
('1108a949-4c66-f5fa-7b0a-d86ff954a526', 'dd178068-bc76-49e5-fea2-57373d977480', 4, '1/2', false),
('ad5b9fd7-fc9e-f0c3-f90b-b157557e7e84', 'a6f48461-d22a-f037-a3fd-29181c590700', 1, '∫₋ₐᵃ f = 0', false),
('ae3dea5d-94b3-998e-1051-e102be75bc45', 'a6f48461-d22a-f037-a3fd-29181c590700', 2, '∫₋ₐᵃ f = ∫₀ᵃ f', false),
('293e527e-16a4-ad2a-8562-d76c95f7c804', 'a6f48461-d22a-f037-a3fd-29181c590700', 3, '∫₋ₐᵃ f = −∫₀ᵃ f', false),
('edcc6d9a-832c-2775-008c-d3bcdddf65af', 'a6f48461-d22a-f037-a3fd-29181c590700', 4, '∫₋ₐᵃ f = 2 · ∫₀ᵃ f', true),
('6b288350-d677-7e1a-03fb-7f1cb9a41a9b', '582b9f4e-e44e-38b1-141c-987dbbe1c5b5', 1, '4π', false),
('54aefecf-fd3a-21d6-ec44-a53d4a7981e0', '582b9f4e-e44e-38b1-141c-987dbbe1c5b5', 2, '2π', false),
('a58f8a4e-fd17-924c-60a3-4a8fc13f0507', '582b9f4e-e44e-38b1-141c-987dbbe1c5b5', 3, '8π', true),
('f1d4bef9-fa0e-5b70-e2f5-d2de657c8edd', '582b9f4e-e44e-38b1-141c-987dbbe1c5b5', 4, '16π', false),
('f74c5dcb-ccde-10c0-d6ed-8ca2e9442052', 'd0db9b89-8771-4ebd-3cff-b2256bab875a', 1, '−ln x + C', false),
('94796560-40e7-3107-a17f-9725335f3bff', 'd0db9b89-8771-4ebd-3cff-b2256bab875a', 2, '1/x² + C', false),
('91870468-1718-2ca5-137c-328bce6adc86', 'd0db9b89-8771-4ebd-3cff-b2256bab875a', 3, 'ln|x| + C', true),
('48c2427d-2392-a389-3bc1-aef928d2a36f', 'd0db9b89-8771-4ebd-3cff-b2256bab875a', 4, 'ln x + C', false),
('1af9681d-0c6f-7c72-78bc-967ecc1941c7', '3a38463b-152c-b2ab-200f-e0c7dc970e4b', 1, '12 m', false),
('75513a1a-0c95-dcb2-0aa9-de60a91713f0', '3a38463b-152c-b2ab-200f-e0c7dc970e4b', 2, '48 m', false),
('edeec846-e856-d696-cd49-cc1d5bf0b642', '3a38463b-152c-b2ab-200f-e0c7dc970e4b', 3, '6 m', false),
('197e3561-d05e-4d7e-3438-9efe6e863b48', '3a38463b-152c-b2ab-200f-e0c7dc970e4b', 4, '24 m', true),
('0fb3376b-b39b-4760-65d5-addecf65091b', '3d5b8d66-1223-0bf0-8103-dc6da7d1b845', 1, 'A függvény átlagával számolt téglalapok összege', false),
('fc312931-d17c-1bf5-adbb-3b15d92efbdb', '3d5b8d66-1223-0bf0-8103-dc6da7d1b845', 2, 'A függvény deriváltjának összege', false),
('35165625-43f0-ee6f-049d-7fb0ef53b4dc', '3d5b8d66-1223-0bf0-8103-dc6da7d1b845', 3, 'A függvény zérushelyeinek összege', false),
('66ee3dce-7315-9bed-58ad-bee3b2016963', '3d5b8d66-1223-0bf0-8103-dc6da7d1b845', 4, 'A függvény minimumával, illetve maximumával számolt téglalapok területének összege az osztás részintervallumain', true),
('010910a6-7fe5-ef79-0cf3-c4e7ab01d033', 'a6a781f6-51fd-756b-a3f1-313510e44c5e', 1, '15/4', true),
('51dcb1aa-9520-b25d-0929-5fe7fc9fb95f', 'a6a781f6-51fd-756b-a3f1-313510e44c5e', 2, '1/4', false),
('ea67c968-6d1a-bd2b-7b1b-8fe1c80aec20', 'a6a781f6-51fd-756b-a3f1-313510e44c5e', 3, '4', false),
('74e48162-e90b-59d6-7e18-799c6f81dc1f', 'a6a781f6-51fd-756b-a3f1-313510e44c5e', 4, '7/4', false),
('93f3acac-c6bf-2cf4-3771-17729651d225', 'b0bd9fd1-996c-6099-3f37-cfb0fd4443a2', 1, 'Deriváljuk: (xⁿ⁺¹/(n + 1))′ = xⁿ⁺¹', false),
('324d15bf-1cc1-6f1f-c6cb-f75ec2789c17', 'b0bd9fd1-996c-6099-3f37-cfb0fd4443a2', 2, 'Deriváljuk: (xⁿ⁺¹/(n + 1))′ = (n + 1) · xⁿ / (n + 1) = xⁿ', true),
('e72f531c-abea-1d10-ce31-a0068e69752f', 'b0bd9fd1-996c-6099-3f37-cfb0fd4443a2', 3, 'Deriváljuk: (xⁿ⁺¹/(n + 1))′ = xⁿ / (n + 1)', false),
('ffb90e03-c5b7-637c-64d0-01fb4dbc629d', 'b0bd9fd1-996c-6099-3f37-cfb0fd4443a2', 4, 'Integráljuk: ∫ xⁿ dx = xⁿ · x', false);
commit;
