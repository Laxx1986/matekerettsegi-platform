// Napi feladvány generátor. Tiszta függvények, nincs adatbázis- vagy hálózathasználat.
// Minden típus kiszámolja a választ, és független módon (próbálgatás, felsorolás, numerikus
// ellenőrzés) vissza is ellenőrzi. Eltérésnél kivételt dob, így hibás feladvány nem kerülhet ki.

export type PuzzleLevel = "felveteli" | "kozep" | "emelt";

export type GeneratedPuzzle = {
  level: PuzzleLevel;
  title: string;
  statement_md: string;
  hint_md: string;
  final_answer: string;
  solution_md: string;
  kind: string;
};

export const PUZZLE_LEVELS: PuzzleLevel[] = ["felveteli", "kozep", "emelt"];

// ---------- segédek ----------

function mulberry32(seed: number) {
  let a = seed >>> 0;
  return () => {
    a = (a + 0x6d2b79f5) >>> 0;
    let t = a;
    t = Math.imul(t ^ (t >>> 15), t | 1);
    t ^= t + Math.imul(t ^ (t >>> 7), t | 61);
    return ((t ^ (t >>> 14)) >>> 0) / 4294967296;
  };
}

type Rng = {
  int: (min: number, max: number) => number;
  pick: <T>(items: T[]) => T;
};

function makeRng(seed: number): Rng {
  const next = mulberry32(seed);
  return {
    int: (min, max) => min + Math.floor(next() * (max - min + 1)),
    pick: (items) => items[Math.floor(next() * items.length)],
  };
}

function gcd(a: number, b: number): number {
  return b === 0 ? Math.abs(a) : gcd(b, a % b);
}

function fact(n: number): number {
  let r = 1;
  for (let i = 2; i <= n; i++) r *= i;
  return r;
}

function choose(n: number, k: number): number {
  return fact(n) / (fact(k) * fact(n - k));
}

function hu(n: number): string {
  return String(n).replace(".", ",");
}

// Egységes szövegtisztítás: valódi mínuszjel, "+ −" helyett "−", dupla szóköz, felesleges 1-es együttható.
function tidy(text: string): string {
  return text
    .replace(/\+ [−-](\d)/g, "− $1")
    .replace(/(^|[\s(=<≤>≥{;])-(\d)/g, "$1−$2")
    .replace(/ {2,}/g, " ")
    .replace(/\b1(y²|x\b)/g, "$1");
}

function expect(cond: boolean, msg: string) {
  if (!cond) throw new Error(`Generátor-ellenőrzés sikertelen: ${msg}`);
}

function lines(...rows: string[]): string {
  return rows.join("\n");
}

// A SolutionView formátuma: `## Cím`, számozott lista. A számozott sorok adják a lépéseket.
function steps(...rows: string[]): string {
  return rows.map((r, i) => `${i + 1}. ${r}`).join("\n");
}

// Napi sorszám a magyar naptári napból (YYYY-MM-DD), hogy a típusok napról napra váltsák egymást.
export function dayNumber(dateIso: string): number {
  const [y, m, d] = dateIso.split("-").map(Number);
  return Math.floor(Date.UTC(y, m - 1, d) / 86400000);
}

function hashString(s: string): number {
  let h = 2166136261;
  for (let i = 0; i < s.length; i++) {
    h ^= s.charCodeAt(i);
    h = Math.imul(h, 16777619);
  }
  return h >>> 0;
}

type Gen = (rng: Rng, level: PuzzleLevel) => Omit<GeneratedPuzzle, "level" | "kind">;

// ---------- közös segédek a nehezebb típusokhoz ----------

function lcm(a: number, b: number): number {
  return (a / gcd(a, b)) * b;
}

function fracText(n: number, d: number): string {
  const g = gcd(n, d);
  const nn = n / g;
  const dd = d / g;
  return dd === 1 ? `${nn}` : `${nn}/${dd}`;
}

function piText(n: number, d: number): string {
  const g = gcd(n, d);
  const nn = n / g;
  const dd = d / g;
  if (dd === 1) return nn === 1 ? "π" : `${nn}π`;
  return `${nn}π/${dd}`;
}

function round(x: number, digits: number): number {
  const f = 10 ** digits;
  return Math.round(x * f) / f;
}

function* permutations<T>(items: T[]): Generator<T[]> {
  if (items.length <= 1) {
    yield items.slice();
    return;
  }
  for (let i = 0; i < items.length; i++) {
    const rest = items.slice(0, i).concat(items.slice(i + 1));
    for (const p of permutations(rest)) yield [items[i], ...p];
  }
}

// ---------- 8. osztályos felvételi (többlépéses szöveges és geometriai feladatok) ----------

const felveteli: Record<string, Gen> = {
  maradek: (rng) => {
    for (let tries = 0; tries < 500; tries++) {
      const [a, b] = rng.pick([[1, 3], [1, 4], [1, 5], [2, 5], [3, 8]]);
      const [c, d] = rng.pick([[2, 5], [1, 3], [3, 4], [1, 2], [2, 3]]);
      const total = 120 * rng.int(2, 8);
      const first = (total * a) / b;
      const rem = total - first;
      const second = (rem * c) / d;
      const left = rem - second;
      if (![first, rem, second, left].every(Number.isInteger) || left < 10) continue;
      expect(total * (1 - a / b) * (1 - c / d) - left < 1e-9, "maradek ellenőrzés");
      return {
        title: "Elolvasott könyv",
        statement_md: `Réka egy könyv ${fracText(a, b)} részét elolvasta hétfőn, a maradék ${fracText(c, d)} részét kedden. Szerdára még ${left} oldal maradt. Hány oldalas a könyv?`,
        hint_md: "Dolgozz visszafelé: előbb azt számold ki, hogy a hétfő utáni maradéknak hányad része maradt meg kedd után.",
        final_answer: `${total} oldal`,
        solution_md: lines(
          "## Megoldás",
          steps(
            `Hétfő után a könyv ${fracText(b - a, b)} része maradt.`,
            `Kedden a maradék ${fracText(c, d)} részét olvasta el, így a maradéknak ${fracText(d - c, d)} része maradt meg.`,
            `A teljes könyvnek tehát ${fracText(b - a, b)} · ${fracText(d - c, d)} = ${fracText((b - a) * (d - c), b * d)} része maradt, ez ${left} oldal.`,
            `A könyv oldalszáma: ${left} : ${fracText((b - a) * (d - c), b * d)} = ${total}.`,
            `Ellenőrzés: hétfőn ${first}, kedden ${second} oldalt olvasott, maradt ${total} − ${first} − ${second} = ${left}.`,
          ),
        ),
      };
    }
    throw new Error("maradek: nem találtam paramétert");
  },
  talalkozas: (rng) => {
    for (let tries = 0; tries < 2000; tries++) {
      const v1 = rng.pick([12, 15, 18, 20, 24]);
      const v2 = rng.pick([10, 12, 15, 16, 20]);
      const t0 = rng.pick([15, 30, 45, 60]);
      const t = rng.pick([20, 30, 45, 60, 90]);
      if ((v1 * t0) % 60 !== 0 || ((v1 + v2) * t) % 60 !== 0 || (v1 * (t0 + t)) % 60 !== 0) continue;
      const head = (v1 * t0) / 60;
      const D = head + ((v1 + v2) * t) / 60;
      // szimuláció percenként: Anna az indulásától, Bence t0 perc múlva
      let meet = -1;
      for (let tau = 0; tau <= 600; tau++) {
        const anna = (v1 * tau) / 60;
        const bence = D - (v2 * Math.max(0, tau - t0)) / 60;
        if (anna >= bence - 1e-9) {
          meet = tau;
          break;
        }
      }
      expect(meet === t0 + t, "talalkozas szimuláció");
      const annaKm = (v1 * (t0 + t)) / 60;
      return {
        title: "Szembe indulnak",
        statement_md: `Két város távolsága ${D} km. Anna ${v1} km/h állandó sebességgel kerékpárral indul az egyik városból a másik felé. ${t0} perccel később Bence is elindul ${v2} km/h sebességgel a másik városból Anna felé. Bence indulásától számítva hány perc múlva találkoznak, és Anna ekkor összesen hány kilométert tett meg?`,
        hint_md: "Számold ki, mekkora a két kerékpáros távolsága Bence indulásakor, és mennyivel csökken egy óra alatt.",
        final_answer: `${t} perc múlva; Anna ${annaKm} km-t tett meg`,
        solution_md: lines(
          "## Megoldás",
          steps(
            `Anna ${t0} perc alatt ${v1} · ${t0}/60 = ${head} km-t tesz meg, mire Bence elindul.`,
            `Ekkor a köztük levő távolság ${D} − ${head} = ${D - head} km.`,
            `Egymás felé haladva óránként ${v1} + ${v2} = ${v1 + v2} km-rel kerülnek közelebb egymáshoz.`,
            `A találkozásig ${D - head} : ${v1 + v2} = ${hu((D - head) / (v1 + v2))} óra, vagyis ${t} perc telik el Bence indulásától.`,
            `Anna összesen ${t0 + t} percet haladt: ${v1} · ${t0 + t}/60 = ${annaKm} km.`,
          ),
        ),
      };
    }
    throw new Error("talalkozas: nem találtam paramétert");
  },
  eletkor: (rng) => {
    const c = rng.int(7, 14);
    const k = rng.int(2, 4);
    const x = rng.int(2, 12);
    const f = k * (c + x) - x;
    expect(f + x === k * (c + x), "eletkor ellenőrzés");
    expect(f > c && f < 70, "eletkor reális");
    let found = -1;
    for (let y = 1; y < 100; y++) if (f + y === k * (c + y)) found = y;
    expect(found === x, "eletkor egyértelmű");
    return {
      title: "Apa és fia",
      statement_md: `Egy apa ${f} éves, a fia ${c} éves. Hány év múlva lesz az apa pontosan ${k}-szor olyan idős, mint a fia?`,
      hint_md: "Legyen x a keresett évek száma. Írd fel mindkettőjük életkorát x év múlva.",
      final_answer: `${x} év múlva`,
      solution_md: lines(
        "## Megoldás",
        steps(
          `x év múlva az apa ${f} + x, a fia ${c} + x éves.`,
          `Az egyenlet: ${f} + x = ${k} · (${c} + x).`,
          `Felbontva: ${f} + x = ${k * c} + ${k}x, innen ${f - k * c} = ${k - 1}x.`,
          `Tehát x = ${x}.`,
          `Ellenőrzés: az apa ${f + x}, a fia ${c + x} éves, és ${f + x} = ${k} · ${c + x}.`,
        ),
      ),
    };
  },
  teglatest: (rng) => {
    const a = rng.int(3, 9);
    const b = rng.int(3, 9);
    const c = rng.int(2, 10);
    const V = a * b * c;
    const A = 2 * (a * b + b * c + a * c);
    const E = 4 * (a + b + c);
    expect(V / (a * b) === c, "teglatest él");
    return {
      title: "Téglatest",
      statement_md: `Egy téglatest térfogata ${V} cm³, két éle ${a} cm és ${b} cm. Mekkora a harmadik éle, a felszíne és az összes élének együttes hossza?`,
      hint_md: "A térfogat az alaplap területének és a magasságnak a szorzata.",
      final_answer: `harmadik él: ${c} cm, felszín: ${A} cm², élek összege: ${E} cm`,
      solution_md: lines(
        "## Megoldás",
        steps(
          `Az alaplap területe ${a} · ${b} = ${a * b} cm², így a harmadik él ${V} : ${a * b} = ${c} cm.`,
          `A felszín: 2 · (${a}·${b} + ${b}·${c} + ${a}·${c}) = 2 · ${a * b + b * c + a * c} = ${A} cm².`,
          `A téglatestnek 4 azonos hosszúságú éle van mindhárom irányban: 4 · (${a} + ${b} + ${c}) = ${E} cm.`,
        ),
      ),
    };
  },
  oszthatosag: (rng) => {
    const p = rng.pick([4, 6, 8, 9, 10, 12]);
    let q = rng.pick([4, 6, 8, 9, 10, 12]);
    if (q === p) q = p === 12 ? 6 : 12;
    const r = rng.pick([5, 7, 11, 15]);
    const L = lcm(p, q);
    let count = 0;
    let divOnly = 0;
    for (let n = 100; n <= 999; n++) {
      if (n % p === 0 && n % q === 0) {
        divOnly++;
        if (n % r !== 0) count++;
      }
    }
    expect(count > 0 && count < divOnly + 1, "oszthatosag számolás");
    const lo = Math.ceil(100 / L) * L;
    const hi = Math.floor(999 / L) * L;
    expect((hi - lo) / L + 1 === divOnly, "oszthatosag képlet");
    const L2 = lcm(L, r);
    const lo2 = Math.ceil(100 / L2) * L2;
    const hi2 = Math.floor(999 / L2) * L2;
    const both = hi2 >= lo2 ? (hi2 - lo2) / L2 + 1 : 0;
    expect(divOnly - both === count, "oszthatosag kivonás");
    return {
      title: "Osztható számok",
      statement_md: `Hány olyan háromjegyű pozitív egész szám van, amely osztható ${p}-gyel és ${q}-val is, de ${r}-tel nem osztható?`,
      hint_md: `Egy szám akkor osztható ${p}-gyel és ${q}-val is, ha osztható a legkisebb közös többszörösükkel.`,
      final_answer: `${count} darab`,
      solution_md: lines(
        "## Megoldás",
        steps(
          `A ${p} és ${q} legkisebb közös többszöröse ${L}, a keresett számok ennek többszörösei.`,
          `A háromjegyű többszörösök ${lo}-tól ${hi}-ig vannak: (${hi} − ${lo}) / ${L} + 1 = ${divOnly} darab.`,
          `Ezek közül azok oszthatók ${r}-tel is, amelyek a ${L2} többszörösei: ${both} darab.`,
          `A keresett darabszám: ${divOnly} − ${both} = ${count}.`,
        ),
      ),
    };
  },
  szamjegyek: (rng) => {
    const digits = rng.pick([[0, 1, 2, 3, 4, 5], [0, 1, 2, 3, 4], [0, 2, 3, 4, 5, 6], [0, 1, 3, 5, 6, 8]]);
    const cond = rng.pick(["páros", "páratlan"] as const);
    let count = 0;
    for (const a of digits) {
      for (const b of digits) {
        for (const c of digits) {
          if (a === 0 || a === b || b === c || a === c) continue;
          if ((cond === "páros") === (c % 2 === 0)) count++;
        }
      }
    }
    const n = digits.length;
    const ends = digits.filter((d) => (cond === "páros") === (d % 2 === 0));
    // képlet: utolsó jegy kiválasztása, majd az első (nem 0), majd a középső
    let formula = 0;
    for (const e of ends) {
      const firstChoices = digits.filter((d) => d !== 0 && d !== e).length;
      formula += firstChoices * (n - 2);
    }
    expect(formula === count, "szamjegyek képlet");
    return {
      title: "Számjegyekből szám",
      statement_md: `A ${digits.join(", ")} számjegyek felhasználásával hány olyan háromjegyű ${cond} szám készíthető, amelyben a számjegyek különbözők?`,
      hint_md: "Először az utolsó számjegyet válaszd ki, azután az elsőt (az nem lehet 0), végül a középsőt.",
      final_answer: `${count} darab`,
      solution_md: lines(
        "## Megoldás",
        steps(
          `Az utolsó számjegy ${cond} lehet: ${ends.join(", ")}, ez ${ends.length} lehetőség.`,
          `Az első számjegy nem lehet 0, és nem egyezhet az utolsóval. Ha az utolsó nem 0, az első ${n - 2}-féle, ha az utolsó 0, ${n - 1}-féle lehet.`,
          `A középső számjegy a megmaradt ${n - 2} számjegy közül választható.`,
          `Az eseteket összeadva: ${count} szám.`,
        ),
      ),
    };
  },
  lalak: (rng) => {
    const A = rng.int(10, 20);
    const B = rng.int(8, 16);
    const a = rng.int(3, A - 4);
    const b = rng.int(3, B - 4);
    // rácson számolt terület
    let cells = 0;
    for (let x = 0; x < A; x++) for (let y = 0; y < B; y++) if (!(x >= A - a && y >= B - b)) cells++;
    expect(cells === A * B - a * b, "lalak terület");
    return {
      title: "L alakú telek",
      statement_md: `Egy ${A} m × ${B} m-es téglalap alakú telek egyik sarkából kivágtak egy ${a} m × ${b} m-es téglalapot, így L alakú telek maradt. Mekkora a telek területe és kerülete? Hány méter kerítés kell, ha a kerítés a telek teljes kerülete mentén megy, és 8 m-enként egy oszlopot is kell állítani (az utolsó darab is egy oszlopnak számít)?`,
      hint_md: "A kivágott sarok nem változtatja meg a kerületet. Gondold végig, miért.",
      final_answer: `terület: ${A * B - a * b} m², kerület: ${2 * (A + B)} m, oszlop: ${Math.ceil((2 * (A + B)) / 8)} db`,
      solution_md: lines(
        "## Megoldás",
        steps(
          `A teljes téglalap területe ${A} · ${B} = ${A * B} m², a kivágott részé ${a} · ${b} = ${a * b} m².`,
          `A telek területe: ${A * B} − ${a * b} = ${A * B - a * b} m².`,
          `A kivágás a két derékszögű lépcsőoldal hosszát pótolja, ezért a kerület ugyanannyi, mint a téglalapé: 2 · (${A} + ${B}) = ${2 * (A + B)} m.`,
          `Oszlopból ${2 * (A + B)} : 8 = ${hu((2 * (A + B)) / 8)}, felfelé kerekítve ${Math.ceil((2 * (A + B)) / 8)} darab kell.`,
        ),
      ),
    };
  },
  akcio: (rng) => {
    for (let tries = 0; tries < 500; tries++) {
      const orig = rng.int(10, 60) * 500;
      const d1 = rng.pick([10, 20, 25, 30, 40]);
      const d2 = rng.pick([10, 20, 25, 50]);
      const sale = (orig * (100 - d1)) / 100;
      const fin = (sale * (100 - d2)) / 100;
      if (!Number.isInteger(sale) || !Number.isInteger(fin)) continue;
      expect(Math.abs(orig * (1 - d1 / 100) * (1 - d2 / 100) - fin) < 1e-6, "akcio ellenőrzés");
      return {
        title: "Kétszeres leárazás",
        statement_md: `Egy kabátot az első leárazáskor ${d1}%-kal olcsóbban kínáltak, így ${sale} Ft-ba került. Később az akciós árból még ${d2}%-ot engedtek. Mennyi volt a kabát eredeti ára, és mennyit kell fizetni a második leárazás után? Hány százalékkal olcsóbb ez az eredeti árnál?`,
        hint_md: "Az akciós ár az eredeti ár (100 − első kedvezmény) százaléka.",
        final_answer: `eredeti ár: ${orig} Ft, végső ár: ${fin} Ft, ${hu(round(100 - (fin / orig) * 100, 2))}%-kal olcsóbb`,
        solution_md: lines(
          "## Megoldás",
          steps(
            `Az akciós ár az eredeti ár ${100 - d1}%-a, ezért az eredeti ár ${sale} : ${hu((100 - d1) / 100)} = ${orig} Ft.`,
            `A második kedvezmény után az ár a ${sale} Ft ${100 - d2}%-a: ${sale} · ${hu((100 - d2) / 100)} = ${fin} Ft.`,
            `A teljes csökkenés ${orig} − ${fin} = ${orig - fin} Ft, ami az eredeti ár ${hu(round(((orig - fin) / orig) * 100, 2))}%-a.`,
          ),
        ),
      };
    }
    throw new Error("akcio: nem találtam paramétert");
  },
};

// ---------- középszint (érettségi középszintű, 3-4 lépéses feladatok) ----------

const kozep: Record<string, Gen> = {
  kamatoskamat: (rng) => {
    const P = rng.int(20, 120) * 10000;
    const r = rng.pick([3, 4, 5, 6, 8]);
    const n = rng.int(3, 8);
    const exact = (BigInt(P) * BigInt(100 + r) ** BigInt(n)) / BigInt(100) ** BigInt(n);
    let f = P;
    for (let i = 0; i < n; i++) f *= 1 + r / 100;
    expect(Math.abs(Number(exact) - f) < 1, "kamatoskamat ellenőrzés");
    const value = Math.round(f);
    const factor = hu(round((1 + r / 100) ** n, 6));
    return {
      title: "Kamatos kamat",
      statement_md: `Egy bank évi ${r}%-os kamatot fizet, a kamatot minden év végén a tőkéhez írják. Ha ma ${P} Ft-ot helyezünk el, hány forint lesz a számlán ${n} év múlva (egész forintra kerekítve)? Mennyi a kamatnyereség?`,
      hint_md: `Egy év alatt a tőke ${hu(1 + r / 100)}-szeresére nő.`,
      final_answer: `${value} Ft, a kamatnyereség ${value - P} Ft`,
      solution_md: lines(
        "## Megoldás",
        steps(
          `Egy év alatt a tőke ${hu(1 + r / 100)}-szeresére nő.`,
          `${n} év alatt a növekedési tényező ${hu(1 + r / 100)}^${n} ≈ ${factor}.`,
          `A számlán lévő összeg: ${P} · ${hu(1 + r / 100)}^${n} ≈ ${value} Ft.`,
          `A kamatnyereség: ${value} − ${P} = ${value - P} Ft.`,
        ),
      ),
    };
  },
  urna: (rng) => {
    const red = rng.int(3, 8);
    const blue = rng.int(3, 7);
    const total = red + blue;
    const balls: string[] = [];
    for (let i = 0; i < red; i++) balls.push("p");
    for (let i = 0; i < blue; i++) balls.push("k");
    let same = 0;
    let all = 0;
    for (let i = 0; i < total; i++)
      for (let j = i + 1; j < total; j++) {
        all++;
        if (balls[i] === balls[j]) same++;
      }
    const good = (red * (red - 1)) / 2 + (blue * (blue - 1)) / 2;
    expect(same === good && all === (total * (total - 1)) / 2, "urna felsorolás");
    const g = gcd(good, all);
    return {
      title: "Golyók húzása",
      statement_md: `Egy dobozban ${red} piros és ${blue} kék golyó van. Találomra kihúzunk két golyót egyszerre. Mennyi a valószínűsége, hogy a két golyó egyszínű? Mennyi a valószínűsége, hogy különböző színűek?`,
      hint_md: "Számold meg az összes kétgolyós kiválasztást, és az egyszínűek számát külön a piros és a kék esetben.",
      final_answer: `egyszínű: ${fracText(good, all)} ≈ ${hu(round(good / all, 4))}, különböző: ${fracText(all - good, all)} ≈ ${hu(round((all - good) / all, 4))}`,
      solution_md: lines(
        "## Megoldás",
        steps(
          `Az összes kiválasztás: C(${total}, 2) = ${all}.`,
          `Két piros golyót C(${red}, 2) = ${(red * (red - 1)) / 2}, két kéket C(${blue}, 2) = ${(blue * (blue - 1)) / 2}-féleképpen húzhatunk.`,
          `Az egyszínű esetek száma ${good}, a valószínűség ${good}/${all}${g > 1 ? ` = ${fracText(good, all)}` : ""}.`,
          `A különböző színű esetek ${all - good}, a valószínűség ${fracText(all - good, all)} (a két valószínűség összege 1).`,
        ),
      ),
    };
  },
  teglalap: (rng) => {
    const a = rng.int(3, 12);
    const b = a + rng.int(1, 9);
    const k = 2 * (a + b);
    const t = a * b;
    const D = (k / 2) ** 2 - 4 * t;
    expect(Math.sqrt(D) === b - a, "teglalap diszkrimináns");
    return {
      title: "Téglalap oldalai",
      statement_md: `Egy téglalap kerülete ${k} cm, területe ${t} cm². Mekkorák az oldalai? Mekkora a téglalap átlója (két tizedesjegyre kerekítve)?`,
      hint_md: "A két oldal összege a kerület fele, a szorzatuk a terület. Írj fel másodfokú egyenletet.",
      final_answer: `${a} cm és ${b} cm, az átló ≈ ${hu(round(Math.hypot(a, b), 2))} cm`,
      solution_md: lines(
        "## Megoldás",
        steps(
          `Ha az oldalak x és y, akkor x + y = ${k / 2} és x · y = ${t}.`,
          `y = ${k / 2} − x behelyettesítve: x · (${k / 2} − x) = ${t}, azaz x² − ${k / 2}x + ${t} = 0.`,
          `A diszkrimináns ${(k / 2) ** 2} − ${4 * t} = ${D}, a gyökei x = (${k / 2} ± ${b - a}) / 2, vagyis ${a} és ${b}.`,
          `Az átló a Pitagorasz-tétellel: √(${a}² + ${b}²) = √${a * a + b * b} ≈ ${hu(round(Math.hypot(a, b), 2))} cm.`,
        ),
      ),
    };
  },
  szamtani: (rng) => {
    const a1 = rng.int(-5, 12);
    const d = rng.int(2, 6);
    const m = rng.int(3, 6);
    const n = m + rng.int(4, 9);
    const N = rng.int(15, 25);
    const am = a1 + (m - 1) * d;
    const an = a1 + (n - 1) * d;
    expect((an - am) / (n - m) === d, "szamtani d");
    const SN = (N * (2 * a1 + (N - 1) * d)) / 2;
    let brute = 0;
    for (let i = 0; i < N; i++) brute += a1 + i * d;
    expect(brute === SN, "szamtani összeg");
    return {
      title: "Számtani sorozat két tagból",
      statement_md: `Egy számtani sorozat ${m}. tagja ${am}, ${n}. tagja ${an}. Határozd meg a sorozat első tagját és különbségét, majd számítsd ki az első ${N} tag összegét!`,
      hint_md: "A két tag különbsége (n − m)-szerese a különbségnek.",
      final_answer: `a₁ = ${a1}, d = ${d}, S${N} = ${SN}`,
      solution_md: lines(
        "## Megoldás",
        steps(
          `A két megadott tag különbsége ${an} − ${am} = ${an - am}, és ez ${n - m} lépésnyi különbség.`,
          `Így d = ${an - am} : ${n - m} = ${d}.`,
          `a₁ = a${m} − ${m - 1} · d = ${am} − ${(m - 1) * d} = ${a1}.`,
          `S${N} = ${N} · (2 · ${a1} + ${N - 1} · ${d}) / 2 = ${SN}.`,
        ),
      ),
    };
  },
  koszinusz: (rng) => {
    const t60 = [[5, 8, 7], [3, 8, 7], [7, 15, 13]];
    const t120 = [[3, 5, 7], [7, 8, 13], [5, 16, 19]];
    const angle = rng.pick([60, 120]);
    const base = rng.pick(angle === 60 ? t60 : t120);
    const [a, b, c] = base;
    const cosv = angle === 60 ? 0.5 : -0.5;
    expect(Math.abs(a * a + b * b - 2 * a * b * cosv - c * c) < 1e-9, "koszinusz ellenőrzés");
    const s = (a + b + c) / 2;
    const heron = Math.sqrt(s * (s - a) * (s - b) * (s - c));
    const area = (a * b * Math.sqrt(3)) / 4;
    expect(Math.abs(heron - area) < 1e-9, "koszinusz terület Heron");
    return {
      title: "Háromszög oldala és területe",
      statement_md: `Egy háromszög két oldala ${a} cm és ${b} cm, a közbezárt szögük ${angle}°. Mekkora a háromszög harmadik oldala, és mekkora a területe (két tizedesjegyre kerekítve)?`,
      hint_md: "Használd a koszinusztételt, a területhez pedig az (a · b · sin γ) / 2 képletet.",
      final_answer: `${c} cm, a terület ≈ ${hu(round(area, 2))} cm²`,
      solution_md: lines(
        "## Megoldás",
        steps(
          `Koszinusztétel: c² = ${a}² + ${b}² − 2 · ${a} · ${b} · cos ${angle}°.`,
          `cos ${angle}° = ${angle === 60 ? "1/2" : "−1/2"}, így c² = ${a * a} + ${b * b} ${angle === 60 ? "−" : "+"} ${a * b} = ${c * c}.`,
          `A harmadik oldal c = ${c} cm.`,
          `A terület: ${a} · ${b} · sin ${angle}° / 2 = ${a * b} · √3 / 4 ≈ ${hu(round(area, 2))} cm².`,
        ),
      ),
    };
  },
  egyenlotlenseg: (rng) => {
    const r1 = rng.int(-6, 3);
    const r2 = r1 + rng.int(4, 11);
    const strict = rng.pick([true, false]);
    const sum = r1 + r2;
    const prod = r1 * r2;
    let count = 0;
    for (let x = r1 - 3; x <= r2 + 3; x++) {
      const v = x * x - sum * x + prod;
      if (strict ? v < 0 : v <= 0) count++;
    }
    expect(count === (strict ? r2 - r1 - 1 : r2 - r1 + 1), "egyenlotlenseg számolás");
    const term = (c: number, v: string) => (c === 0 ? "" : ` ${c > 0 ? "+" : "−"} ${Math.abs(c)}${v}`);
    const sign = strict ? "<" : "≤";
    return {
      title: "Másodfokú egyenlőtlenség",
      statement_md: `Oldd meg a valós számok halmazán a következő egyenlőtlenséget: x²${term(-sum, "x")}${term(prod, "")} ${sign} 0. Hány egész szám elégíti ki?`,
      hint_md: "Először keresd meg a hozzá tartozó másodfokú egyenlet gyökeit, és gondold végig, hol van a parabola az x tengely alatt.",
      final_answer: `${r1} ${strict ? "<" : "≤"} x ${strict ? "<" : "≤"} ${r2}, ${count} egész szám`,
      solution_md: lines(
        "## Megoldás",
        steps(
          `A hozzá tartozó egyenlet: x²${term(-sum, "x")}${term(prod, "")} = 0, gyökei ${r1} és ${r2}.`,
          `A parabola felfelé nyílik, ezért a két gyök között negatív az értéke.`,
          `A megoldás: ${r1} ${strict ? "<" : "≤"} x ${strict ? "<" : "≤"} ${r2}.`,
          `Az egész megoldások száma: ${strict ? `${r2} − ${r1} − 1` : `${r2} − ${r1} + 1`} = ${count}.`,
        ),
      ),
    };
  },
  parabola: (rng) => {
    const r1 = rng.int(-6, 2);
    const r2 = r1 + rng.int(2, 9);
    const sum = r1 + r2;
    const prod = r1 * r2;
    const xv = sum / 2;
    const yv = -((r2 - r1) ** 2) / 4;
    const f = (x: number) => x * x - sum * x + prod;
    expect(f(xv) === yv && f(r1) === 0 && f(r2) === 0, "parabola ellenőrzés");
    for (let i = -50; i <= 50; i++) expect(f(xv + i / 10) >= yv - 1e-9, "parabola minimum");
    const term = (c: number, v: string) => (c === 0 ? "" : ` ${c > 0 ? "+" : "−"} ${Math.abs(c)}${v}`);
    return {
      title: "Másodfokú függvény",
      statement_md: `Az f(x) = x²${term(-sum, "x")}${term(prod, "")} függvény grafikonja parabola. Határozd meg a zérushelyeit, a minimumának helyét és értékét, majd add meg az f(0) értékét!`,
      hint_md: "A minimumhely a két zérushely számtani közepe.",
      final_answer: `zérushelyek: ${r1} és ${r2}; minimum: x = ${hu(xv)}, f = ${hu(yv)}; f(0) = ${prod}`,
      solution_md: lines(
        "## Megoldás",
        steps(
          `Az f(x) = 0 egyenlet gyökei: ${r1} és ${r2}, mert (x − ${r1})(x − ${r2}) = x²${term(-sum, "x")}${term(prod, "")}.`,
          `A parabola felfelé nyílik, a minimum a zérushelyek közti szimmetriatengelyen van: x = (${r1} + ${r2}) / 2 = ${hu(xv)}.`,
          `A minimum értéke: f(${hu(xv)}) = ${hu(yv)}.`,
          `f(0) = ${prod}.`,
        ),
      ),
    };
  },
  exponencialis: (rng) => {
    const base = rng.pick([2, 3]);
    const k = rng.int(3, 6);
    const S = base ** (k - 1) * (base * base + 1);
    const lhs = (x: number) => base ** (x + 1) + base ** (x - 1);
    expect(Math.abs(lhs(k) - S) < 1e-9, "exponencialis ellenőrzés");
    expect(lhs(k - 1) !== S && lhs(k + 1) !== S, "exponencialis egyértelmű");
    return {
      title: "Exponenciális egyenlet",
      statement_md: `Oldd meg a valós számok halmazán: ${base}^(x+1) + ${base}^(x−1) = ${S}`,
      hint_md: `Emeld ki a ${base}^(x−1) tényezőt.`,
      final_answer: `x = ${k}`,
      solution_md: lines(
        "## Megoldás",
        steps(
          `${base}^(x+1) = ${base}² · ${base}^(x−1), ezért a bal oldal ${base}^(x−1) · (${base * base} + 1) = ${base * base + 1} · ${base}^(x−1).`,
          `Az egyenlet: ${base * base + 1} · ${base}^(x−1) = ${S}, innen ${base}^(x−1) = ${S / (base * base + 1)}.`,
          `${S / (base * base + 1)} = ${base}^${k - 1}, tehát x − 1 = ${k - 1}.`,
          `x = ${k}. Ellenőrzés: ${base}^${k + 1} + ${base}^${k - 1} = ${base ** (k + 1)} + ${base ** (k - 1)} = ${S}.`,
        ),
      ),
    };
  },
  kombinatorika: (rng) => {
    const n = rng.int(5, 7);
    const k = rng.int(2, 3);
    const result = fact(k) * fact(n - k + 1);
    let count = 0;
    for (const perm of permutations(Array.from({ length: n }, (_, i) => i))) {
      const pos = perm.map((v, i) => (v < k ? i : -1)).filter((i) => i >= 0);
      if (pos[pos.length - 1] - pos[0] === k - 1) count++;
    }
    expect(count === result, "kombinatorika ellenőrzés");
    const none = fact(n);
    return {
      title: "Könyvek a polcon",
      statement_md: `${n} különböző könyvet teszünk sorba a polcon. Hányféleképpen tehetjük ezt meg úgy, hogy ${k} kijelölt könyv egymás mellett álljon? Hány olyan sorrend van, amelyben ez nem teljesül?`,
      hint_md: "Vedd a kijelölt könyveket egyetlen egységnek, de ne feledd, hogy egymás között is cserélhetnek.",
      final_answer: `${result}, a többi sorrend: ${none - result}`,
      solution_md: lines(
        "## Megoldás",
        steps(
          `A ${k} kijelölt könyvet egy egységnek vesszük, így ${n - k + 1} egységet kell sorba rakni: ${n - k + 1}! = ${fact(n - k + 1)}.`,
          `A kijelölt könyvek egymás között ${k}! = ${fact(k)}-féleképpen cserélhetnek helyet.`,
          `Összesen: ${fact(n - k + 1)} · ${fact(k)} = ${result}.`,
          `Az összes sorrend ${n}! = ${none}, ezért ${none} − ${result} = ${none - result} sorrendben nem állnak egymás mellett.`,
        ),
      ),
    };
  },
};

// ---------- emelt szint (többlépéses, összetett feladatok) ----------

const emelt: Record<string, Gen> = {
  logaritmus: (rng) => {
    const p = rng.int(0, 5);
    let q = rng.int(1, 6);
    if (q === p) q = p + 1;
    const [lo, hi] = p < q ? [p, q] : [q, p];
    const s = lo + hi;
    const t = lo * hi;
    for (const e of [lo, hi]) expect(e * e - s * e + t === 0 && Math.abs(Math.log2(2 ** e) - e) < 1e-12, "logaritmus ellenőrzés");
    const term = (c: number, v: string) => (c === 0 ? "" : ` ${c > 0 ? "+" : "−"} ${Math.abs(c)}${v}`);
    return {
      title: "Másodfokúra visszavezethető logaritmusos egyenlet",
      statement_md: `Oldd meg a pozitív valós számok halmazán: (log₂ x)²${term(-s, " · log₂ x")}${term(t, "")} = 0`,
      hint_md: "Vezess be új ismeretlent: legyen y = log₂ x.",
      final_answer: `x = ${2 ** lo} vagy x = ${2 ** hi}`,
      solution_md: lines(
        "## Megoldás",
        steps(
          `Az értelmezési tartomány x > 0. Legyen y = log₂ x, ekkor y²${term(-s, "y")}${term(t, "")} = 0.`,
          `Ennek gyökei: y = ${lo} és y = ${hi}.`,
          `log₂ x = ${lo}, tehát x = 2^${lo} = ${2 ** lo}.`,
          `log₂ x = ${hi}, tehát x = 2^${hi} = ${2 ** hi}.`,
          `Mindkét érték pozitív, ezért mindkettő megoldás.`,
        ),
      ),
    };
  },
  trigonometria: (rng) => {
    const roots: [number, number][] = [[-1, 1], [-1, 2], [0, 1], [1, 2], [1, 1]];
    const picks = [...roots];
    const i1 = rng.int(0, picks.length - 1);
    let i2 = rng.int(0, picks.length - 1);
    if (i2 === i1) i2 = (i1 + 1) % picks.length;
    const [n1, d1] = picks[i1];
    const [n2, d2] = picks[i2];
    const fn = rng.pick(["sin", "cos"] as const);
    const A = d1 * d2;
    const B = -(n1 * d2 + n2 * d1);
    const C = n1 * n2;
    const poly = (v: number) => A * v * v + B * v + C;
    const val = (deg: number) => (fn === "sin" ? Math.sin((deg * Math.PI) / 180) : Math.cos((deg * Math.PI) / 180));
    const solsFor = (r: number) => {
      const out: number[] = [];
      for (let deg = 0; deg < 360; deg++) if (Math.abs(val(deg) - r) < 1e-9) out.push(deg);
      return out;
    };
    const s1 = solsFor(n1 / d1);
    const s2 = solsFor(n2 / d2);
    expect(s1.length > 0 && s2.length > 0, "trigonometria van megoldás");
    const all: number[] = [];
    for (let deg = 0; deg < 360; deg++) if (Math.abs(poly(val(deg))) < 1e-9) all.push(deg);
    expect(JSON.stringify(all) === JSON.stringify([...s1, ...s2].sort((a, b) => a - b)), "trigonometria teljes");
    const t = (c: number, v: string) => (c === 0 ? "" : ` ${c > 0 ? "+" : "−"} ${c === 1 || c === -1 ? "" : Math.abs(c)}${v}`);
    const lead = A === 1 ? `${fn}² x` : `${A} ${fn}² x`;
    const rtext = (n: number, d: number) => (d === 1 ? `${n}` : `${n}/${d}`);
    return {
      title: "Másodfokú trigonometrikus egyenlet",
      statement_md: `Oldd meg a [0°; 360°[ intervallumon: ${lead}${t(B, ` ${fn} x`)}${C === 0 ? "" : ` ${C > 0 ? "+" : "−"} ${Math.abs(C)}`} = 0`,
      hint_md: `Legyen y = ${fn} x, és oldd meg a másodfokú egyenletet y-ra. Ne feledd, hogy ${fn} x értéke −1 és 1 között van.`,
      final_answer: `x ∈ {${all.map((v) => `${v}°`).join("; ")}}`,
      solution_md: lines(
        "## Megoldás",
        steps(
          `Legyen y = ${fn} x. A másodfokú egyenlet: ${A}y²${t(B, "y")}${C === 0 ? "" : ` ${C > 0 ? "+" : "−"} ${Math.abs(C)}`} = 0.`,
          `A gyökök: y = ${rtext(n1, d1)} és y = ${rtext(n2, d2)}, mindkettő −1 és 1 között van.`,
          `${fn} x = ${rtext(n1, d1)} esetén a [0°; 360°[ intervallumban x ∈ {${s1.map((v) => `${v}°`).join("; ")}}.`,
          `${fn} x = ${rtext(n2, d2)} esetén x ∈ {${s2.map((v) => `${v}°`).join("; ")}}.`,
          `A megoldáshalmaz: {${all.map((v) => `${v}°`).join("; ")}}.`,
        ),
      ),
    };
  },
  doboz: (rng) => {
    const k = rng.int(2, 5);
    const a = 6 * k;
    const V = (x: number) => x * (a - 2 * x) ** 2;
    const x0 = k;
    let best = -Infinity;
    let bestX = 0;
    for (let i = 1; i < a / 2 * 1000; i++) {
      const x = i / 1000;
      const v = V(x);
      if (v > best) {
        best = v;
        bestX = x;
      }
    }
    expect(Math.abs(bestX - x0) < 0.002 && V(x0) === 16 * k ** 3, "doboz maximum");
    return {
      title: "Doboz maximális térfogata",
      statement_md: `Egy ${a} cm oldalú négyzet alakú kartonlap négy sarkából egyforma, x cm oldalú négyzeteket vágunk ki, majd az oldalakat felhajtva nyitott tetejű dobozt készítünk. Mekkora x esetén lesz a doboz térfogata a legnagyobb, és mekkora ez a legnagyobb térfogat?`,
      hint_md: "Írd fel a térfogatot x függvényében, és keresd a derivált zérushelyét az értelmezési tartományban.",
      final_answer: `x = ${x0} cm, a maximális térfogat ${16 * k ** 3} cm³`,
      solution_md: lines(
        "## Megoldás",
        steps(
          `A doboz alapja (${a} − 2x) oldalú négyzet, magassága x, tehát V(x) = x · (${a} − 2x)², ahol 0 < x < ${a / 2}.`,
          `V'(x) = (${a} − 2x)² − 4x · (${a} − 2x) = (${a} − 2x)(${a} − 6x).`,
          `A derivált zérushelyei: x = ${a / 2} (ez a tartomány határa) és x = ${a / 6}.`,
          `x = ${a / 6}-nál V' pozitívból negatívba vált, itt maximum van.`,
          `V(${a / 6}) = ${a / 6} · (${a} − ${a / 3})² = ${a / 6} · ${(a - a / 3) ** 2} = ${16 * k ** 3} cm³.`,
        ),
      ),
    };
  },
  ketgorbe: (rng) => {
    const p = rng.int(4, 9);
    const q = rng.int(1, p - 2);
    const diff = p - q;
    const area = diff ** 3 / 6;
    const f = (x: number) => -x * x + p * x - q * x;
    const N = 4000;
    const h = diff / N;
    let sum = f(0) + f(diff);
    for (let i = 1; i < N; i++) sum += f(i * h) * (i % 2 ? 4 : 2);
    expect(Math.abs((sum * h) / 3 - area) < 1e-6, "ketgorbe numerikus");
    return {
      title: "Két görbe közötti terület",
      statement_md: `Az f(x) = −x² + ${p}x parabola és a g(x) = ${q === 1 ? "" : q}x egyenes két pontban metszi egymást. Határozd meg a metszéspontok x koordinátáját, és számítsd ki a két görbe által közrefogott síkidom területét!`,
      hint_md: "A metszéspontok az f(x) = g(x) egyenlet megoldásai. A terület a (f − g) integrálja a két metszéspont között.",
      final_answer: `x = 0 és x = ${diff}; a terület ${fracText(diff ** 3, 6)} ≈ ${hu(round(area, 4))}`,
      solution_md: lines(
        "## Megoldás",
        steps(
          `f(x) = g(x): −x² + ${p}x = ${q}x, innen x · (${diff} − x) = 0, tehát x = 0 vagy x = ${diff}.`,
          `A [0; ${diff}] intervallumon a parabola van az egyenes fölött, a terület ∫ (−x² + ${diff}x) dx.`,
          `Primitív függvény: −x³/3 + ${diff}x²/2.`,
          `Behelyettesítve: −${diff ** 3}/3 + ${diff ** 3}/2 = ${diff ** 3}/6 = ${fracText(diff ** 3, 6)} ≈ ${hu(round(area, 4))}.`,
        ),
      ),
    };
  },
  binomialis: (rng) => {
    const n = rng.int(5, 7);
    const k = rng.int(1, 2);
    let good = 0;
    const total = 6 ** n;
    for (let m = 0; m < total; m++) {
      let x = m;
      let sixes = 0;
      for (let i = 0; i < n; i++) {
        if (x % 6 === 5) sixes++;
        x = Math.floor(x / 6);
      }
      if (sixes >= k) good++;
    }
    let less = 0;
    for (let j = 0; j < k; j++) less += choose(n, j) * 5 ** (n - j);
    expect(good === total - less, "binomialis ellenőrzés");
    const approx = round(good / total, 4);
    return {
      title: "Legalább ennyi hatos",
      statement_md: `Egy szabályos dobókockával ${n}-szor dobunk egymás után. Mennyi a valószínűsége, hogy legalább ${k} hatost dobunk? A választ törtként add meg, és kerekítve négy tizedesjegyre is.`,
      hint_md: "Könnyebb a komplementer esemény valószínűségét kiszámolni.",
      final_answer: `${fracText(good, total)} ≈ ${hu(approx)}`,
      solution_md: lines(
        "## Megoldás",
        steps(
          `A komplementer esemény: legfeljebb ${k - 1} hatost dobunk.`,
          `${k === 1 ? `Hatos nélkül: (5/6)^${n}, ez ${5 ** n}/${6 ** n}.` : `Hatos nélkül ${5 ** n}/${6 ** n}, pontosan egy hatossal ${n} · 5^${n - 1}/${6 ** n} = ${n * 5 ** (n - 1)}/${6 ** n}.`}`,
          `A komplementer valószínűsége ${less}/${total}.`,
          `A keresett valószínűség: 1 − ${less}/${total} = ${fracText(good, total)} ≈ ${hu(approx)}.`,
        ),
      ),
    };
  },
  vegtelensor: (rng) => {
    const v = rng.int(3, 6);
    const u = rng.int(1, v - 1);
    const a1 = (v - u) * rng.int(1, 4);
    const S = (a1 * v) / (v - u);
    expect(Number.isInteger(S), "vegtelensor egész");
    let part = 0;
    let term = a1;
    for (let i = 0; i < 400; i++) {
      part += term;
      term *= u / v;
    }
    expect(Math.abs(part - S) < 1e-6, "vegtelensor numerikus");
    const a4n = a1 * u ** 3;
    const a4d = v ** 3;
    return {
      title: "Végtelen mértani sor",
      statement_md: `Egy végtelen konvergens mértani sor első tagja ${a1}, összege ${S}. Határozd meg a sor hányadosát és negyedik tagját!`,
      hint_md: "Az összeg S = a₁ / (1 − q). Ebből fejezd ki q-t.",
      final_answer: `q = ${fracText(u, v)}, a negyedik tag ${fracText(a4n, a4d)}`,
      solution_md: lines(
        "## Megoldás",
        steps(
          `A konvergens sor összege S = a₁ / (1 − q), tehát ${S} = ${a1} / (1 − q).`,
          `1 − q = ${a1}/${S} = ${fracText(a1, S)}, innen q = ${fracText(u, v)}.`,
          `|q| < 1, ezért a sor valóban konvergens.`,
          `A negyedik tag: a₄ = a₁ · q³ = ${a1} · (${fracText(u, v)})³ = ${fracText(a4n, a4d)}.`,
        ),
      ),
    };
  },
  kup: (rng) => {
    const triples = [[3, 4, 5], [6, 8, 10], [5, 12, 13], [8, 15, 17], [9, 12, 15], [12, 16, 20]];
    const t = rng.pick(triples);
    const [r, m, l] = rng.pick([[t[0], t[1], t[2]], [t[1], t[0], t[2]]]);
    expect(r * r + m * m === l * l, "kup pitagorasz");
    const vNum = r * r * m;
    const aCoef = r * (r + l);
    expect(Math.abs((Math.PI * r * r * m) / 3 - (vNum / 3) * Math.PI) < 1e-9, "kup térfogat");
    const vApprox = round((vNum / 3) * Math.PI, 2);
    const aApprox = round(aCoef * Math.PI, 2);
    return {
      title: "Forgáskúp",
      statement_md: `Egy forgáskúp alapkörének sugara ${r} cm, alkotója ${l} cm. Mekkora a kúp magassága, térfogata és felszíne? A térfogatot és a felszínt pontosan (π-vel) és két tizedesjegyre kerekítve is add meg!`,
      hint_md: "A magasságot a kúp tengelymetszetében, a Pitagorasz-tétellel kapod. A felszín: alapkör + palást.",
      final_answer: `m = ${m} cm; V = ${piText(vNum, 3)} cm³ ≈ ${hu(vApprox)} cm³; A = ${aCoef}π cm² ≈ ${hu(aApprox)} cm²`,
      solution_md: lines(
        "## Megoldás",
        steps(
          `A magasság: m = √(${l}² − ${r}²) = √${l * l - r * r} = ${m} cm.`,
          `V = r² · π · m / 3 = ${r * r} · ${m} · π / 3 = ${piText(vNum, 3)} ≈ ${hu(vApprox)} cm³.`,
          `Az alapkör területe ${r * r}π, a palást területe r · π · l = ${r * l}π.`,
          `A felszín: ${r * r}π + ${r * l}π = ${aCoef}π ≈ ${hu(aApprox)} cm².`,
        ),
      ),
    };
  },
  ules: (rng) => {
    const n = rng.int(3, 4);
    const result = 2 * fact(n) ** 2;
    // felsorolás: n fiú (0..n-1) és n lány (n..2n-1) sorba, felváltva
    let count = 0;
    for (const perm of permutations(Array.from({ length: 2 * n }, (_, i) => i))) {
      let ok = true;
      for (let i = 0; i + 1 < perm.length; i++) {
        if (perm[i] < n === perm[i + 1] < n) {
          ok = false;
          break;
        }
      }
      if (ok) count++;
    }
    expect(count === result, "ules felsorolás");
    return {
      title: "Felváltva a sorban",
      statement_md: `${n} fiú és ${n} lány leül egy sorba, ${2 * n} egymás melletti székre. Hányféleképpen ülhetnek le úgy, hogy két fiú ne üljön egymás mellett és két lány se? Hány különböző ülésrend van összesen?`,
      hint_md: "Gondold végig, hogy kivel kezdődhet a sor, és hány módon tölthetők be a fiúk, illetve a lányok helyei.",
      final_answer: `${result} (összes ülésrend: ${fact(2 * n)})`,
      solution_md: lines(
        "## Megoldás",
        steps(
          `Felváltva ülésnél a sor fiúval vagy lánnyal kezdődhet, ez 2 eset.`,
          `Adott kezdés esetén a fiúk helyei rögzítettek, őket ${n}! = ${fact(n)}-féleképpen ültethetjük le.`,
          `A lányok helyei is rögzítettek, őket szintén ${n}! = ${fact(n)}-féleképpen.`,
          `Összesen: 2 · ${fact(n)} · ${fact(n)} = ${result}. Az összes ülésrend ${2 * n}! = ${fact(2 * n)}.`,
        ),
      ),
    };
  },
  abszolut: (rng) => {
    const a = rng.int(-5, 3);
    const b = a + rng.int(2, 7);
    const c = b - a + rng.int(2, 8);
    const lo = (a + b - c) / 2;
    const hi = (a + b + c) / 2;
    let seen = 0;
    for (let i = (a - c - 2) * 2; i <= (b + c + 2) * 2; i++) {
      const x = i / 2;
      const inSet = Math.abs(x - a) + Math.abs(x - b) < c;
      expect(inSet === (x > lo && x < hi), "abszolut tartomány");
      if (inSet && Number.isInteger(x)) seen++;
    }
    const intCount = Math.ceil(hi) - 1 - (Math.floor(lo) + 1) + 1;
    expect(seen === intCount, "abszolut egész");
    const sh = (x: number) => (x === 0 ? "x" : x > 0 ? `x − ${x}` : `x + ${-x}`);
    return {
      title: "Abszolútértékes egyenlőtlenség",
      statement_md: `Oldd meg a valós számok halmazán: |${sh(a)}| + |${sh(b)}| < ${c}. Hány egész szám a megoldása?`,
      hint_md: "Bontsd három esetre az abszolútértékeket: x ≤ a, a < x < b, x ≥ b.",
      final_answer: `${hu(lo)} < x < ${hu(hi)}, ${intCount} egész szám`,
      solution_md: lines(
        "## Megoldás",
        steps(
          `Ha x ≤ ${a}: −(${sh(a)}) − (${sh(b)}) < ${c}, azaz ${-2}x + ${a + b} < ${c}, innen x > ${hu(lo)}.`,
          `Ha ${a} < x < ${b}: a bal oldal állandó, ${b - a}, és ${b - a} < ${c} igaz, tehát az egész köztes szakasz megoldás.`,
          `Ha x ≥ ${b}: 2x − ${a + b} < ${c}, innen x < ${hu(hi)}.`,
          `A három eset egyesítése: ${hu(lo)} < x < ${hu(hi)}.`,
          `Az egész megoldások száma: ${intCount}.`,
        ),
      ),
    };
  },
  gyokos: (rng) => {
    for (let tries = 0; tries < 200; tries++) {
      const b = rng.int(0, 4);
      const r1 = b + rng.int(2, 6);
      const r2 = 2 * b + 1 - r1;
      if (r2 >= b) continue;
      const a = b * b - r1 * r2;
      // gyökök: x + a = (x − b)²
      const ok = (x: number) => x + a >= 0 && x - b >= 0 && Math.abs(Math.sqrt(x + a) - (x - b)) < 1e-9;
      const found: number[] = [];
      for (let x = -50; x <= 80; x++) if (ok(x)) found.push(x);
      expect(found.length === 1 && found[0] === r1, "gyokos egyetlen valódi gyök");
      expect(r2 + a >= 0 && (r2 - b) ** 2 === r2 + a, "gyokos hamis gyök");
      const sh = (x: number) => (x === 0 ? "x" : `x − ${x}`);
      const s = 2 * b + 1;
      return {
        title: "Gyökös egyenlet",
        statement_md: `Oldd meg a valós számok halmazán: √(x + ${a}) = ${sh(b)}`,
        hint_md: "Négyzetre emelés után ellenőrizd mindkét kapott értéket az eredeti egyenletben.",
        final_answer: `x = ${r1}`,
        solution_md: lines(
          "## Megoldás",
          steps(
            `Értelmezési feltétel: x + ${a} ≥ 0, és a jobb oldalnak sem lehet negatív: ${sh(b)} ≥ 0, azaz x ≥ ${b}.`,
            `Négyzetre emelve: x + ${a} = (${sh(b)})² = x² − ${2 * b}x + ${b * b}, rendezve x² − ${s}x + ${b * b - a} = 0.`,
            `A gyökök: x = ${r1} és x = ${r2} (összegük ${s}, szorzatuk ${r1 * r2}).`,
            `x = ${r2} nem felel meg, mert ${r2} < ${b}, a jobb oldal negatív lenne (hamis gyök).`,
            `x = ${r1}: √(${r1} + ${a}) = ${r1 + a >= 0 ? Math.sqrt(r1 + a) : "?"}, és ${r1} − ${b} = ${r1 - b}, egyenlő.`,
          ),
        ),
      };
    }
    throw new Error("gyokos: nem találtam paramétert");
  },
};

const POOLS: Record<PuzzleLevel, Record<string, Gen>> = { felveteli, kozep, emelt };

export function listKinds(level: PuzzleLevel): string[] {
  return Object.keys(POOLS[level]);
}

// A napi feladvány: a típust a napi sorszám forgatja, a paramétereket a dátumból és szintből
// képzett mag adja. Ugyanarra a napra és szintre mindig ugyanazt adja (újrafuttatható).
export function generateDailyPuzzle(dateIso: string, level: PuzzleLevel): GeneratedPuzzle {
  const kinds = listKinds(level);
  const day = dayNumber(dateIso);
  const kind = kinds[((day % kinds.length) + kinds.length) % kinds.length];
  // Ha egy paraméterválasztás nem felel meg a szabályoknak (pl. nem reális életkor), a következő,
  // ugyancsak dátumból képzett maggal próbáljuk újra. Rossz válasz így sem kerülhet ki.
  let lastError: unknown;
  for (let attempt = 0; attempt < 60; attempt++) {
    try {
      const rng = makeRng(hashString(`${dateIso}|${level}|${attempt}`));
      const out = POOLS[level][kind](rng, level);
      const stepCount = out.solution_md.split("\n").filter((row) => /^\d+\. /.test(row)).length;
      const minSteps = level === "emelt" ? 4 : 3;
      expect(stepCount >= minSteps, `${level}/${kind}: legalább ${minSteps} megoldási lépés kell, van ${stepCount}`);
      return {
        level,
        kind,
        title: tidy(out.title),
        statement_md: tidy(out.statement_md),
        hint_md: tidy(out.hint_md),
        final_answer: tidy(out.final_answer),
        solution_md: tidy(out.solution_md),
      };
    } catch (error) {
      lastError = error;
    }
  }
  throw lastError;
}
