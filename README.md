# MatekÉrettségi

Előfizetéses matematika-felkészítő platform a 8. osztályos központi felvételire, valamint a közép- és emelt szintű matematikaérettségire.

## Üzleti és jogosultsági modell

A platformnak két szerepköre van:

- **Adminisztrátor:** a platform tulajdonosa. Kezeli a tartalmakat, árakat, felhasználókat és az ingyenes hozzáféréseket.
- **Felhasználó:** saját fiókkal rendelkezik, és a választott kategóriához aktív előfizetéssel vagy adminisztrátor által adott ingyenes hozzáféréssel fér hozzá.

Három külön hozzáférési kategória létezik:

1. **Központi felvételi** – 8. osztályos matematika.
2. **Középszintű érettségi.**
3. **Emelt szintű érettségi.**

Az admin havi, háromhavonta megújuló és egyszeri, naptári lejárathoz kötött árakat állíthat be. Az adminisztrátor felhasználói fiókot hívhat meg, és kategóriánként ingyenes hozzáférést adhat lejárattal vagy lejárat nélkül.

Nincs iskolai, osztály-, tanári, diák-hozzárendelési vagy feladatkiosztási modul. A felhasználók önállóan választanak témakört vagy teljes vizsgaszimulációt. Szorzótábla-gyakorló nem része a terméknek.

## Technológia

- Next.js / React / TypeScript
- Supabase Auth, PostgreSQL, RLS és Storage
- Stripe Checkout, Customer Portal és webhook
- Admin oldali PDF/web import, tartalom-ellenőrzés és publikálás

## Helyi indítás

Követelmények: Node.js 20.16+ vagy 22.3+, npm 10+.

```bash
npm install
npm run dev
```

Nyisd meg: http://localhost:3000

A `.env.local` fájlban legalább az alábbi környezeti változók szükségesek:

```env
NEXT_PUBLIC_SUPABASE_URL=
NEXT_PUBLIC_SUPABASE_PUBLISHABLE_KEY=
SUPABASE_SERVICE_ROLE_KEY=
STRIPE_SECRET_KEY=
STRIPE_WEBHOOK_SECRET=
NEXT_PUBLIC_APP_URL=http://localhost:3000
OPENAI_API_KEY=
```

A `SUPABASE_SERVICE_ROLE_KEY`, `STRIPE_SECRET_KEY`, `STRIPE_WEBHOOK_SECRET` és `OPENAI_API_KEY` kizárólag szerveroldali titok. Ne kerüljenek `NEXT_PUBLIC_` változóba vagy Gitbe.

## Supabase migrációk

A migrációkat a projekt Supabase-környezetére kell alkalmazni a Supabase CLI-vel vagy a Supabase SQL Editorban, a fájlok sorrendjében.

A fogyasztói fiók- és hozzáférési modell új migrációi:

- `20261128192000_add_user_app_role.sql` – bevezeti az egységes `user` szerepkört.
- `20261128193000_consumer_only_accounts_and_manual_access.sql` – eltávolítja az iskolai/tanári/feladatkiosztási adatmodellt, bevezeti az adminisztrátori ingyenes hozzáféréseket és a kategóriaalapú RLS-jogosultságokat.

**A GitHubra feltöltött migrációk önmagukban nem módosítják a távoli adatbázist.** A Supabase-migrációkat alkalmazni és az adatbázis működését ellenőrizni kell az élesítés előtt.

## Első adminisztrátor

Regisztrálj a `/belepes` oldalon, majd Supabase SQL Editorban állítsd be a saját fiókodat admin szerepkörre (az e-mail címet cseréld ki):

```sql
update public.profiles
set role = 'admin', updated_at = now()
where email = 'sajat@email.hu';
```

A szerepkört csak adminisztrátori SQL vagy védett szerveroldali útvonal módosíthatja.

## Fő útvonalak

- `/` – termékbemutató
- `/belepes` – bejelentkezés és regisztráció
- `/feladatok` – hozzáférés alapján szűrt feladatbank
- `/feladatok/demo-001` – egy helyben készített bemutatófeladat
- `/temakorok` – témakörök
- `/vizsgak` – elérhető teljes vizsgaszimulációk
- `/eredmenyeim` – saját tanulási eredmények
- `/elofizetes` – kategóriák és fizetési csomagok
- `/admin` – adminisztráció
- `/admin/felhasznalok` – felhasználók, ingyenes hozzáférések és fióktiltás
- `/admin/arak` – Stripe árak kezelése
- `/admin/tartalom` – feladatbank és vizsgasorok szerkesztése
- `/admin/importok` – PDF/web import és review

## Hozzáférésvédelem

A menük elrejtése nem jogosultságvédelem. A publikált feladatok és vizsgasorok adatbázis-lekérdezését, valamint a válaszbeküldést a Supabase RLS és a szerveroldali jogosultsági függvények korlátozzák. A felhasználó csak olyan kategória tartalmát kaphatja meg, amelyhez aktív Stripe-előfizetése vagy érvényes adminisztrátori ingyenes hozzáférése van.

Az egyetlen nyilvános minta a helyben tárolt `demo-001`; a fizetős adatbázis-tartalom nem válik nyilvánossá a szerzői jogi státusza miatt.

## Ellenőrzés

A telepítés és a Supabase-migrációk alkalmazása után futtasd:

```bash
npm run typecheck
npm run lint
npm run build
```

A mostani GitHub-módosítások után build és éles böngészős ellenőrzés még nem történt. A Stripe end-to-end tesztjéhez tesztkulcsok és webhook konfiguráció szükséges.
