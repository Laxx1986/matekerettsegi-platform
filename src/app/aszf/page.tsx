import type { Metadata } from "next";
import Link from "next/link";
import { LegalPage } from "@/components/legal-page";
import { LEGAL } from "@/lib/legal-config";

export const metadata: Metadata = { title: "ÁSZF | Tudora" };

export default function TermsPage() {
  return (
    <LegalPage title="Általános szerződési feltételek">
      <p className="callout small">
        Tervezet. Publikálás előtt jogász vagy könyvelő hagyja jóvá. A [KITÖLTENDŐ] mezőket a
        <code> src/lib/legal-config.ts</code> fájlban és az érintett pontokban kell kitölteni.
      </p>

      <h2>1. A szolgáltató és a szabályzat hatálya</h2>
      <p>
        A {LEGAL.brand} ({LEGAL.site}) szolgáltatója: {LEGAL.companyName}, székhely: {LEGAL.seat},
        adószám: {LEGAL.taxNumber}, e-mail: {LEGAL.email} (a továbbiakban: Szolgáltató). Jelen feltételek a
        {" "}{LEGAL.site} oldalon elérhető online matematika-felkészítő szolgáltatás használatára és az ahhoz
        kapcsolódó hozzáférések megvásárlására vonatkoznak. A szolgáltatás magyar nyelvű, a szerződés nyelve
        magyar.
      </p>

      <h2>2. A szolgáltatás tartalma</h2>
      <p>
        A Tudora matematika feladatokat ad témakörök szerint, valamint teljes vizsgaszimulációt kínál a
        8. osztályos felvételi, a középszintű és az emelt szintű érettségi felkészüléséhez. A felhasználó
        beadja a válaszait, a rendszer automatikusan ellenőrzi azokat, és visszajelzést ad az eredményről.
        A szolgáltatás gyakorlásra szolgál. Egyes feladatsoroknál a válasz beadása után lépésenkénti
        megoldás és rövid magyarázat is megjelenik, ez azonban nem minden feladatnál érhető el.
      </p>

      <h2>3. Regisztráció, fiók, életkor</h2>
      <p>
        A feladatok eléréséhez regisztráció szükséges e-mail címmel és jelszóval. A felhasználó felel a
        megadott adatok pontosságáért és a jelszava titokban tartásáért. A fiók személyes, nem adható át.
      </p>
      <p>
        A regisztrációhoz a felhasználónak legalább 16 évesnek kell lennie, vagy a szülő, gondviselő
        hozzájárulása szükséges. Fizetni csak nagykorú személy vagy a szülő, gondviselő jóváhagyásával
        jogosult. A Szolgáltató kérheti a hozzájárulás igazolását.
      </p>

      <h2>4. Csomagok, árak, fizetés</h2>
      <p>
        A kategóriánként (felvételi, középszint, emelt szint) elérhető csomagok és azok aktuális árai a{" "}
        <Link href="/elofizetes">Csomagok</Link> oldalon láthatók forintban. A csomagok a következő típusúak
        lehetnek: havi előfizetés, háromhavi, automatikusan megújuló előfizetés, valamint egyszeri fizetésű,
        meghatározott ideig érvényes hozzáférés. Az árak {"[KITÖLTENDŐ: ÁFÁ-val együtt / ÁFA-mentes, a Szolgáltató adózási státusza szerint]"}.
      </p>
      <p>
        A fizetés bankkártyával a Stripe rendszerén keresztül történik. A kártyaadatokat a Szolgáltató nem
        látja és nem tárolja. A megrendelést a sikeres fizetés után a rendszer automatikusan visszaigazolja,
        és a hozzáférést aktiválja. A szerződés a megrendelés visszaigazolásával jön létre, nem minősül
        írásba foglalt szerződésnek, és a Szolgáltató nem iktatja.
      </p>

      <h2>5. Hozzáférés, megújulás, lemondás</h2>
      <p>
        Az előfizető a megvásárolt kategória feladataihoz a hozzáférés időtartama alatt fér hozzá. Aktív
        hozzáférés mellett másik kategóriára nem lehet váltani, új csomag a jelenlegi hozzáférés lejárta után
        vásárolható. Az egyszeri fizetésű hozzáférés a megjelölt időpontban lejár, és nem újul meg.
      </p>
      <p>
        Az automatikusan megújuló előfizetés a fizetési időszak végén a megadott fizetési móddal megújul,
        amíg a felhasználó le nem mondja. Lemondás menete: {"[KITÖLTENDŐ: lemondás módja, például a Stripe ügyfélportálon keresztül, és mikorra szól a hatálya]"}.
        Sikertelen fizetés esetén a hozzáférés a fizetés rendezéséig szünetelhet.
      </p>

      <h2>6. Elállási jog és a digitális tartalom</h2>
      <p>
        A fogyasztót főszabály szerint 14 napos indokolás nélküli elállási jog illeti meg. A nem tárgyi
        adathordozón nyújtott digitális tartalom esetében azonban a fogyasztó a teljesítés megkezdése
        előtt kifejezetten hozzájárul a teljesítés megkezdéséhez, és tudomásul veszi, hogy ezzel
        elveszíti az elállási jogát (a fogyasztó és a vállalkozás közötti szerződések részletes
        szabályairól szóló 45/2014. (II. 26.) Korm. rendelet vonatkozó rendelkezése).
      </p>
      <p>
        A fizetés előtt a vásárló nyilatkozik arról, hogy kéri a digitális tartalom azonnali elérhetővé
        tételét, és tudomásul veszi az elállási jog elvesztését. A nyilatkozat elmaradása esetén a vásárlás
        nem indítható. {"[KITÖLTENDŐ: jogász ellenőrzi, hogy a nyilatkozat megfogalmazása és a visszaigazoló e-mail megfelel-e a rendeletnek.]"}
      </p>

      <h2>7. A tartalom jellege és a felelősség</h2>
      <p>
        A Tudora mintafeladatsorokat és gyakorlófeladatokat kínál. A feladatsorok nem hivatalos
        vizsgasorok, és részben vagy egészben automatizált eszközökkel is készülnek. A hivatalos
        feladatsorokat és a hivatalos pontozási útmutatókat az Oktatási Hivatal teszi közzé. A vizsgaszimuláció
        gyakorlási célú, a kapott pontszám nem hivatalos eredmény, és nem jelzi előre a tényleges
        vizsgaeredményt. A Szolgáltató konkrét vizsgaeredményt vagy felvételi sikert nem vállal.
      </p>
      <p>
        A Szolgáltató törekszik a folyamatos és hibamentes működésre, de a szolgáltatás szünetmentes
        elérhetőségét nem garantálja. Karbantartás vagy üzemzavar miatti kiesésről, ha lehet, előzetesen
        tájékoztat. A jogszabály által ki nem zárható felelősségét a Szolgáltató nem korlátozza.
      </p>

      <h2>8. Szellemi tulajdon, használati szabályok</h2>
      <p>
        A weboldal, a feladatok, a megoldókulcsok és minden tartalom a Szolgáltató tulajdona vagy használati
        jogával rendelkezik. A felhasználó a hozzáférést saját tanulási célra használhatja. Tilos a tartalom
        tömeges lementése, másolása, továbbértékesítése, megosztása harmadik féllel, a megoldókulcsok
        nyilvánosságra hozása, valamint a rendszer működésének megkerülése vagy terhelése. Szabályszegés
        esetén a Szolgáltató a hozzáférést korlátozhatja vagy megszüntetheti.
      </p>

      <h2>9. Adatkezelés</h2>
      <p>
        A személyes adatok kezeléséről az <Link href="/adatkezeles">Adatkezelési tájékoztató</Link> szól.
        A sütikről a <Link href="/sutik">Sütitájékoztató</Link> ad információt.
      </p>

      <h2>10. Panaszkezelés és jogérvényesítés</h2>
      <p>
        Panaszát a felhasználó a {LEGAL.email} címen jelezheti. A Szolgáltató a panaszra a bejelentéstől
        számított 30 napon belül érdemben válaszol. Ha a fogyasztó a panasz kezelésével nem ért egyet, a
        lakóhelye vagy tartózkodási helye szerint illetékes megyei (fővárosi) kereskedelmi és iparkamara mellett
        működő békéltető testülethez, a fogyasztóvédelmi hatósághoz, vagy bírósághoz fordulhat. A
        Szolgáltató székhelye szerint illetékes békéltető testület: {"[KITÖLTENDŐ: név és elérhetőség]"}.
      </p>

      <h2>11. Módosítás, záró rendelkezések</h2>
      <p>
        A Szolgáltató jogosult jelen feltételeket módosítani. A módosításról a felhasználót a hatálybalépés
        előtt, észszerű időben tájékoztatja, a már megvásárolt hozzáférésre a vásárláskor érvényes
        feltételek vonatkoznak. A szerződésre a magyar jog az irányadó, a fogyasztót megillető kötelező
        jogszabályi védelem sérelme nélkül.
      </p>
    </LegalPage>
  );
}
