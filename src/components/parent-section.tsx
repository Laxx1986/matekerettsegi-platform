import Link from "next/link";

const points = [
  {
    title: "A saját tempójában gyakorol",
    text: "Akkor ül le, amikor belefér a napjába. Választhat egy témakört, egy feladatot vagy egy teljes feladatsort."
  },
  {
    title: "Rögtön kap visszajelzést",
    text: "Beküldi a választ, és azonnal látja, jól oldotta-e meg. Nem kell megvárnia, hogy valaki kijavítsa."
  },
  {
    title: "Látszik, hol akad el",
    text: "A fiókjában az Eredményeim oldal témakörönként mutatja a helyes válaszok arányát. Ezt akár együtt is megnézhetitek."
  }
];

const questions = [
  {
    question: "Melyik vizsgára lehet vele készülni?",
    answer: "Matematikából a 8. osztályos központi felvételire, a közép szintű és az emelt szintű érettségire."
  },
  {
    question: "Mit kap az előfizetéssel?",
    answer: "A választott kategória összes feladatát, témakörönként és teljes feladatsorként is."
  },
  {
    question: "Ki lehet próbálni előtte?",
    answer: "Igen. Ingyenes regisztráció után mindhárom szinten kipróbálható egy 3 feladatos mintafeladatsor, időkorlát nélkül."
  },
  {
    question: "Elmagyarázza a megoldást?",
    answer: "A feladatok nagy részénél igen, lépésről lépésre. A válasz beadása után látszik, a vizsgaszimulációban pedig elakadáskor is meg lehet nyitni. Ahol még hiányzik, ott folyamatosan pótoljuk."
  },
  {
    question: "Van külön szülői felület?",
    answer: "Nincs. Az eredmények a gyereked saját fiókjában látszanak."
  },
  {
    question: "Regisztrálhat egyedül a gyerekem?",
    answer: "18 éves kortól igen. Ha még nem múlt el 18, a fiókot te hozod létre szülőként."
  }
];

export function ParentSection() {
  return (
    <section id="szuloknek" aria-labelledby="szuloknek-cim">
      <div className="section-heading">
        <div className="section-kicker">Szülőknek</div>
        <h2 id="szuloknek-cim">Szeretnéd, ha a gyereked rendszeresen gyakorolna?</h2>
        <p className="section-intro">
          A matekhoz a legtöbbet az segít, ha újra és újra feladatot old meg. Az EduUp oldalán ehhez kap egy helyet,
          ahol megtalálja a feladatokat, és rögtön kiderül, mi megy már neki, és mivel érdemes még foglalkoznia.
        </p>
      </div>
      <div className="grid grid-3">
        {points.map(point => (
          <article className="card" key={point.title}>
            <h3>{point.title}</h3>
            <p className="muted" style={{ lineHeight: 1.7, fontSize: 14.5 }}>{point.text}</p>
          </article>
        ))}
      </div>
      <div className="parent-faq">
        {questions.map(item => (
          <details key={item.question}>
            <summary>{item.question}</summary>
            <p>{item.answer}</p>
          </details>
        ))}
      </div>
      <div className="hero-actions" style={{ marginTop: 22 }}>
        <Link href="/elofizetes" className="btn btn-primary">Megnézem a csomagokat</Link>
        <Link href="/vizsgak" className="btn btn-outline">Megnézem a mintafeladatsort</Link>
      </div>
    </section>
  );
}
