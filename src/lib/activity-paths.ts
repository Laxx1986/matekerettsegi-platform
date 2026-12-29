// Ami "megnyitott anyagnak" számít a tagi aktivitásban.
const ID = "[0-9a-f-]{8,40}";
export const MATERIAL_PATHS: [RegExp, string][] = [
  [new RegExp(`^/feladatok/${ID}$`), "Feladat"],
  [new RegExp(`^/vizsgak/${ID}$`), "Feladatsor"],
  [/^\/szobeli\/[a-z0-9-]{1,80}$/, "Szóbeli tétel"],
  [/^\/temakorok\/[a-z0-9-]{1,80}$/, "Témakör"],
  [/^\/napi-feladvany$/, "Napi feladvány"]
];
export const materialKind = (path: string) => MATERIAL_PATHS.find(([pattern]) => pattern.test(path))?.[1] ?? null;
