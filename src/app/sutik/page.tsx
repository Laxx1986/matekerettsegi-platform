import type { Metadata } from "next";
import { LegalPage } from "@/components/legal-page";

export const metadata: Metadata = { title: "Sütitájékoztató | EduUp" };

export default function CookiesPage() {
  return (
    <LegalPage title="Sütitájékoztató">
      <p>
        Az EduUp jelenleg csak a működéshez szükséges sütiket és böngészőtárolót használ. Marketing- vagy
        követő sütit, statisztikai szkriptet nem alkalmazunk. Ha ez később változik, a bevezetés előtt
        frissítjük ezt a tájékoztatót, és ahol szükséges, hozzájárulást kérünk.
      </p>
      <h2>Használt sütik</h2>
      <p>
        <strong>Bejelentkezési munkamenet (Supabase).</strong> Ezek azonosítják a bejelentkezett felhasználót,
        és nélkülük a belépés nem működik. Jogalap: a szolgáltatás nyújtásához szükséges működés. A süti a
        munkamenet vagy a bejelentkezés érvényességi ideje szerint törlődik.
      </p>
      <p>
        <strong>Fizetés (Stripe).</strong> A bankkártyás fizetés a Stripe oldalán történik. A Stripe saját
        sütiket használhat a csalásmegelőzéshez és a fizetés lebonyolításához, ezekre a Stripe tájékoztatója
        vonatkozik.
      </p>
      <p>
        <strong>Sütitájékoztató sáv.</strong> A „Rendben” gomb megnyomását a böngésződ helyi tárolójában
        jegyezzük meg, hogy a sáv ne jelenjen meg újra.
      </p>
      <h2>Sütik kezelése</h2>
      <p>
        A sütiket a böngésző beállításaiban törölheted vagy tilthatod. A működéshez szükséges sütik
        tiltása esetén a belépés és a vásárlás nem lesz elérhető.
      </p>
    </LegalPage>
  );
}
