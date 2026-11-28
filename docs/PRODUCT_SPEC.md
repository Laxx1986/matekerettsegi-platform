# Termék- és rendszerterv

## 1. Termékcél

Magyar nyelvű, előfizetéses matematika-felkészítő platform három önálló vizsgacélra:

- 8. osztályos központi matematika-felvételi.
- Középszintű matematikaérettségi.
- Emelt szintű matematikaérettségi.

A felhasználó önállóan választ témakört, feladatot vagy teljes vizsgaszimulációt. A rendszer a megoldásairól visszajelzést ad, és rögzíti az egyéni előrehaladást.

## 2. Felhasználói szerepek

### Adminisztrátor

Egyetlen adminisztrátori szerepkör van. Az adminisztrátor:

- felhasználót hívhat meg e-mail cím alapján;
- meglévő felhasználónak ingyenes hozzáférést adhat;
- a három hozzáférési kategória bármelyikét kioszthatja;
- az ingyenes hozzáféréshez lejárati dátumot állíthat be, vagy lejárat nélküli hozzáférést adhat;
- fiókot aktiválhat vagy letilthat;
- feladatsorokat, feladatokat, megoldókulcsokat és témaköröket kezelhet;
- PDF/web importot és tartalomellenőrzést végezhet;
- kategóriánként beállíthatja az előfizetési árakat;
- megtekintheti az aktivitást és az admin auditnaplót.

### Felhasználó

- regisztrál és bejelentkezik;
- a három hozzáférési kategória egyikére előfizet, vagy adminisztrátortól ingyenes hozzáférést kap;
- a hozzáférési időszak alatt megnyitja a hozzá tartozó feladatbankot és vizsgaszimulációkat;
- témakörök szerint gyakorol;
- beküldi válaszait és megtekinti az értékelést;
- követi saját eredményeit;
- kezelheti a Stripe-előfizetését, ha fizetős előfizetéssel rendelkezik.

Iskola, osztály, tanár, diák-hozzárendelés és feladatkiosztás nem része a terméknek. Szorzótábla-gyakorló nem része a terméknek.

## 3. Hozzáférési kategóriák és díjazás

Minden kategória önálló termék:

| Kód | Termék |
|---|---|
| `felveteli` | 8. osztályos központi matematika-felvételi |
| `kozep` | Középszintű matematikaérettségi |
| `emelt` | Emelt szintű matematikaérettségi |

Az admin kategóriánként az alábbi díjtípusokat állíthatja be:

- havi ismétlődő Stripe-előfizetés;
- háromhavonta ismétlődő Stripe-előfizetés;
- egyszeri fizetés, amelynek hozzáférése az admin által beállított naptári napon, magyar idő szerint 23:59-kor jár le.

Aktív hozzáférés mellett a felhasználó nem válthat másik kategóriára. Új csomag akkor vásárolható, amikor a jelenlegi hozzáférés lejárt. Az admin ingyenes hozzáférése külön jogosultsági rekord, nem hamis Stripe-előfizetés.

## 4. Információs architektúra

- Kezdőlap és termékbemutató
- Belépés / regisztráció
- Előfizetési csomagok
- Feladatbank
- Témakörök
- Feladatmegoldó
- Vizsgaszimuláció
- Eredményeim
- Admin
  - Felhasználók és ingyenes hozzáférések
  - Árazás
  - Feladatsorok és feladatok
  - Import és review
  - Audit és aktivitás

## 5. Feladatobjektum

Minden feladat tárolja:
- eredeti vizsga évét és időszakát;
- hozzáférési kategóriát a kapcsolódó feladatsoron keresztül;
- feladatsor és feladatszám;
- címet és feladatszöveget;
- képleteket és strukturált tartalmat;
- ábrákat és ábrafeliratokat;
- témakört és altémakört;
- válasz típusát;
- elfogadható válaszokat és toleranciákat;
- részpontozási szabályt;
- részletes megoldást;
- maximális pontszámot;
- forráshivatkozást és jogállapotot;
- szerkesztési, ellenőrzési és publikálási státuszt.

## 6. Válaszellenőrzés

| Választípus | Ellenőrzés |
|---|---|
| Egész szám / tizedes | Determinisztikus numerikus ellenőrzés és tolerancia |
| Egyszerű szöveg | Normalizált pontos egyezés |
| Feleletválasztós | Opcióazonosító szerveroldali ellenőrzése |
| Algebrai kifejezés | Matematikai parser és ekvivalencia |
| Levezetés | Részfeladatokra bontás és részpontozás |
| Bizonyítás / indoklás | Rubrika és szükség esetén emberi ellenőrzés |

A rendszer nem állíthat helyesnek matematikai választ pusztán nyelvi modell becslése alapján, ha ennek pontozási következménye van.

## 7. Hozzáférésbiztonság

A feladat- és vizsgasor-lekérdezések RLS-szabályokkal védettek. Egy felhasználó csak akkor láthat meg egy publikált feladatot vagy vizsgasort, ha:

- aktív, megfelelő kategóriájú Stripe-hozzáférése van; vagy
- aktív, megfelelő kategóriájú adminisztrátori ingyenes hozzáférése van.

Az admin minden tartalomhoz hozzáférhet. A megoldókulcsok nem olvashatók közvetlenül a kliensből; a válaszellenőrzés szerveroldali RPC-n keresztül történik.

## 8. Import- és publikálási folyamat

1. Admin feltölti a PDF-et vagy megadja a forrás URL-jét.
2. A rendszer privát Storage-ban vagy import rekordban tárolja a forrást.
3. OCR / PDF-szövegkinyerés rögzíti a szöveget és az oldalszámokat.
4. AI javaslatot készíthet a feladatok és megoldások strukturálására.
5. A generált rekordok draft/review állapotban maradnak.
6. Admin ellenőrzi a tartalmat és a forrás felhasználási jogát.
7. Publikálás után a feladat a megfelelő hozzáférési kategóriában jelenik meg.

## 9. MVP elfogadási feltételek

- A felhasználó regisztrálhat és bejelentkezhet.
- Admin meghívhat felhasználót és ingyenes hozzáférést adhat.
- Admin árakat állíthat be mindhárom kategóriához.
- A feladatbank csak a fiókhoz tartozó kategóriákat listázza.
- A feladatmegoldó a válaszokat az adott felhasználóhoz rögzíti.
- A vizsgaszimuláció csak megfelelő hozzáféréssel indítható.
- A fizetés véglegesítése csak ellenőrzött Stripe webhook alapján történik.
- A felhasználó nem tud másik hozzáférési kategóriára váltani, amíg az aktuális hozzáférése él.
- A megoldókulcs nem hozzáférhető a válaszbeküldés előtt.
