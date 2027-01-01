import type { Metadata } from "next";
import Link from "next/link";
import { LegalPage } from "@/components/legal-page";
import { LEGAL } from "@/lib/legal-config";

export const metadata: Metadata = { title: "Adatkezelési tájékoztató | EduUp" };

export default function PrivacyPage() {
  return (
    <LegalPage title="Adatkezelési tájékoztató">
      <h2>1. Az adatkezelő</h2>
      <p>
        Adatkezelő: {LEGAL.companyName}, székhely: {LEGAL.seat}, e-mail: {LEGAL.email}. Az adatkezelő
        a {LEGAL.site} oldalon működő {LEGAL.brand} szolgáltatás személyes adatait kezeli az (EU) 2016/679
        rendelet (GDPR) és az információs önrendelkezési jogról szóló 2011. évi CXII. törvény szerint.
      </p>

      <h2>2. Kezelt adatok, célok, jogalapok</h2>
      <p>
        <strong>Fiók és belépés.</strong> E-mail cím, jelszó (titkosítva tárolt formában), a fiók szerepköre és
        állapota, esetleg név. Cél: a fiók létrehozása és a belépés biztosítása. Jogalap: szerződés teljesítése
        (GDPR 6. cikk (1) b)).
      </p>
      <p>
        <strong>Tanulási adatok.</strong> A beadott válaszok, a pontszámok, a vizsgaszimulációk eredményei és az
        előrehaladás. Cél: a szolgáltatás nyújtása, a visszajelzés és az eredmények megjelenítése a felhasználónak.
        Jogalap: szerződés teljesítése.
      </p>
      <p>
        <strong>Vásárlás és előfizetés.</strong> A csomag, az előfizetés állapota és időtartama, a Stripe
        ügyfél- és előfizetés-azonosító, számlázási adatok. A bankkártya adatait a Stripe kezeli, azokat az
        adatkezelő nem látja és nem tárolja. Cél: a megrendelés teljesítése és a hozzáférés kezelése. Jogalap:
        szerződés teljesítése. A számviteli bizonylatok megőrzése jogi kötelezettség (GDPR 6. cikk (1) c)).
      </p>
      <p>
        <strong>Kapcsolattartás és ügyintézés.</strong> A megkeresésben megadott adatok és a levelezés. Cél:
        ügyfélszolgálat, panaszkezelés. Jogalap: szerződés teljesítése, illetve jogos érdek (GDPR 6. cikk (1) f)).
      </p>
      <p>
        <strong>Biztonság és működés.</strong> Technikai naplók, a visszaélések megelőzéséhez szükséges adatok.
        Cél: a rendszer védelme és üzemeltetése. Jogalap: jogos érdek.
      </p>
      <p>
        Hírlevelet vagy marketing célú megkeresést csak külön, önkéntes hozzájárulás alapján küldünk.
        {" "}A hírlevélre a regisztrációkor, egy külön, nem kötelező jelölőnégyzettel lehet feliratkozni. Ehhez az e-mail címet, a feliratkozás időpontját és a hozzájárulás szövegét tároljuk. Leiratkozni minden levél alján lévő linkkel vagy e-mailben lehet. Ingyenes anyagot a szülőknek szóló feliratkozó oldalon is lehet kérni. Ekkor a vezetéknevet és a keresztnevet (a levelek megszólításához), az e-mail címet, a választott szintet, a feliratkozás időpontját és a hozzájárulás szövegét tároljuk. Az anyag letöltése után néhány további levelet küldünk a felkészülésről és az előfizetésről, és nyilvántartjuk, melyik levél ment már ki. A leveleket a Brevo (Sendinblue SAS, 9-17 rue Salneuve, 75017 Párizs) küldi adatfeldolgozóként.
      </p>

      <p>
        <strong>Látogatottság mérése és hirdetés.</strong> Sütiazonosító, IP-cím, eszköz- és böngészőadatok, a
        megnyitott oldalak. Cél: statisztika, illetve a hirdetések mérése és célzása. Jogalap: hozzájárulás
        (GDPR 6. cikk (1) a)), amely a „Süti beállítások” gombbal bármikor visszavonható. Az adatokat a Google
        Ireland Limited és a Meta Platforms Ireland Limited kaphatja meg, a
        részletek a <Link href="/sutik">Sütitájékoztatóban</Link> olvashatók.
      </p>

      <p>
        <strong>Használati adatok a felületen.</strong> Belépett felhasználónál rögzítjük, mely percekben
        használta az oldalt, telefonról vagy számítógépről, és mely feladatokat, feladatsorokat, tételeket
        nyitotta meg. Cél: a szolgáltatás működtetése és fejlesztése, az ügyfelek segítése. Jogalap: jogos érdek.
        Az adatokat legfeljebb 1 évig őrizzük, és nem adjuk át hirdetőnek. Az adatkezelés ellen a lenti
        címen tiltakozhatsz. Ha statisztikai sütihez hozzájárultál, a vásárlásnál azt is eltároljuk, melyik
        hirdetésből vagy linkről érkeztél.
      </p>

      <h2>3. Megőrzési idők</h2>
      <p>
        <strong>Fiók és tanulási adatok.</strong> A fiók fennállásáig. Ha nincs élő hozzáférésed, és a fiókot 2 évig
        nem használod (az utolsó belépéstől, látogatástól, illetve a hozzáférés lejártától számítva), a fiókot és a
        hozzá tartozó tanulási adatokat automatikusan töröljük. Törlést ennél hamarabb is kérhetsz.
      </p>
      <p>
        <strong>Hírlevél és ingyenes anyag.</strong> A hozzájárulás visszavonásáig, de legfeljebb az utolsó
        aktivitásodtól (feliratkozás, az anyag kérése vagy letöltése, a fiókod használata) számított 2 évig. Ha az
        ingyenes anyagot kérted, de nem töltötted le, 30 nap után töröljük. Leiratkozás után az adatokat
        legfeljebb 1 évig őrizzük. A határidők lejártakor a törlés automatikus.
      </p>
      <p>
        <strong>Egyéb adatok.</strong> A levelezést és a technikai naplókat legfeljebb 1 évig tároljuk. A számlákat
        és az adózáshoz szükséges adatokat 5 évig, a fogyasztói panaszokat és a rájuk adott válaszokat 3 évig kell
        megőrizni, ezek a fiók törlése után is megmaradnak.
      </p>

      <h2>4. Adatfeldolgozók és adattovábbítás</h2>
      <p>A szolgáltatás működéséhez az alábbi adatfeldolgozókat vesszük igénybe:</p>
      <p>
        Supabase Pte. Ltd., 65 Chulia Street #38-02/03, OCBC Centre, Szingapúr 049513 (adatbázis, hitelesítés).
        Az adatbázis az Európai Unióban, Frankfurtban található. Támogatási és üzemeltetési célból a Supabase,
        Inc. (USA) is hozzáférhet. Google (az ügyfélszolgálati e-mail fiók szolgáltatója).
        Stripe Payments Europe, Ltd. (fizetés). Cloudflare, Inc. (USA): az ingyenes anyag űrlapján a robotok
        kiszűrése (Turnstile), ehhez a látogató IP-címét és a böngésző technikai adatait kezeli. Tárhely: {LEGAL.hosting}. Rendszerlevelek küldése: {LEGAL.mailProvider}.
      </p>
      <p>
        Ha egy szolgáltató az adatokat az Európai Gazdasági Térségen kívülre továbbítja, azt megfelelő
        garanciák mellett, például az Európai Bizottság általános szerződési feltételei alapján teszi.
      </p>

      <h2>5. Kiskorúak</h2>
      <p>
        Regisztrálni a 18. életévét betöltött személy, vagy a kiskorú szülője, gondviselője jogosult. A
        kiskorú adatait a szülő, gondviselő hozzájárulásával kezeljük, fizetni is csak nagykorú vagy a szülő,
        gondviselő tud. Ha azt észleljük, hogy kiskorú a szülő, gondviselő nélkül regisztrált, a fiókot
        töröljük.
      </p>

      <h2>6. Az érintett jogai</h2>
      <p>
        Kérheted a személyes adataidhoz való hozzáférést, a helyesbítést, a törlést, a kezelés
        korlátozását, élhetsz az adathordozhatósághoz való jogoddal, és tiltakozhatsz a jogos érdeken alapuló
        adatkezelés ellen. A hozzájáruláson alapuló kezelés esetén a hozzájárulást bármikor visszavonhatod,
        ez nem érinti a korábbi kezelés jogszerűségét. Kérelmedet a {LEGAL.email} címen add le, és legfeljebb
        egy hónapon belül válaszolunk.
      </p>

      <h2>7. Jogorvoslat</h2>
      <p>
        Panasszal a Nemzeti Adatvédelmi és Információszabadság Hatósághoz fordulhatsz (1055 Budapest, Falk
        Miksa utca 9-11., postacím: 1363 Budapest, Pf. 9., <a href="https://naih.hu">naih.hu</a>), vagy bírósághoz
        fordulhatsz. A bíróság választásod szerint a lakóhelyed vagy tartózkodási helyed szerint illetékes
        törvényszék.
      </p>

      <h2>8. Kapcsolódó dokumentumok</h2>
      <p>
        <Link href="/aszf">Általános szerződési feltételek</Link> · <Link href="/sutik">Sütitájékoztató</Link> ·{" "}
        <Link href="/impresszum">Impresszum</Link>
      </p>
    </LegalPage>
  );
}
