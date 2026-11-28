export type Level = "kozep" | "emelt";
export type DemoTask = {
  id: string; year: number; session: string; level: Level; topic: string;
  title: string; statement: string; answer: string; solution: string;
  points: number; difficulty: "Alap" | "Közepes" | "Haladó";
};

export const topics = [
  { slug:"algebra", name:"Algebra és számelmélet", icon:"∑", description:"Számolás, hatványok, gyökök, egyenletek és egyenlőtlenségek." },
  { slug:"fuggvenyek", name:"Függvények", icon:"ƒ", description:"Függvényvizsgálat, grafikonok, transzformációk." },
  { slug:"geometria", name:"Geometria", icon:"△", description:"Síkgeometria, térgeometria, trigonometria." },
  { slug:"statisztika", name:"Statisztika és valószínűség", icon:"◷", description:"Adatok, diagramok, kombinatorika, valószínűség." },
  { slug:"sorozatok", name:"Sorozatok", icon:"↗", description:"Számtani és mértani sorozatok, kamatos kamat." },
  { slug:"logika", name:"Logika és halmazok", icon:"∩", description:"Halmazműveletek, logikai állítások, gráfok." }
] as const;

// These are deliberately authored demonstration tasks, not copied official exam questions.
export const demoTasks: DemoTask[] = [
  { id:"demo-001", year:2025, session:"május", level:"kozep", topic:"algebra", title:"Százalékszámítás", statement:"Egy termék eredeti ára 24 000 Ft. Az árát először 15%-kal csökkentik. Mennyi lesz az új ára?", answer:"20400", solution:"A kedvezmény: 24 000 · 0,15 = 3 600 Ft. Az új ár: 24 000 − 3 600 = 20 400 Ft.", points:2, difficulty:"Alap" },
  { id:"demo-002", year:2024, session:"október", level:"kozep", topic:"fuggvenyek", title:"Lineáris függvény", statement:"Adott az f(x) = 3x − 6 függvény. Add meg a függvény zérushelyét!", answer:"2", solution:"A zérushely ott van, ahol f(x)=0. 3x − 6 = 0, ezért 3x=6, vagyis x=2.", points:2, difficulty:"Alap" },
  { id:"demo-003", year:2023, session:"május", level:"kozep", topic:"geometria", title:"Háromszög területe", statement:"Egy háromszög alapja 12 cm, az ehhez tartozó magassága 7 cm. Mekkora a területe cm²-ben?", answer:"42", solution:"A háromszög területe: T = (a · mₐ) / 2 = (12 · 7) / 2 = 42 cm².", points:2, difficulty:"Alap" },
  { id:"demo-004", year:2025, session:"május", level:"emelt", topic:"sorozatok", title:"Mértani sorozat", statement:"Egy mértani sorozat első tagja 3, hányadosa 2. Add meg a negyedik tagot!", answer:"24", solution:"a₄ = a₁ · q³ = 3 · 2³ = 24.", points:3, difficulty:"Közepes" },
  { id:"demo-005", year:2024, session:"május", level:"emelt", topic:"statisztika", title:"Kombinatorikai alapfeladat", statement:"Hányféleképpen választható ki 2 tanuló egy 6 fős csoportból, ha a sorrend nem számít?", answer:"15", solution:"A lehetőségek száma: 6 alatt a 2 = 6·5/2 = 15.", points:3, difficulty:"Közepes" },
  { id:"demo-006", year:2023, session:"október", level:"emelt", topic:"algebra", title:"Másodfokú egyenlet", statement:"Oldd meg a következő egyenletet: x² − 5x + 6 = 0. A két gyök összegét add meg!", answer:"5", solution:"A gyökök 2 és 3, összegük 2+3=5. Vietá-tétel alapján a gyökök összege 5.", points:3, difficulty:"Közepes" }
];

export function normalizeNumericAnswer(value: string) {
  return value.trim().replace(/\s/g, "").replace(",", ".");
}

export function checkDemoAnswer(task: DemoTask, input: string) {
  const a = Number(normalizeNumericAnswer(input));
  const b = Number(normalizeNumericAnswer(task.answer));
  return input.trim() !== "" && Number.isFinite(a) && Number.isFinite(b) && Math.abs(a-b) < 1e-9;
}
