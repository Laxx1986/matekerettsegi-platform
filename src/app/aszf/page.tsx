import type { Metadata } from "next";
import Link from "next/link";
import { LegalPage } from "@/components/legal-page";
import { LEGAL } from "@/lib/legal-config";

export const metadata: Metadata = { title: "ÁSZF | EduUp" };

export default function TermsPage() {
  return (
    <LegalPage title="Általános szerződési feltételek">
      <h2>1. A szolgáltató és a szabályzat hatálya</h2>
      <p>
        Az {LEGAL.brand} ({LEGAL.site}) szolgáltatója: {LEGAL.companyName}, székhely: {LEGAL.seat},
        adószám: {LEGAL.taxNumber}, e-mail: {LEGAL.email} (a továbbiakban: Szolgáltató). Jelen feltételek a
        {" "}{LEGAL.site} oldalon elérhető online matematika-felkészítő szolgáltatás használatára és az ahhoz
        kapcsolódó hozzáférések megvásárlására vonatkoznak. A szolgáltatás magyar nyelvű, a szerződés nyelve
        magyar.
      </p>

      <h2>2. A szolgáltatás tartalma</h2>
      <p>
        Az EduUp matematika feladatokat ad témakörök szerint, valamint teljes vizsgaszimulációt kínál a
        8. osztályos felvételi, a középszintű és az emelt szintű érettségi felkészüléséhez. A felhasználó
        beadja a válaszait, a rendszer automatikusan ellenőrzi azokat, és visszajelzést ad az eredményről.
        A szolgáltatás gyakorlásra szolgál. A megoldások levezetését, magyarázatát a szolgáltatás jelenleg
        nem tartalmazza.
      </p>

      <h2>3. Regisztráció, fiók, életkor</h2>
      <p>
        Az ingyenes mintafeladatok belépés nélkül is megoldhatók. A többi feladat eléréséhez fiók szükséges e-mail címmel és jelszóval. A felhasználó felel a
        megadott adatok pontosságáért és a jelszava titokban tartásáért. A fiók személyes, nem adható át.
      </p>
      <p>
        A megrendelés előzetes regisztráció nélkül is leadható. Ilyenkor a fiók a sikeres fizetés után jön
        létre a megadott e-mail címmel, a kezdő jelszót e-mailben küldjük, és azt az első belépéskor meg kell
        változtatni.
      </p>
      <p>
        Regisztrálni és vásárolni a 18. életévét betöltött személy, vagy a kiskorú szülője, gondviselője
        jogosult. A szülő, gondviselő által létrehozott fiókot a kiskorú az ő felügyeletével és felelősségére
        használhatja. A Szolgáltató kérheti a jogosultság igazolását.
      </p>

      <h2>4. Csomagok, árak, fizetés</h2>
      <p>
        A kategóriánként (felvételi, középszint, emelt szint) elérhető csomagok és azok aktuális árai a{" "}
        <Link href="/elofizetes">Csomagok</Link> oldalon láthatók forintban. A csomagok a következő típusúak
        lehetnek: havi előfizetés, háromhavi, automatikusan megújuló előfizetés, valamint egyszeri fizetésű,
        meghatározott ideig érvényes hozzáférés. Az árak forintban megadott végösszegek. A Szolgáltató alanyi
        adómentes (AAM), ezért az árak ÁFÁ-t nem tartalmaznak.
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
        amíg a felhasználó le nem mondja. Sikertelen fizetés esetén a hozzáférés a fizetés rendezéséig szünetelhet.
      </p>
      <p>
        Az előfizetést a <Link href="/elofizetes">Csomagok</Link> menüpontban, bejelentkezés után, az
        „Előfizetés kezelése” gombbal lehet lemondani. A gomb a Stripe ügyfélfelületét nyitja meg. A
        lemondást a rendszer azonnal rögzíti, a hozzáférés pedig a már kifizetett időszak végéig megmarad.
        Ezután az előfizetés nem újul meg, és további díjat nem vonunk le. Például ha a háromhavi előfizetést a
        második hónapban mondják le, a hozzáférés a harmadik hónap végéig tart. A megkezdett időszak díjából
        a lemondás miatt nem jár időarányos visszatérítés. Ha a gomb nem működik, a lemondás a{" "}
        {LEGAL.email} címre küldött e-mailben is jelezhető.
      </p>
      <p>
        A Szolgáltató önkéntes pénzvisszafizetési garanciát nem vállal. Ilyen garanciát jogszabály nem ír
        elő, az a vállalkozás saját, önkéntes vállalása lenne. Ez nem érinti a fogyasztót jogszabály alapján
        megillető jogokat, így a 6. pont szerinti elállási jogot és a digitális tartalomra, illetve digitális
        szolgáltatásra vonatkozó kellékszavatossági jogokat (373/2021. (VI. 30.) Korm. rendelet), amelyek
        alapján a díj arányos leszállítása vagy visszatérítése is járhat.
      </p>

      <h2>6. Elállási jog</h2>
      <p>
        Az elállás nem azonos az 5. pont szerinti lemondással. A fogyasztó a szerződés megkötésétől számított
        14 napon belül indokolás nélkül elállhat (45/2014. (II. 26.) Korm. rendelet). Az elállási jog a
        hozzáférés megnyitásával nem szűnik meg. Az elállási nyilatkozatot a {LEGAL.email} címre lehet
        elküldeni.
      </p>
      <p>
        Ha a vásárló kifejezetten kérte, hogy a szolgáltatás már a 14 napos határidőn belül megkezdődjön, és
        ezután eláll, az elállás közléséig nyújtott szolgáltatással arányos díjat kell megfizetnie. A fennmaradó
        összeget a Szolgáltató az elállás közlésétől számított 14 napon belül visszatéríti, a vásárláskor
        használt fizetési móddal. Ha a szolgáltatást a Szolgáltató a 14 napon belül már teljes egészében
        teljesítette, elállásnak nincs helye.
      </p>

      <h2>7. A tartalom jellege és a felelősség</h2>
      <p>
        Az EduUp mintafeladatsorokat és gyakorlófeladatokat kínál. A feladatsorok nem hivatalos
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
        Szolgáltató székhelye szerint illetékes békéltető testület: Pest Vármegyei Békéltető Testület, 1055 Budapest, Balassi Bálint utca 25. IV/2., pmbekelteto@pmkik.hu.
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
