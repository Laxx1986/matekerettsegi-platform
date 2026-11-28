insert into public.topics(slug,name,description,sort_order,parent_id) values
('alapmuveletek','Alapműveletek és számolás','Természetes számok, egész számok, törtek, tizedes tört és műveleti sorrend.',5,(select id from public.topics where slug='algebra')),
('tortek','Törtek és tizedes törtek','Törtek egyszerűsítése, bővítése, műveletek és tizedes alak.',6,(select id from public.topics where slug='algebra')),
('szoveges_feladatok','Szöveges feladatok','Szövegből matematikai modell, arányok, életkor, út-idő, munkavégzés.',15,(select id from public.topics where slug='algebra')),
('szazalek','Százalékszámítás','Százalékérték, százalékalap, százalékláb és változások.',16,(select id from public.topics where slug='algebra')),
('aranyossag','Arányosság és arányok','Egyenes és fordított arányosság, arányos osztás.',17,(select id from public.topics where slug='algebra')),
('mertekegysegek','Mértékegységek és mérés','Hosszúság, terület, térfogat, tömeg, idő és átváltások.',35,(select id from public.topics where slug='geometria')),
('kombinatorika','Kombinatorika és rendszerezés','Lehetőségek számbavétele, egyszerű kombinatorika.',45,(select id from public.topics where slug='statisztika')),
('diagramok','Diagramok és adatok','Táblázatok, diagramok olvasása, adatok értelmezése.',46,(select id from public.topics where slug='statisztika')),
('logikai_gondolkodas','Logikai gondolkodás','Szabályok felismerése, következtetés, sorozatok és logikai rejtvények.',65,(select id from public.topics where slug='logika')),
('geometriai_alapok','Geometriai alapok','Síkidomok, kerület, terület, szögek, testek alapvető jellemzői.',36,(select id from public.topics where slug='geometria')),
('egyenletek','Egyenletek és algebrai modellek','Egyszerű egyenletek, ismeretlenek és algebrai kifejezések.',18,(select id from public.topics where slug='algebra'))
on conflict(slug) do nothing;
