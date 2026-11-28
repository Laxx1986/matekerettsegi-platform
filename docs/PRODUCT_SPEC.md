# Termék- és rendszerterv

## 1. Termékcél

Magyar nyelvű, előfizetéses matematikaérettségi-felkészítő platform, amely a közép- és emelt szintű vizsgára készülő diákoknak ad rendszerezett, visszajelzést nyújtó gyakorlási lehetőséget.

## 2. Fő felhasználói szerepek

### Tanuló
- Regisztráció és bejelentkezés.
- Közép/emelt szint kiválasztása.
- Böngészés év, vizsgaidőszak, témakör és nehézség szerint.
- Feladatmegoldás és válaszbeküldés.
- Azonnali, ellenőrizhető visszajelzés.
- Megoldás és magyarázat megtekintése.
- Saját próbálkozások, pontok és témakör-statisztikák megtekintése.
- Előfizetési csomag kezelése.

### Adminisztrátor
- Feladatsor és megoldókulcs feltöltése.
- Importfeladat nyomon követése.
- Kinyert feladatok ellenőrzése és javítása.
- Témakör, év, szint, feladatszám és pontozás beállítása.
- Feladat draft/review/published/archived állapotának kezelése.
- Feladatok és felhasználók kezelése.
- Auditnapló áttekintése.

## 3. Információs architektúra

- Kezdőlap
- Feladatbank
  - Középszint / emelt szint
  - Év és vizsgaidőszak
  - Témakör és altémakör
  - Nehézség
- Témakörök
- Feladatmegoldó
- Eredményeim
- Vizsgaszimuláció
- Előfizetés
- Profil
- Admin
  - Importok
  - Feladatsorok
  - Feladatok
  - Témakörök
  - Felhasználók
  - Audit

## 4. Feladat objektum követelményei

Minden feladatnak tárolnia kell:
- Eredeti vizsga éve, időszaka, szintje.
- Feladatsor és feladatszám.
- Feladatcím és feladatszöveg.
- Képletek és strukturált tartalom.
- Ábrák és ábrafeliratok.
- Témakör és altémakör.
- Válasz típusa.
- Elfogadható válaszok és toleranciák.
- Részpontozási szabály.
- Részletes megoldás.
- Maximális pontszám.
- Forrásoldal és eredeti dokumentum hivatkozása.
- Szerkesztési, ellenőrzési és publikálási státusz.

## 5. Válaszellenőrzési stratégia

| Választípus | Ellenőrzés | Megjegyzés |
|---|---|---|
| Egész szám / tizedes | Determinisztikus numerikus | Tolerancia és tizedesvessző |
| Egyszerű szöveg | Normalizált pontos egyezés | Csak egyértelmű rövid válasznál |
| Feleletválasztós | Opcióazonosító | Szerveroldali ellenőrzés |
| Algebrai kifejezés | Matematikai parser | Ekvivalencia, változótartomány |
| Egyenlet / intervallum | Matematikai parser | Ekvivalens megoldáshalmaz |
| Levezetés | Részfeladatokra bontás | Részpontozás |
| Bizonyítás / szöveges indoklás | Rubrika és emberi ellenőrzés | AI csak segítő javaslatot adhat |

A rendszer soha ne jelentsen ki automatikusan „helyes” választ pusztán nyelvi modell becslése alapján, ha matematikai ekvivalencia vagy pontozási következmény áll fenn.

## 6. PDF-import folyamat

1. Admin feltölti az eredeti PDF-et és a javítási útmutatót.
2. A rendszer privát Storage bucketben tárolja az eredetiket.
3. OCR / PDF text extraction kinyeri a szöveget és az oldalszámokat.
4. AI javaslatot készít a feladat- és részfeladat-határokra, képletekre, témakörökre és válaszokra.
5. Az import minden mezője strukturált JSON-ban tárolódik.
6. Admin ellenőrzi az eredeti PDF mellett.
7. A rendszer validálja a kötelező mezőket és pontösszegeket.
8. Admin publikálja.

## 7. Előfizetés

Kezdeti csomagötlet:
- Ingyenes: limitált gyakorlás.
- Középszint: középszintű feladatbank.
- Emelt: emelt szintű feladatbank.
- Teljes: minden tartalom és vizsgaszimuláció.

A jogosultságot szerveroldalon kell ellenőrizni, nem elég a menüpont elrejtése.

## 8. Nem funkcionális követelmények

- Mobilon is jól használható.
- Magyar nyelv és magyar számformátum.
- Hozzáférhető űrlapok és billentyűzetes navigáció.
- Gyors feladatböngészés, indexelt szűrés.
- Megoldókulcsok védelme.
- RLS és minimális jogosultság.
- Naplózás admin műveleteknél.
- Biztonsági mentés és visszaállítási terv.
- GDPR/adatvédelmi tájékoztató és törlési folyamat.
- Forrás- és felhasználási jogok nyilvántartása.

## 9. MVP elfogadási feltételek

- A látogató tud feladatokat böngészni szint, év és témakör szerint.
- A feladatoldal jól jeleníti meg a szöveget, képletet és ábrát.
- Bejelentkezett diák válasza mentésre kerül.
- A numerikus ellenőrzés szerveroldalon fut.
- Helytelen válasznál a mintamegoldás megjeleníthető.
- Admin draft feladatot tud létrehozni, szerkeszteni és publikálni.
- A diák nem tud hozzáférni a megoldókulcs adatához a válasz beküldése előtt.
- A diák csak a saját eredményeit látja.
