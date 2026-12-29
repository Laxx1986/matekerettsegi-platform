// A dashboard és a CRM tiszta számításai. Minden nap és óra budapesti idő szerint értendő.
const dayFormat = new Intl.DateTimeFormat("en-CA", { timeZone: "Europe/Budapest" });
const hourFormat = new Intl.DateTimeFormat("en-GB", { timeZone: "Europe/Budapest", hour: "2-digit", hourCycle: "h23" });

export const budapestDay = (value: string | Date) => dayFormat.format(new Date(value));
export const budapestHour = (value: string | Date) => Number(hourFormat.format(new Date(value)));
/** 0 = hétfő */
export const weekdayOfDay = (day: string) => (new Date(`${day}T12:00:00Z`).getUTCDay() + 6) % 7;

export function dayRange(from: string, to: string) {
  const days: string[] = [];
  for (let t = Date.parse(`${from}T12:00:00Z`); t <= Date.parse(`${to}T12:00:00Z`) && days.length < 400; t += 86_400_000) {
    days.push(new Date(t).toISOString().slice(0, 10));
  }
  return days;
}

export type SubscriptionRow = { status: string; current_period_end: string | null; cancel_at_period_end: boolean | null; stripe_subscription_id: string | null };
export type CustomerState = "active" | "cancelling" | "canceled" | "expired" | "past_due" | "waiting";

export const STATE_LABELS: Record<CustomerState, string> = {
  active: "Fizetve / aktív",
  cancelling: "Lemondta, az időszak végéig aktív",
  canceled: "Lemondva",
  expired: "Lejárt",
  past_due: "Sikertelen fizetés",
  waiting: "Fizetésre vár"
};

export function customerState(row: SubscriptionRow, now = new Date()): CustomerState {
  if (row.status === "canceled") return "canceled";
  if (row.status === "past_due") return "past_due";
  if (row.status !== "active" && row.status !== "trialing") return "waiting";
  if (row.current_period_end && new Date(row.current_period_end) <= now) return "expired";
  return row.cancel_at_period_end ? "cancelling" : "active";
}

export type MinuteRow = { user_id: string; minute: string; device: string };

export function summarizeActivity(rows: MinuteRow[], days: string[]) {
  const byHour = Array<number>(24).fill(0);
  const byWeekday = Array<number>(7).fill(0);
  const visitorsByDay = new Map(days.map(day => [day, new Set<string>()]));
  const perUser = new Map<string, number[]>();
  const mobile = new Set<string>();
  const desktop = new Set<string>();
  for (const row of rows) {
    const day = budapestDay(row.minute);
    const set = visitorsByDay.get(day);
    if (!set) continue;
    set.add(row.user_id);
    byHour[budapestHour(row.minute)] += 1;
    byWeekday[weekdayOfDay(day)] += 1;
    (row.device === "mobile" ? mobile : desktop).add(row.user_id);
    const list = perUser.get(row.user_id) ?? [];
    list.push(Date.parse(row.minute));
    perUser.set(row.user_id, list);
  }
  // Látogatás: egymást követő percek, legfeljebb 30 perc szünettel.
  const users = [...perUser].map(([userId, times]) => {
    times.sort((a, b) => a - b);
    const visits = times.filter((time, i) => i === 0 || time - times[i - 1] > 30 * 60_000).length;
    return { userId, minutes: times.length, visits, lastSeen: new Date(times[times.length - 1]).toISOString() };
  }).sort((a, b) => b.minutes - a.minutes);
  const totalMinutes = users.reduce((sum, user) => sum + user.minutes, 0);
  const totalVisits = users.reduce((sum, user) => sum + user.visits, 0);
  const peak = Math.max(...byHour);
  return {
    visitors: users.length,
    mobileVisitors: mobile.size,
    desktopVisitors: desktop.size,
    totalMinutes,
    averageVisitMinutes: totalVisits ? Math.round(totalMinutes / totalVisits) : 0,
    peakHour: peak ? byHour.indexOf(peak) : null,
    byHour,
    byWeekday,
    visitorsByDay: days.map(day => ({ day, count: visitorsByDay.get(day)!.size })),
    users
  };
}
