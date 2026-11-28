# MatekÉrettségi – Supabase adatbázis

## Távoli projekt
- Projekt: MatekÉrettségi
- Project ref: `dnpucuyaxivkorhjzhrq`
- Régió: Frankfurt / `eu-central-1`
- URL: `https://dnpucuyaxivkorhjzhrq.supabase.co`
- Dashboard: https://supabase.com/dashboard/project/dnpucuyaxivkorhjzhrq
- Plan: Free

A schema ténylegesen telepítve van. A táblák között megtalálhatók a feladatsorok/feladatok, védett answer keys, import jobs, osztályok, osztálytagságok, tanári assignmentek, billing plans/prices, subscriptions és Stripe webhook idempotency eventek. RLS aktív.

## Environment

`.env.local` tartalmazza a publikus Project URL és publishable key értékeket. A védett API route-okhoz helyi fejlesztésben is szükséges a Supabase service role key szerveroldali konfigurálása. Ezt a Dashboard API keys helyéről vedd, és ne commitold vagy jelenítsd meg.

```env
NEXT_PUBLIC_SUPABASE_URL=https://dnpucuyaxivkorhjzhrq.supabase.co
NEXT_PUBLIC_SUPABASE_PUBLISHABLE_KEY=sb_publishable_...
SUPABASE_SERVICE_ROLE_KEY=... # server-only secret
NEXT_PUBLIC_APP_URL=http://localhost:3000
```

## Auth URL beállítás

Supabase Dashboard → Authentication → URL Configuration:
- Site URL: `http://localhost:3000`
- Redirect URL: `http://localhost:3000/auth/callback`
- éles domain callback URL-je

## Első admin fiók

1. Regisztrálj a `/belepes` oldalon.
2. Erősítsd meg az e-mailt, ha a Supabase megköveteli.
3. SQL Editorban futtasd az email cseréjével:

```sql
update public.profiles
set role='admin', updated_at=now()
where email='sajat-email@example.com';
```

Az admin API-k csak a `profiles.role='admin'` felhasználónak engednek hozzáférést.

## Migrációk

A repo `supabase/migrations` könyvtárának verzióazonosítói egyeznek a remote migration history értékeivel. A schema bővítő migrációk a helyi fájlokban is jelen vannak.

## Storage

Az `exam-source-files` bucket privát. Az admin API route PDF feltöltés előtt role-ot ellenőriz, és server-side Supabase admin klienssel teszi a fájlt a bucketbe.

## Health check

Helyi futás után: `http://localhost:3000/api/db-health`.

## Státusz / határ

A database and RLS telepítve. A Supabase service-role key még nincs hozzáadva a projekt runtime titkaihoz, mert a chatben nem kezelünk titkos kulcsot. Amint azt a hosting/server environmentben konfigurálod, az admin API-k használhatóvá válnak.
