import type { Metadata } from "next";
import Link from "next/link";
import { LegalPage } from "@/components/legal-page";
import { LEGAL } from "@/lib/legal-config";

export const metadata: Metadata = { title: "Adatkezelési tájékoztató | Tudástér" };

export default function PrivacyPage() {
  return (
    <LegalPage title="Adatkezelési tájékoztató">
      <p className="callout small">
        Tervezet. Publikálás előtt jogász vagy adatvédelmi szakember hagyja jóvá. A [KITÖLTENDŐ] mezőket ki kell tölteni.
      </p>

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
        {" "}A hírlevélre a regisztrációkor, egy külön, nem kötelező jelölőnégyzettel lehet feliratkozni. Ehhez az e-mail címet, a feliratkozás időpontját és a hozzájárulás szövegét tároljuk. Leiratkozni minden levél alján lévő linkkel vagy e-mailben lehet. A leveleket a Brevo (Sendinblue SAS) küldi adatfeldolgozóként.{" "}{"[KITÖLTENDŐ: megőrzési idő, a Brevo adatfeldolgozói szerződése és székhelye, jogász jóváhagyása.]"}
      </p>

      <h2>3. Megőrzési idők</h2>
      <p>
        A fiók és a tanulási adatok a fiók fennállásáig, törlés kérésére annak teljesítéséig maradnak meg,
        kivéve, ha jogszabály további megőrzést ír elő. A számviteli bizonylatokat a jogszabály szerinti
        ideig őrizzük meg {"[KITÖLTENDŐ: megőrzési idő a számviteli törvény szerint, könyvelővel egyeztetve]"}.
        A többi adat megőrzési ideje: {"[KITÖLTENDŐ]"}.
      </p>

      <h2>4. Adatfeldolgozók és adattovábbítás</h2>
      <p>A szolgáltatás működéséhez az alábbi adatfeldolgozókat vesszük igénybe:</p>
      <p>
        Supabase (adatbázis, hitelesítés): {"[KITÖLTENDŐ: szolgáltató cég és az adatok tárolásának régiója]"}.
        Stripe Payments Europe, Ltd. (fizetés). Tárhely: {LEGAL.hosting}. Rendszerlevelek küldése: {LEGAL.mailProvider}.
      </p>
      <p>
        Ha egy szolgáltató az adatokat az Európai Gazdasági Térségen kívülre továbbítja, azt megfelelő
        garanciák mellett, például az Európai Bizottság általános szerződési feltételei alapján teszi.
        {" "}{"[KITÖLTENDŐ: ellenőrizni az egyes szolgáltatók aktuális adatfeldolgozási megállapodását.]"}
      </p>

      <h2>5. Kiskorúak</h2>
      <p>
        A regisztrációhoz a felhasználónak legalább 16 évesnek kell lennie, ennél fiatalabb felhasználó
        adatait csak a szülő vagy gondviselő hozzájárulásával kezeljük. A fizetést nagykorú vagy a szülő,
        gondviselő jóváhagyásával lehet teljesíteni. Ha azt észleljük, hogy hozzájárulás nélkül regisztrált
        fiatalabb felhasználó, a fiókot töröljük.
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
