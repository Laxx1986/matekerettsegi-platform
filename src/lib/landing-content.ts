export type LandingField = { key: string; label: string; value: string; multiline?: boolean; removable?: boolean };
export type LandingGroup = { title: string; hint?: string; fields: LandingField[] };
export type LandingContent = Record<string, string>;

const line = (key: string, label: string, value: string): LandingField => ({ key, label, value });
const text = (key: string, label: string, value: string): LandingField => ({ key, label, value, multiline: true });
const list = (key: string, label: string, items: string[]): LandingField => ({ key, label, value: items.join("\n"), multiline: true });

const situations = [
  ["„Jól megy.”", "Csak azt nem tudni, melyik témakör megy tényleg, és melyiknél bizonytalan még."],
  ["„Majd hétvégén gyakorlok.”", "A hétvége aztán elrepül, és a matek megint a végére marad."],
  ["„Nem tudom, hol rontottam el.”", "Ha a hibát senki nem nézi meg vele időben, legközelebb ugyanúgy csinálja."],
  ["„Segítenél benne?”", "Szívesen segítenél, csak a logaritmust te is rég láttad utoljára."]
];

const features = [
  ["Témakörök szerint", "Ami még nem megy, azt külön is gyakorolhatja."],
  ["Teljes feladatsorok", "Vizsgaszimuláció időre, hogy a vizsgahelyzet se érje váratlanul."],
  ["Azonnali javítás", "Beküldi a választ, és rögtön látja, jó lett-e."],
  ["Megoldás lépésről lépésre", "Ha elrontotta, végignézheti, hogyan kellett volna."],
  ["Napi feladvány", "Minden nap egy új, arra az estére is, amikor csak tíz perce van."],
  ["Eredmények témakörönként", "Látszik a helyes válaszok aránya, ezt együtt is meg tudjátok nézni."]
];

const faq = [
  ["Akkor is megéri, ha gyengébb matekból?", "Témakörönként, a saját tempójában haladhat, és a beküldött válasz után megnézheti a megoldást. Tehát igen, nagyon sokat segíthet neki a felkészülésben és a feladatok megértésében."],
  ["Ki regisztráljon, ha még nincs 18 éves?", "Mindenképpen szülő regisztráljon, közösen a gyermekkel, hogy tudja a belépési adatokat."],
  ["Hivatalos vizsgafeladatok vannak benne?", "Nem, saját mintafeladatok. A feladatok és a megoldások mesterséges intelligencia segítségével készülnek, folyamatos ellenőrzés mellett. De ha valamelyikben hibát láttok, írjatok, és kijavítjuk."],
  ["Telefonon is működik?", "Igen, a böngészőben fut telefonon, tableten és számítógépen is, nem kell alkalmazást letölteni."],
  ["Megújul magától?", "Ami előfizetés, az megújul, ami egyszeri fizetés, az nem. Ezt minden csomagnál odaírjuk az ár alá. Az előfizetést a Csomagok menüpontban, az „Előfizetés kezelése” gombbal tudod lemondani, és a kifizetett időszak végéig használható marad."],
  ["Mi van, ha meggondoljuk magunkat?", "Csak mondd le az előfizetést. Az előfizetési időszak végéig még tudtok gyakorolni, de utána megszűnik és nem újul meg automatikusan. Az egyszeri fizetés nem újul meg, ott nincs mit lemondani. A vásárlástól számított 14 napon belül el is állhatsz, a részletek az ÁSZF-ben vannak."]
];
export const FAQ_SLOTS = 10;

export const LANDING_GROUPS: LandingGroup[] = [
  { title: "Nyitó rész", fields: [
    line("hero.kicker", "Felirat a cím fölött", "Szülőknek · felvételire és érettségire"),
    text("hero.title", "Főcím", "Könnyebb matekgyakorlás az új évben, neki is, neked is."),
    text("hero.lead", "Bevezető", "Feladatok témakörönként, teljes feladatsorok, azonnali javítás és lépésről lépésre megoldás, hogy januártól ő is lássa, mi megy már neki, és mivel érdemes még foglalkoznia."),
    line("cta", "A gombok felirata", "Elkezdjük a gyakorlást")
  ] },
  { title: "Melyiket hallottad már otthon?", fields: [
    line("situations.kicker", "Kis felirat", "Őszintén"),
    line("situations.title", "Cím", "Melyiket hallottad már otthon?"),
    ...situations.flatMap(([quote, body], i) => [
      line(`situations.${i}.quote`, `${i + 1}. mondat`, quote),
      text(`situations.${i}.text`, `${i + 1}. magyarázat`, body)
    ]),
    text("situations.after", "Záró szöveg", "Ha valamelyik ismerős volt: a gyakorláshoz feladat, megoldás és gyors visszajelzés kell. Ezt egy helyen megtaláljátok.")
  ] },
  { title: "Mi az EduUp?", fields: [
    line("about.kicker", "Kis felirat", "Mi az EduUp?"),
    line("about.title", "Cím", "Matekgyakorló oldal, ahol rögtön jön a visszajelzés."),
    text("about.text", "Szöveg", "Online tanulási platform a 8. osztályos központi felvételire, a középszintű és az emelt szintű matekérettségire. Kiválasztjátok a szintet, és a gyereked annyit gyakorol, amennyi ideje van: egy feladatot, egy témakört vagy egy egész feladatsort.")
  ] },
  { title: "Amit kaptok", fields: [
    line("features.kicker", "Kis felirat", "Amit kaptok"),
    line("features.title", "Cím", "Egy helyen minden, ami a gyakorláshoz kell."),
    ...features.flatMap(([name, body], i) => [
      line(`features.${i}.name`, `${i + 1}. pont címe`, name),
      text(`features.${i}.text`, `${i + 1}. pont szövege`, body)
    ])
  ] },
  { title: "Szülőknek", fields: [
    line("home.kicker", "Kis felirat", "Otthon"),
    line("home.title", "Cím", "Neked nem kell matektanárnak lenned."),
    text("home.text", "Szöveg", "Elég, ha néha leültök egymás mellé, és megnézitek az eredményeit. A feladatokat és a javítást mi adjuk."),
    list("home.gains", "Pontok (soronként egy)", ["Látja, mi megy már neki, és mi nem", "Akkor gyakorol, amikor neki belefér", "Nem kell megvárnia, hogy valaki kijavítsa", "Bármikor ránézhetsz, hol tart"])
  ] },
  { title: "Nektek való / nem nektek való", fields: [
    line("fit.title", "Bal oldali cím", "Nektek való, ha"),
    list("fit.items", "Bal oldali pontok (soronként egy)", ["a gyereked felvételire vagy matekérettségire készül", "azt szeretnéd, hogy rendszeresen, kisebb adagokban gyakoroljon", "jó, ha rögtön kiderül, hol akad el"]),
    line("notfit.title", "Jobb oldali cím", "Nem nektek való, ha"),
    list("notfit.items", "Jobb oldali pontok (soronként egy)", ["élő tanárt keresel, aki elmagyarázza neki az anyagot", "videós órákat vagy elméleti tananyagot vársz", "garantált jegyet szeretnél"])
  ] },
  { title: "Miért most?", fields: [
    line("now.kicker", "Kis felirat", "Miért most?"),
    line("now.title", "Cím", "Januárban még sok minden belefér."),
    text("now.text", "Szöveg", "Minél korábban kezdi, annál több ideje marad a nehezebb témakörökre. Érettségizőnek januárban még hónapjai vannak. Aki felvételire készül, annak már kevesebb az ideje, neki érdemes rögtön belevágni.")
  ] },
  { title: "Árak", fields: [
    line("prices.kicker", "Kis felirat", "Árak"),
    line("prices.title", "Cím", "Válasszátok ki a szintet."),
    text("prices.sub", "Alcím", "A választott szint minden feladata benne van, és annyit gyakorolhat, amennyit akar.")
  ] },
  { title: "Gyakori kérdések", hint: "Ha egy kérdés mezőjét kiüríted, az a kérdés nem jelenik meg. Az üres helyekre újat írhatsz.", fields: [
    line("faq.heading", "Cím", "Gyakori kérdések"),
    ...Array.from({ length: FAQ_SLOTS }, (_, i) => [
      { ...line(`faq.${i}.q`, `${i + 1}. kérdés`, faq[i]?.[0] ?? ""), removable: true },
      { ...text(`faq.${i}.a`, `${i + 1}. válasz`, faq[i]?.[1] ?? ""), removable: true }
    ]).flat()
  ] },
  { title: "Záró rész", fields: [
    line("closing.title", "Cím", "Válasszátok ki együtt a szintet, és kezdhet is gyakorolni.")
  ] }
];

const FIELDS = new Map(LANDING_GROUPS.flatMap(group => group.fields).map(field => [field.key, field]));
export const MAX_FIELD_LENGTH = 2000;

/** Csak az eredetitől eltérő, ismert mezőket tartja meg. */
export function cleanLandingOverrides(input: unknown): LandingContent {
  const result: LandingContent = {};
  if (!input || typeof input !== "object") return result;
  for (const [key, raw] of Object.entries(input as Record<string, unknown>)) {
    const field = FIELDS.get(key);
    if (!field || typeof raw !== "string") continue;
    const value = raw.replace(/\r\n/g, "\n").trim().slice(0, MAX_FIELD_LENGTH);
    if (value === field.value || (!value && !field.removable)) continue;
    result[key] = value;
  }
  return result;
}

export function landingContent(overrides: unknown): LandingContent {
  const defaults = Object.fromEntries([...FIELDS.values()].map(field => [field.key, field.value]));
  return { ...defaults, ...cleanLandingOverrides(overrides) };
}

export const lines = (value: string) => value.split("\n").map(item => item.trim()).filter(Boolean);

export const faqItems = (content: LandingContent) =>
  Array.from({ length: FAQ_SLOTS }, (_, i) => ({ q: content[`faq.${i}.q`], a: content[`faq.${i}.a`] })).filter(item => item.q && item.a);
