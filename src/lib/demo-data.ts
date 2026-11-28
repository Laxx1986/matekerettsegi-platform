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

// One locally authored sample task is intentionally public. All other tasks
// are loaded from Supabase and filtered by the user's paid or admin-granted access.
export const demoTasks: DemoTask[] = [
  {
    id:"demo-001",
    year:2025,
    session:"május",
    level:"kozep",
    topic:"algebra",
    title:"Százalékszámítás",
    statement:"Egy termék eredeti ára 24 000 Ft. Az árát először 15%-kal csökkentik. Mennyi lesz az új ára?",
    answer:"20400",
    solution:"A kedvezmény: 24 000 · 0,15 = 3 600 Ft. Az új ár: 24 000 − 3 600 = 20 400 Ft.",
    points:2,
    difficulty:"Alap"
  }
];

export function normalizeNumericAnswer(value: string) {
  return value.trim().replace(/\s/g, "").replace(",", ".");
}

export function checkDemoAnswer(task: DemoTask, input: string) {
  const a = Number(normalizeNumericAnswer(input));
  const b = Number(normalizeNumericAnswer(task.answer));
  return input.trim() !== "" && Number.isFinite(a) && Number.isFinite(b) && Math.abs(a - b) < 1e-9;
}
