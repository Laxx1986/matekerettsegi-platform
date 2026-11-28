# MatekÉrettségi – előfizetéses felhasználói platform

## Termékhatár

A platform három önálló felkészülési kategóriát kínál:

- `felveteli`: 8. osztályos központi matematika-felvételi;
- `kozep`: középszintű matematikaérettségi;
- `emelt`: emelt szintű matematikaérettségi.

A szerepkörök: `admin` és `user`. Az adminisztrátor a platform tulajdonosa. Minden más fiók normál felhasználói fiók. Nincs iskola, osztály, tanár, diák-hozzárendelés vagy feladatkiosztás. Szorzótábla-gyakorló nem tartozik a termékhez.

## Hozzáférések

Egy kategória akkor érhető el, ha:

- a felhasználó aktív és érvényes Stripe-előfizetéssel rendelkezik az adott kategóriához; vagy
- az adminisztrátor aktív ingyenes hozzáférést adott az adott kategóriára.

A fizetős csomagok havonta, háromhavonta újulhatnak meg, vagy egyszeri fizetéssel rögzített naptári lejáratig szólhatnak. A fix lejárat magyar helyi idő szerint a megadott nap 23:59-e.

Az ingyenes hozzáférések külön `manual_access_grants` rekordok. Egy hozzáférés kategóriánként adható, lehet lejárat nélküli, és az admin visszavonhatja. Nem szabad ingyenes hozzáférést Stripe-előfizetésként hamisítani.

Aktív hozzáférés alatt másik kategóriára nem lehet váltani. A Checkout API ezt szerveroldalon is ellenőrzi.

## Admin funkciók

- Felhasználó meghívása e-mail cím alapján vagy meglévő felhasználó hozzáférésének bővítése.
- Ingyenes hozzáférés kiosztása felvételi, közép vagy emelt kategóriához.
- Lejárati dátum beállítása vagy lejárat nélküli hozzáférés.
- Hozzáférés visszavonása.
- Felhasználói fiók aktiválása/letiltása.
- Feladatsorok, feladatok, megoldókulcsok és témakörök kezelése.
- PDF/web import review és jogállapot ellenőrzése.
- Kategóriánkénti Stripe árazás.

## Szerverroute-ok

- `GET/PATCH/POST /api/admin/users`: admin felhasználólista, meghívás, ingyenes hozzáférés adása/visszavonása, fiók aktiválása/letiltása.
- `GET /api/admin/overview`: admin statisztikák.
- `GET /api/admin/billing/plans`: a három aktív termékkategória és az árazás admin listája.
- `POST /api/admin/billing/prices`: Stripe Price verzió létrehozása.
- `GET /api/billing/plans`: aktív fizetős csomagkatalógus.
- `GET /api/billing/status`: felhasználó fizetős és adminisztrátori hozzáférése.
- `POST /api/stripe/checkout`: felhasználói Checkout Session.
- `POST /api/stripe/webhook`: ellenőrzött és idempotens Stripe webhook.
- `POST /api/stripe/portal`: felhasználói Customer Portal link.
- `POST /api/admin/imports`: PDF vagy web forrás import queue-ba helyezése.
- `POST /api/admin/imports/:id/process`: forrásszöveg kinyerése és review adatok mentése.
- `POST /api/admin/imports/:id/parse`: draft feladatok generálása és mentése.

## Stripe beállítás

1. A tesztmódban használd a `STRIPE_SECRET_KEY` értékét.
2. Állítsd be a `STRIPE_WEBHOOK_SECRET` értékét a `/api/stripe/webhook` végponthoz.
3. Add meg a szerveroldali `SUPABASE_SERVICE_ROLE_KEY` kulcsot.
4. A Customer Portalhoz engedélyezd a szükséges funkciókat a Stripe Dashboardban.
5. Az admin felületen hozz létre kategóriánként árakat.
6. Teszteld a sikeres fizetést, lejáratot, webhookot és a hozzáférés visszavonását.

Webhook események: `checkout.session.completed`, `customer.subscription.updated`, `customer.subscription.deleted`, `invoice.payment_failed`, `invoice.payment_succeeded`.

## Adatbázis és jogosultság

A két új fogyasztói migráció:

- `20261128192000_add_user_app_role.sql`
- `20261128193000_consumer_only_accounts_and_manual_access.sql`

A második migráció:

- a régi nem admin profilokat `user` szerepkörre állítja;
- létrehozza az admin által kiosztható `manual_access_grants` táblát;
- eltávolítja a classroom, roster, assignment és teacher helper adatmodellt;
- lecseréli a hozzáférés-ellenőrző függvényeket;
- lezárja az anon hozzáférést az adatbázis-feladatokhoz és vizsgasorokhoz;
- az adminnak megőrzi a draft és publikált tartalmakhoz való hozzáférést.

A GitHubban szereplő migrációk alkalmazása külön lépés a Supabase projektben. Az éles telepítés előtt ellenőrizni kell a migráció állapotát, az RLS-t, a webhookot és a teljes jogosultsági folyamatot.

## Tartalomimport és review

- `/admin/importok`: import queue, kinyert szöveg és ellenőrzés.
- `/admin/tartalom`: feladatsorok és feladatok szerkesztése.
- A PDF/web feldolgozás és az AI draft generálás nem publikálhat automatikusan.
- A jogállapotot publikálás előtt az admin ellenőrzi.
- Az AI által létrehozott feladatok draft/review státuszban maradnak.

## Korlátok és ellenőrzés

A Stripe fizetéshez a szerveroldali kulcsok és webhook konfiguráció szükséges. A teljes működés ellenőrzéséhez futtasd a projektben a typecheck, lint és build parancsokat, majd teszteld külön az admin ingyenes hozzáférést, a három fizetős kategóriát, a lejáratot, a tiltott kategóriaváltást és a hozzáférés visszavonását.
