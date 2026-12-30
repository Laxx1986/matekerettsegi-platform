// Az ingyenes anyagot kérő szülők feliratkozása (hirdetés B ág). A szint a forrás mezőben marad meg,
// ebből dől majd el, melyik levélsorozatot kapja.
// Felvételihez még nincs ingyenes anyag, ezért az nem választható.
export const LEAD_LEVELS = [
  { id: "kozep", label: "Középszintű érettségi" },
  { id: "emelt", label: "Emelt szintű érettségi" }
] as const;

export type LeadLevel = (typeof LEAD_LEVELS)[number]["id"];

export const LEAD_CONSENT =
  "Kérem az ingyenes anyagot, és hozzájárulok, hogy az EduUp e-mailben küldje, majd a felkészülésről és az előfizetésről írjon nekem. Elmúltam 18 éves. Bármikor leiratkozhatok.";

// A név levélbe kerül, ezért csak betű, szóköz, kötőjel és aposztróf lehet benne (link nem csempészhető be).
function parseName(value: unknown) {
  const name = typeof value === "string" ? value.trim().replace(/\s+/g, " ") : "";
  return name.length <= 50 && /^\p{L}[\p{L}\p{M} '’-]*$/u.test(name) ? name : "";
}

export function parseLead(body: unknown): { email: string; level: LeadLevel; lastName: string; firstName: string } | string {
  const data = (body ?? {}) as { email?: unknown; level?: unknown; consent?: unknown; lastName?: unknown; firstName?: unknown };
  const email = typeof data.email === "string" ? data.email.trim().toLowerCase() : "";
  if (email.length > 200 || !/^[^\s@]+@[^\s@]+\.[a-z]{2,}$/.test(email)) return "Adj meg egy működő e-mail címet.";
  const level = LEAD_LEVELS.find(item => item.id === data.level)?.id;
  if (!level) return "Válaszd ki, mire készül a gyereked.";
  const lastName = parseName(data.lastName);
  if (!lastName) return "Add meg a vezetékneved.";
  const firstName = parseName(data.firstName);
  if (!firstName) return "Add meg a keresztneved.";
  if (data.consent !== true) return "A küldéshez szükség van a hozzájárulásodra.";
  return { email, level, lastName, firstName };
}
