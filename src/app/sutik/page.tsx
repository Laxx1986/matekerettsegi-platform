import type { Metadata } from "next";
import { LegalPage } from "@/components/legal-page";

export const metadata: Metadata = { title: "Sütitájékoztató | EduUp" };

export default function CookiesPage() {
  return (
    <LegalPage title="Sütitájékoztató">
      <p>
        Az EduUp a működéshez szükséges sütiket és böngészőtárolót mindig használja. Statisztikai és
        marketing sütit csak a hozzájárulásoddal, külön-külön bekapcsolható módon alkalmazunk. A hozzájárulás
        nélkül is minden funkció elérhető.
      </p>
      <h2>Szükséges (mindig aktív)</h2>
      <p>
        <strong>Bejelentkezési munkamenet (Supabase).</strong> Azonosítja a bejelentkezett felhasználót,
        nélküle a belépés nem működik. A munkamenet vagy a bejelentkezés érvényessége szerint törlődik.
      </p>
      <p>
        <strong>Fizetés (Stripe).</strong> A bankkártyás fizetés a Stripe oldalán történik, a Stripe saját
        sütiket használhat a csalásmegelőzéshez és a fizetés lebonyolításához.
      </p>
      <p>
        <strong>Süti beállítás.</strong> A döntésedet a böngésződ helyi tárolójában jegyezzük meg 12 hónapig.
      </p>
      <h2>Statisztikai (hozzájárulással)</h2>
      <p>
        <strong>Google Analytics</strong> (Google Ireland Limited): a látogatottság és a használat mérése.
        Sütik: _ga, _ga_*, legfeljebb 2 évig.
      </p>
      <p>
        <strong>Hirdetés forrása</strong> (saját): ha hirdetésből vagy megjelölt linkről érkezel, a forrást és a
        kampány nevét a böngésződben tároljuk (eduup-forras), 30 napig. Vásárláskor a rendeléshez kerül.
      </p>
      <h2>Marketing (hozzájárulással)</h2>
      <p>
        <strong>Meta Pixel</strong> (Meta Platforms Ireland Limited): a Facebook- és Instagram-hirdetések
        mérése és célzása. Sütik: _fbp, _fbc, legfeljebb 3 hónapig.
      </p>
      <h2>Hozzájárulás módosítása</h2>
      <p>
        A döntésedet bármikor megváltoztathatod vagy visszavonhatod az oldal alján a „Süti beállítások”
        gombbal. A visszavonás a korábbi kezelés jogszerűségét nem érinti.
      </p>
      <h2>Sütik kezelése</h2>
      <p>
        A sütiket a böngésző beállításaiban törölheted vagy tilthatod. A működéshez szükséges sütik
        tiltása esetén a belépés és a vásárlás nem lesz elérhető.
      </p>
    </LegalPage>
  );
}
