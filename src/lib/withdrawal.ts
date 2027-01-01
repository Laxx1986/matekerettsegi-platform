// Elállás: az első vásárlás után 14 napig. Ugyanannak a csomagnak a megújítása nem nyit új határidőt.
const DAY = 86_400_000;

const budapestDate = (value: Date) => new Intl.DateTimeFormat("en-CA", { timeZone: "Europe/Budapest" }).format(value);

/** Húsvétvasárnap (UTC éjfél) a Gergely-naptár szerint. */
function easterSunday(year: number) {
  const a = year % 19, b = Math.floor(year / 100), c = year % 100;
  const h = (19 * a + b - Math.floor(b / 4) - Math.floor((b - Math.floor((b + 8) / 25) + 1) / 3) + 15) % 30;
  const l = (32 + 2 * (b % 4) + 2 * Math.floor(c / 4) - h - (c % 4)) % 7;
  const m = Math.floor((a + 11 * h + 22 * l) / 451);
  return Date.UTC(year, Math.floor((h + l - 7 * m + 114) / 31) - 1, ((h + l - 7 * m + 114) % 31) + 1);
}

function isWorkdayOff(day: number) {
  const date = new Date(day);
  if (date.getUTCDay() === 0 || date.getUTCDay() === 6) return true;
  const fixed = ["01-01", "03-15", "05-01", "08-20", "10-23", "11-01", "12-25", "12-26"];
  if (fixed.includes(date.toISOString().slice(5, 10))) return true;
  const offset = Math.round((day - easterSunday(date.getUTCFullYear())) / DAY);
  return offset === -2 || offset === 1 || offset === 50;
}

/** A határidő utolsó napja (YYYY-MM-DD). Ha munkaszüneti napra esik, a következő munkanap. */
export function withdrawalDeadline(paidAt: string | Date): string {
  let day = Date.parse(`${budapestDate(new Date(paidAt))}T00:00:00Z`) + 14 * DAY;
  while (isWorkdayOff(day)) day += DAY;
  return new Date(day).toISOString().slice(0, 10);
}

export type Payment = { id: string; plan_code: string | null; amount_huf: number; paid_at: string };

/** Azok a vásárlások, amelyektől most az oldalon el lehet állni: csomagonként csak a legelső, határidőn belül. */
export function openWithdrawals(payments: Payment[], now = new Date()) {
  const seen = new Set<string>();
  const today = budapestDate(now);
  return [...payments]
    .sort((a, b) => Date.parse(a.paid_at) - Date.parse(b.paid_at))
    .filter(payment => {
      const key = payment.plan_code ?? "";
      if (seen.has(key)) return false;
      seen.add(key);
      return true;
    })
    .map(payment => ({ ...payment, deadline: withdrawalDeadline(payment.paid_at) }))
    .filter(payment => today <= payment.deadline);
}
