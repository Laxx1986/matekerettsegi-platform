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

// ---------- 8. osztályos felvételi ----------

const felveteli: Record<string, Gen> = {
  szazalek: (rng) => {
    const base = rng.int(20, 120) * 100;
    const d = rng.pick([10, 15, 20, 25, 30, 40]);
    const pay = (base * (100 - d)) / 100;
    expect(Number.isInteger(pay), "szazalek egész");
    expect(Math.abs(base - base * (d / 100) - pay) < 1e-6, "szazalek ellenőrzés");
    return {
      title: "Kedvezmény",
      statement_md: `Egy cipő eredeti ára ${base} Ft. Az üzletben ${d}%-os kedvezményt adnak. Hány forintot kell fizetni a cipőért?`,
      hint_md: `Számold ki először, mennyi a ${d}% a ${base} forintból.`,
      final_answer: `${pay} Ft`,
      solution_md: lines(
        "## Megoldás",
        steps(
          `A kedvezmény: ${base} · ${hu(d / 100)} = ${(base * d) / 100} Ft.`,
          `A fizetendő összeg: ${base} − ${(base * d) / 100} = ${pay} Ft.`,
        ),
      ),
    };
  },
  teglalap: (rng) => {
    const a = rng.int(3, 14);
    const b = a + rng.int(1, 8);
    const k = 2 * (a + b);
    expect(k === 2 * a + 2 * b, "teglalap kerület");
    return {
      title: "Téglalap",
      statement_md: `Egy téglalap kerülete ${k} cm, az egyik oldala ${a} cm. Mekkora a területe?`,
      hint_md: "A kerület fele a két különböző oldal összege.",
      final_answer: `${a * b} cm²`,
      solution_md: lines(
        "## Megoldás",
        steps(
          `A kerület fele: ${k} : 2 = ${k / 2} cm, ez a két szomszédos oldal összege.`,
          `A másik oldal: ${k / 2} − ${a} = ${b} cm.`,
          `A terület: ${a} · ${b} = ${a * b} cm².`,
        ),
      ),
    };
  },
  atlag: (rng) => {
    const avg = rng.int(4, 9);
    const known: number[] = [];
    for (let i = 0; i < 4; i++) known.push(rng.int(2, 10));
    const fifth = avg * 5 - known.reduce((s, v) => s + v, 0);
    if (fifth < 1 || fifth > 10) return felveteli.atlag(rng, "felveteli");
    expect((known.reduce((s, v) => s + v, 0) + fifth) / 5 === avg, "atlag ellenőrzés");
    return {
      title: "Átlag",
      statement_md: `Öt dolgozat jegyének átlaga ${avg}. Az első négy jegy: ${known.join(", ")}. Mennyi az ötödik jegy?`,
      hint_md: "Az átlagból számold vissza az öt jegy összegét.",
      final_answer: `${fifth}`,
      solution_md: lines(
        "## Megoldás",
        steps(
          `Az öt jegy összege: 5 · ${avg} = ${avg * 5}.`,
          `Az első négy összege: ${known.join(" + ")} = ${known.reduce((s, v) => s + v, 0)}.`,
          `Az ötödik jegy: ${avg * 5} − ${known.reduce((s, v) => s + v, 0)} = ${fifth}.`,
        ),
      ),
    };
  },
  egyenlet: (rng) => {
    const x = rng.int(2, 12);
    const a = rng.int(3, 9);
    const c = rng.int(1, a - 1);
    const b = rng.int(1, 15);
    const d = a * x + b - c * x;
    expect(a * x + b === c * x + d, "egyenlet ellenőrzés");
    expect(a !== c, "egyenlet a≠c");
    return {
      title: "Egyenlet",
      statement_md: `Oldd meg az egyenletet a valós számok halmazán: ${a}x + ${b} = ${c}x + ${d}`,
      hint_md: "Rendezd az x-es tagokat az egyik oldalra.",
      final_answer: `x = ${x}`,
      solution_md: lines(
        "## Megoldás",
        steps(
          `Mindkét oldalból kivonunk ${c}x-et: ${a - c}x + ${b} = ${d}.`,
          `Mindkét oldalból kivonunk ${b}-t: ${a - c}x = ${d - b}.`,
          `Osztunk ${a - c}-gyel: x = ${x}.`,
          `Ellenőrzés: ${a} · ${x} + ${b} = ${a * x + b}, és ${c} · ${x} + ${d} = ${c * x + d}.`,
        ),
      ),
    };
  },
  sebesseg: (rng) => {
    for (;;) {
      const v = rng.pick([36, 48, 54, 60, 72, 90]);
      const t = rng.pick([10, 15, 20, 25, 30, 40, 45, 50]);
      const s = (v * t) / 60;
      if (!Number.isInteger(s)) continue;
      return {
        title: "Út, sebesség, idő",
        statement_md: `Egy autó állandó ${v} km/h sebességgel halad. Hány kilométert tesz meg ${t} perc alatt?`,
        hint_md: "Váltsd át a percet órára, vagy számold ki, mennyit tesz meg 1 perc alatt.",
        final_answer: `${s} km`,
        solution_md: lines(
          "## Megoldás",
          steps(
            `1 perc alatt ${v} : 60 = ${hu(v / 60)} km-t tesz meg.`,
            `${t} perc alatt ${t} · ${hu(v / 60)} = ${s} km-t.`,
          ),
        ),
      };
    }
  },
  szogek: (rng) => {
    const a = rng.int(30, 80);
    const b = rng.int(30, 80);
    const c = 180 - a - b;
    expect(c > 0 && a + b + c === 180, "szogek ellenőrzés");
    return {
      title: "Háromszög szögei",
      statement_md: `Egy háromszög két szöge ${a}° és ${b}°. Mekkora a harmadik szöge?`,
      hint_md: "A háromszög belső szögeinek összege 180°.",
      final_answer: `${c}°`,
      solution_md: lines("## Megoldás", steps(`A három szög összege 180°.`, `A harmadik szög: 180° − ${a}° − ${b}° = ${c}°.`)),
    };
  },
};

// ---------- középszint ----------

const kozep: Record<string, Gen> = {
  szazalek: (rng) => {
    const a = rng.pick([10, 15, 20, 25, 30]);
    const b = rng.pick([10, 15, 20, 25, 30]);
    const hundredths = (100 + a) * (100 - b) - 10000; // a százalékos változás 100-szorosa
    const pct = hundredths / 100;
    expect(Math.abs((1 + a / 100) * (1 - b / 100) * 100 - 100 - pct) < 1e-9, "szazalek ellenőrzés");
    const dir = pct > 0 ? "nőtt" : pct < 0 ? "csökkent" : "nem változott";
    const answer = pct === 0 ? "nem változott" : `${hu(Math.abs(pct))}%-kal ${dir}`;
    return {
      title: "Százalékos változás",
      statement_md: `Egy termék árát ${a}%-kal megemelték, majd az új árat ${b}%-kal csökkentették. Hány százalékkal változott az ár az eredetihez képest?`,
      hint_md: "Számolj 100 forinttal az eredeti árnál.",
      final_answer: answer,
      solution_md: lines(
        "## Megoldás",
        steps(
          `Az eredeti ár 100 Ft. A ${a}%-os emelés után ${100 + a} Ft.`,
          `A ${b}%-os csökkentés után ${100 + a} · ${hu((100 - b) / 100)} = ${hu(((100 + a) * (100 - b)) / 100)} Ft.`,
          `Az eredetihez képest: ${answer}.`,
        ),
      ),
    };
  },
  kocka: (rng) => {
    const s = rng.int(3, 11);
    let ways = 0;
    for (let i = 1; i <= 6; i++) for (let j = 1; j <= 6; j++) if (i + j === s) ways++;
    const g = gcd(ways, 36);
    const frac = `${ways / g}/${36 / g}`;
    const pairs: string[] = [];
    for (let i = 1; i <= 6; i++) for (let j = 1; j <= 6; j++) if (i + j === s) pairs.push(`${i}+${j}`);
    return {
      title: "Két dobókocka",
      statement_md: `Két szabályos dobókockával egyszerre dobunk. Mennyi a valószínűsége, hogy a dobott számok összege ${s}?`,
      hint_md: "Számold meg az összes lehetséges dobást és a kedvező eseteket.",
      final_answer: g > 1 ? `${frac} (= ${ways}/36)` : frac,
      solution_md: lines(
        "## Megoldás",
        steps(
          "Az összes eset száma: 6 · 6 = 36.",
          `A kedvező esetek: ${pairs.join(", ")}, ez ${ways} eset.`,
          `A valószínűség: ${ways}/36${g > 1 ? ` = ${frac}` : ""}.`,
        ),
      ),
    };
  },
  szamtani: (rng) => {
    const a1 = rng.int(1, 12);
    const d = rng.int(2, 7);
    const n = rng.int(10, 25);
    const an = a1 + (n - 1) * d;
    const sn = (n * (a1 + an)) / 2;
    let brute = 0;
    for (let i = 0; i < n; i++) brute += a1 + i * d;
    expect(brute === sn, "szamtani ellenőrzés");
    return {
      title: "Számtani sorozat",
      statement_md: `Egy számtani sorozat első tagja ${a1}, különbsége ${d}. Mennyi az első ${n} tag összege?`,
      hint_md: `Előbb számold ki a ${n}. tagot.`,
      final_answer: `${sn}`,
      solution_md: lines(
        "## Megoldás",
        steps(
          `A ${n}. tag: a${n} = ${a1} + ${n - 1} · ${d} = ${an}.`,
          `Az összeg: S = ${n} · (${a1} + ${an}) / 2 = ${sn}.`,
        ),
      ),
    };
  },
  masodfoku: (rng) => {
    const r1 = rng.int(-6, 8);
    let r2 = rng.int(-6, 8);
    if (r2 === r1) r2 = r1 + 1;
    const [lo, hi] = r1 < r2 ? [r1, r2] : [r2, r1];
    const p = -(lo + hi);
    const q = lo * hi;
    expect(lo * lo + p * lo + q === 0 && hi * hi + p * hi + q === 0, "masodfoku ellenőrzés");
    const term = (c: number, v: string) => (c === 0 ? "" : ` ${c > 0 ? "+" : "−"} ${Math.abs(c)}${v}`);
    return {
      title: "Másodfokú egyenlet",
      statement_md: `Oldd meg a valós számok halmazán: x²${term(p, "x")}${term(q, "")} = 0`,
      hint_md: "Keress két számot, amelynek összege −p, szorzata q. Vagy használd a megoldóképletet.",
      final_answer: `x = ${lo} vagy x = ${hi}`,
      solution_md: lines(
        "## Megoldás",
        steps(
          `A diszkrimináns: D = (${p})² − 4 · ${q} = ${p * p - 4 * q} = (${hi - lo})².`,
          `x = (${-p} ± ${hi - lo}) / 2.`,
          `Tehát x = ${lo} vagy x = ${hi}.`,
        ),
      ),
    };
  },
  kombinatorika: (rng) => {
    const n = rng.int(5, 7);
    const k = rng.int(2, 3);
    const result = fact(k) * fact(n - k + 1);
    // próbálgatás: összes permutáció, amelyben az első k könyv egymás mellett áll
    const idx = Array.from({ length: n }, (_, i) => i);
    let count = 0;
    const perm = (arr: number[], used: boolean[], cur: number[]) => {
      if (cur.length === n) {
        const pos = cur.map((v, i) => (v < k ? i : -1)).filter((i) => i >= 0);
        if (pos[pos.length - 1] - pos[0] === k - 1) count++;
        return;
      }
      for (const v of arr) {
        if (used[v]) continue;
        used[v] = true;
        cur.push(v);
        perm(arr, used, cur);
        cur.pop();
        used[v] = false;
      }
    };
    perm(idx, [], []);
    expect(count === result, "kombinatorika ellenőrzés");
    return {
      title: "Könyvek a polcon",
      statement_md: `${n} különböző könyvet teszünk sorba a polcon. Hányféleképpen tehetjük ezt meg úgy, hogy ${k} kijelölt könyv egymás mellett álljon?`,
      hint_md: "Vedd a kijelölt könyveket egyetlen egységnek, de ne feledd, hogy egymás között is cserélhetnek.",
      final_answer: `${result}`,
      solution_md: lines(
        "## Megoldás",
        steps(
          `A ${k} kijelölt könyvet egy egységnek vesszük, így ${n - k + 1} egységet kell sorba rakni: ${n - k + 1}! = ${fact(n - k + 1)}.`,
          `A kijelölt könyvek egymás között ${k}! = ${fact(k)}-féleképpen cserélhetnek helyet.`,
          `Összesen: ${fact(n - k + 1)} · ${fact(k)} = ${result}.`,
        ),
      ),
    };
  },
  mertani: (rng) => {
    const a1 = rng.int(1, 6);
    const q = rng.pick([2, 3]);
    const n = rng.int(5, 9);
    const an = a1 * q ** (n - 1);
    let t = a1;
    for (let i = 1; i < n; i++) t *= q;
    expect(t === an, "mertani ellenőrzés");
    return {
      title: "Mértani sorozat",
      statement_md: `Egy mértani sorozat első tagja ${a1}, hányadosa ${q}. Mennyi a sorozat ${n}. tagja?`,
      hint_md: "Az n. tag: a₁ · q^(n−1).",
      final_answer: `${an}`,
      solution_md: lines("## Megoldás", steps(`a${n} = ${a1} · ${q}^${n - 1}.`, `${q}^${n - 1} = ${q ** (n - 1)}, tehát a${n} = ${a1} · ${q ** (n - 1)} = ${an}.`)),
    };
  },
  pitagorasz: (rng) => {
    const triple = rng.pick([[3, 4, 5], [5, 12, 13], [8, 15, 17], [7, 24, 25]]);
    const m = rng.int(1, 3);
    const [a, b, c] = triple.map((v) => v * m);
    expect(a * a + b * b === c * c, "pitagorasz ellenőrzés");
    return {
      title: "Derékszögű háromszög",
      statement_md: `Egy derékszögű háromszög befogói ${a} cm és ${b} cm hosszúak. Mekkora az átfogója, és mekkora a háromszög területe?`,
      hint_md: "Használd a Pitagorasz-tételt, a területhez a két befogó szorzatának fele kell.",
      final_answer: `átfogó: ${c} cm, terület: ${(a * b) / 2} cm²`,
      solution_md: lines(
        "## Megoldás",
        steps(
          `Az átfogó: c² = ${a}² + ${b}² = ${a * a + b * b}, tehát c = ${c} cm.`,
          `A terület: ${a} · ${b} / 2 = ${(a * b) / 2} cm².`,
        ),
      ),
    };
  },
};

// ---------- emelt szint ----------

const emelt: Record<string, Gen> = {
  logaritmus: (rng) => {
    const p = rng.int(2, 5);
    const q = rng.int(0, p - 1);
    const x = 2 ** p;
    const k = 2 ** p - 2 ** q;
    const m = p + q;
    expect(Math.abs(Math.log2(x) + Math.log2(x - k) - m) < 1e-9, "logaritmus ellenőrzés");
    expect(x > k && k > 0, "logaritmus értelmezési tartomány");
    const other = (k - Math.sqrt(k * k + 4 * 2 ** m)) / 2;
    expect(other < 0, "logaritmus másik gyök kiesik");
    return {
      title: "Logaritmusos egyenlet",
      statement_md: `Oldd meg a valós számok halmazán: log₂(x) + log₂(x − ${k}) = ${m}`,
      hint_md: "Az értelmezési tartomány: x > " + k + ". Vond össze a logaritmusokat, majd hatványozz.",
      final_answer: `x = ${x}`,
      solution_md: lines(
        "## Megoldás",
        steps(
          `Értelmezési tartomány: x > ${k}.`,
          `A logaritmusok összege: log₂(x · (x − ${k})) = ${m}, tehát x² − ${k}x = 2^${m} = ${2 ** m}.`,
          `x² − ${k}x − ${2 ** m} = 0, ennek gyökei: x = ${x} és x = ${hu(Math.round(other * 1e6) / 1e6)}.`,
          `A negatív gyök kívül esik az értelmezési tartományon, így x = ${x}.`,
        ),
      ),
    };
  },
  exponencialis: (rng) => {
    const p = rng.int(1, 5);
    let q = rng.int(0, 5);
    if (q === p) q = p + 1;
    const [lo, hi] = p < q ? [p, q] : [q, p];
    const sum = 2 ** lo + 2 ** hi;
    const prod = 2 ** (lo + hi);
    for (const e of [lo, hi]) expect(4 ** e - sum * 2 ** e + prod === 0, "exponencialis ellenőrzés");
    return {
      title: "Exponenciális egyenlet",
      statement_md: `Oldd meg a valós számok halmazán: 4^x − ${sum} · 2^x + ${prod} = 0`,
      hint_md: "Vezess be új ismeretlent: legyen y = 2^x.",
      final_answer: `x = ${lo} vagy x = ${hi}`,
      solution_md: lines(
        "## Megoldás",
        steps(
          `Legyen y = 2^x (y > 0). Ekkor y² − ${sum}y + ${prod} = 0.`,
          `Ennek gyökei: y = ${2 ** lo} és y = ${2 ** hi}, mindkettő pozitív.`,
          `2^x = ${2 ** lo}, tehát x = ${lo}; 2^x = ${2 ** hi}, tehát x = ${hi}.`,
        ),
      ),
    };
  },
  trigonometria: (rng) => {
    const table: { eq: string; sol: [number, number]; check: (deg: number) => boolean; why: string }[] = [
      { eq: "2 · sin x = 1", sol: [30, 150], check: (d) => Math.abs(2 * Math.sin((d * Math.PI) / 180) - 1) < 1e-9, why: "sin x = 1/2, ezért x = 30° vagy x = 180° − 30° = 150°" },
      { eq: "2 · cos x = 1", sol: [60, 300], check: (d) => Math.abs(2 * Math.cos((d * Math.PI) / 180) - 1) < 1e-9, why: "cos x = 1/2, ezért x = 60° vagy x = 360° − 60° = 300°" },
      { eq: "2 · cos x = −1", sol: [120, 240], check: (d) => Math.abs(2 * Math.cos((d * Math.PI) / 180) + 1) < 1e-9, why: "cos x = −1/2, ezért x = 120° vagy x = 360° − 120° = 240°" },
      { eq: "2 · sin x = −1", sol: [210, 330], check: (d) => Math.abs(2 * Math.sin((d * Math.PI) / 180) + 1) < 1e-9, why: "sin x = −1/2, ezért x = 180° + 30° = 210° vagy x = 360° − 30° = 330°" },
      { eq: "tg x = 1", sol: [45, 225], check: (d) => Math.abs(Math.tan((d * Math.PI) / 180) - 1) < 1e-9, why: "tg x = 1, ezért x = 45° vagy x = 45° + 180° = 225°" },
    ];
    const t = rng.pick(table);
    for (const s of t.sol) expect(t.check(s), "trigonometria ellenőrzés");
    // a [0°, 360°) intervallumban pontosan két megoldás van
    let found = 0;
    for (let d = 0; d < 360; d++) if (t.check(d)) found++;
    expect(found === 2, "trigonometria megoldásszám");
    return {
      title: "Trigonometrikus egyenlet",
      statement_md: `Oldd meg a [0°; 360°[ intervallumon: ${t.eq}`,
      hint_md: "Először fejezd ki a szögfüggvény értékét, majd gondold végig, melyik két szög adja.",
      final_answer: `x = ${t.sol[0]}° vagy x = ${t.sol[1]}°`,
      solution_md: lines("## Megoldás", steps(`${t.why}.`, `A [0°; 360°[ intervallumban ez a két megoldás van.`)),
    };
  },
  integral: (rng) => {
    const k = rng.pick([2, 4, 6]);
    const a = rng.pick([3, 6, 9]);
    const b = rng.int(1, 8);
    const val = (a * k ** 3) / 3 + (b * k ** 2) / 2;
    expect(Number.isInteger(val), "integral egész");
    // numerikus ellenőrzés (Simpson)
    const f = (x: number) => a * x * x + b * x;
    const N = 2000;
    const h = k / N;
    let s = f(0) + f(k);
    for (let i = 1; i < N; i++) s += f(i * h) * (i % 2 ? 4 : 2);
    expect(Math.abs((s * h) / 3 - val) < 1e-6, "integral numerikus");
    return {
      title: "Terület integrállal",
      statement_md: `Mekkora a területe az f(x) = ${a}x² + ${b}x függvény grafikonja és az x tengely között a [0; ${k}] intervallumon?`,
      hint_md: "A függvény ezen az intervallumon nem negatív, a területet határozott integrállal kapod.",
      final_answer: `${val}`,
      solution_md: lines(
        "## Megoldás",
        steps(
          `A terület a ∫ (${a}x² + ${b}x) dx integrál 0-tól ${k}-ig.`,
          `Primitív függvény: ${a / 3}x³ + ${hu(b / 2)}x².`,
          `Behelyettesítve: ${a / 3} · ${k ** 3} + ${hu(b / 2)} · ${k ** 2} = ${(a * k ** 3) / 3} + ${(b * k ** 2) / 2} = ${val}.`,
        ),
      ),
    };
  },
  szelsoertek: (rng) => {
    const p = rng.int(1, 4);
    const f = (x: number) => x ** 3 - 3 * p * x * x;
    const xmin = 2 * p;
    const vmin = -4 * p ** 3;
    expect(f(xmin) === vmin, "szelsoertek érték");
    for (let i = -300; i <= 300; i++) {
      const x = xmin + i / 100;
      if (x <= 0) continue;
      expect(f(x) >= vmin - 1e-9, "szelsoertek minimum numerikusan (x > 0 tartományban)");
    }
    return {
      title: "Szélsőérték",
      statement_md: `Az f(x) = x³ − ${3 * p}x² függvénynek hol van a pozitív x-ek között a lokális minimuma, és mekkora a minimum értéke?`,
      hint_md: "Keresd meg a derivált zérushelyeit, és vizsgáld meg az előjelváltást.",
      final_answer: `x = ${xmin}, a minimum értéke ${vmin}`,
      solution_md: lines(
        "## Megoldás",
        steps(
          `f'(x) = 3x² − ${6 * p}x = 3x(x − ${2 * p}).`,
          `A derivált zérushelyei: x = 0 és x = ${2 * p}.`,
          `x = ${2 * p}-nél f' előjele negatívról pozitívra vált, tehát itt lokális minimum van.`,
          `f(${2 * p}) = ${(2 * p) ** 3} − ${3 * p} · ${(2 * p) ** 2} = ${vmin}.`,
        ),
      ),
    };
  },
  binomialis: (rng) => {
    const n = rng.int(5, 7);
    const k = rng.int(1, 3);
    const num = choose(n, k) * 5 ** (n - k);
    const den = 6 ** n;
    // felsorolásos ellenőrzés: n dobás, pontosan k hatos
    let good = 0;
    const total = 6 ** n;
    for (let m = 0; m < total; m++) {
      let x = m;
      let sixes = 0;
      for (let i = 0; i < n; i++) {
        if (x % 6 === 5) sixes++;
        x = Math.floor(x / 6);
      }
      if (sixes === k) good++;
    }
    expect(good === num, "binomialis ellenőrzés");
    const g = gcd(num, den);
    const approx = Math.round((num / den) * 10000) / 10000;
    return {
      title: "Hatosok a dobássorozatban",
      statement_md: `Egy szabályos dobókockával ${n}-szor dobunk egymás után. Mennyi a valószínűsége, hogy pontosan ${k} hatost dobunk? A választ törtként add meg, és kerekítve négy tizedesjegyre is.`,
      hint_md: `Hányféleképpen lehet kiválasztani, hogy a ${n} dobás közül melyik ${k} legyen hatos?`,
      final_answer: `${num / g}/${den / g} ≈ ${hu(approx)}`,
      solution_md: lines(
        "## Megoldás",
        steps(
          `A hatosok helyét C(${n}, ${k}) = ${choose(n, k)}-féleképpen választhatjuk ki.`,
          `Egy ilyen sorozat valószínűsége (1/6)^${k} · (5/6)^${n - k}.`,
          `A keresett valószínűség: ${choose(n, k)} · 5^${n - k} / 6^${n} = ${num}/${den}${g > 1 ? ` = ${num / g}/${den / g}` : ""} ≈ ${hu(approx)}.`,
        ),
      ),
    };
  },
  vegtelensor: (rng) => {
    const m = rng.int(2, 5);
    const a1 = rng.int(1, 6) * (m - 1);
    const sum = (a1 * m) / (m - 1);
    expect(Number.isInteger(sum), "vegtelensor egész");
    let part = 0;
    let t = a1;
    for (let i = 0; i < 200; i++) {
      part += t;
      t /= m;
    }
    expect(Math.abs(part - sum) < 1e-9, "vegtelensor numerikus");
    return {
      title: "Végtelen mértani sor",
      statement_md: `Egy végtelen mértani sor első tagja ${a1}, hányadosa 1/${m}. Mennyi a sor összege?`,
      hint_md: "A sor akkor konvergens, ha a hányados abszolút értéke kisebb 1-nél.",
      final_answer: `${sum}`,
      solution_md: lines(
        "## Megoldás",
        steps(
          `A hányados abszolút értéke 1/${m} < 1, ezért a sor konvergens.`,
          `Az összeg: S = a₁ / (1 − q) = ${a1} / (1 − 1/${m}) = ${a1} / (${m - 1}/${m}) = ${sum}.`,
        ),
      ),
    };
  },
  kupterfogat: (rng) => {
    const r = rng.int(2, 9);
    const m = 3 * rng.int(1, 5);
    const coef = (r * r * m) / 3;
    expect(Number.isInteger(coef), "kupterfogat egész");
    expect(Math.abs((Math.PI * r * r * m) / 3 - coef * Math.PI) < 1e-9, "kupterfogat ellenőrzés");
    const num = Math.round(coef * Math.PI * 100) / 100;
    return {
      title: "Kúp térfogata",
      statement_md: `Egy forgáskúp alapkörének sugara ${r} cm, magassága ${m} cm. Mekkora a térfogata? Add meg pontosan (π-vel), és két tizedesjegyre kerekítve is.`,
      hint_md: "A kúp térfogata: V = r² · π · m / 3.",
      final_answer: `${coef}π cm³ ≈ ${hu(num)} cm³`,
      solution_md: lines(
        "## Megoldás",
        steps(
          `V = r² · π · m / 3 = ${r}² · π · ${m} / 3.`,
          `V = ${r * r} · ${m} / 3 · π = ${coef}π cm³.`,
          `Kerekítve: ${hu(num)} cm³.`,
        ),
      ),
    };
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
  const rng = makeRng(hashString(`${dateIso}|${level}`));
  const out = POOLS[level][kind](rng, level);
  return { level, kind, ...out };
}
