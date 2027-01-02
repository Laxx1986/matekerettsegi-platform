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
        <Link href="/elofizetes">Csomagok</Link> oldalon láthatók forintban. A csomagok meghatározott ideig
        (például 1 hónapig, 3 hónapig, 1 évig vagy egy megjelölt napig) érvényes hozzáférést adnak. Az árak forintban megadott végösszegek. A Szolgáltató alanyi
        adómentes (AAM), ezért az árak ÁFÁ-t nem tartalmaznak.
      </p>
      <p>
        A fizetés bankkártyával a Stripe rendszerén keresztül történik. A kártyaadatokat a Szolgáltató nem
        látja és nem tárolja. A megrendelést a sikeres fizetés után a rendszer automatikusan visszaigazolja,
        és a hozzáférést aktiválja. A szerződés a megrendelés visszaigazolásával jön létre, nem minősül
        írásba foglalt szerződésnek, és a Szolgáltató nem iktatja.
      </p>

      <h2>5. Hozzáférés és lejárat</h2>
      <p>
        A vásárló a megvásárolt kategória feladataihoz a hozzáférés időtartama alatt fér hozzá. Az időtartam
        a vásárlás napjától számít, és az utolsó nap végén (magyar idő szerint) jár le, vagy a csomagnál
        megjelölt napig tart.
        Aktív hozzáférés mellett új csomag nem vásárolható, másik kategória a jelenlegi
        hozzáférés lejárta után választható.
      </p>
      <h3>A feladatsorok fokozatos megnyitása</h3>
      <p>
        A megvásárolt hozzáféréssel a feladatsorok nem egyszerre, hanem fokozatosan nyílnak meg. A megnyitás
        szabályai, ha a csomag leírása a vásárláskor más ütemet nem ad meg:
      </p>
      <ul>
        <li>az 1. naptól a választott kategória 2 feladatsora érhető el;</li>
        <li>a 8. naptól további 2, összesen 4 feladatsor;</li>
        <li>a 15. naptól hetente további 3 feladatsor nyílik meg, amíg az összes elérhető nem lesz;</li>
        <li>
          az első heti megnyitás legkorábban a 6. pont szerinti 14 napos elállási határidő utolsó napját követő
          napon történik, ezért hétvége vagy munkaszüneti nap miatt a 15. napnál későbbre eshet;
        </li>
        <li>
          a még zárt feladatsor feladatai a feladatbankban és a témakörök között sem érhetők el, a
          feladatsorok a közzétételük sorrendjében nyílnak meg, az utóbb közzétett feladatsorok a sor végére
          kerülnek;
        </li>
        <li>a még zárt elemeknél a rendszer kiírja a megnyitás várható napját;</li>
        <li>
          az 1. nap a vásárlás napja, és csak azok a napok számítanak, amelyekre a vásárlónak hozzáférése volt:
          ha a hozzáférés lejár, és a vásárló a fiók megléte alatt újra vásárol ugyanarra a kategóriára, onnan
          folytatja, ahol abbahagyta;
        </li>
        <li>az ingyenes mintafeladatsor, a napi feladvány és a szóbeli kvíz megnyitását ez az ütem nem korlátozza.</li>
      </ul>
      <p>
        A vásárlóra a vásárláskor érvényes ütem vonatkozik, a Szolgáltató a már megvásárolt hozzáférés ütemét
        utólag nem változtatja meg a vásárló hátrányára. A fokozatos megnyitás miatt rövidebb hozzáférés alatt
        nem nyílik meg minden feladatsor: a fenti ütemben például az 1 hónapos hozzáférés alatt a
        feladatsoroknak csak egy része érhető el.
      </p>
      <p>
        A megújuló előfizetés díját a rendszer minden időszak elején automatikusan levonja azon az áron,
        amelyen a vásárló előfizetett, amíg az előfizetést le nem mondja. Lemondani bármikor lehet a{" "}
        <Link href="/elofizetes">Csomagok</Link> oldalon; a hozzáférés a kifizetett időszak végéig megmarad.
        Másik időtartamra váltani a következő levonástól lehet, az akkor érvényes áron. Ha a levonás nem
        sikerül, a rendszer 24 és 48 óra múlva újra megpróbálja, és e-mailben értesíti a vásárlót. Ha 72 órán
        belül sem sikerül, a hozzáférés a díj megfizetéséig korlátozódik.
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
        A fogyasztó a szerződés megkötésétől számított
        14 napon belül indokolás nélkül elállhat (45/2014. (II. 26.) Korm. rendelet). Az elállási jog a
        hozzáférés megnyitásával nem szűnik meg. Az elállási nyilatkozatot a {LEGAL.email} címre lehet
        elküldeni, vagy bejelentkezés után az „Elállás a szerződéstől” oldalon lehet megtenni.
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
