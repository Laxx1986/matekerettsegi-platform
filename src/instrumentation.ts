// A szerver indulásakor elindul a levélsorozat időzítője. Egy folyamat fut, ezért külön cron nem kell.
export async function register() {
  if (process.env.NEXT_RUNTIME !== "nodejs") return;
  const { runLeadSequence } = await import("@/lib/server/lead-sequence");
  const tick = () => runLeadSequence()
    .then(count => { if (count) console.log(`Levélsorozat: ${count} levél elküldve.`); })
    .catch(error => console.error("Levélsorozat:", error instanceof Error ? error.message : error));
  const every = Number(process.env.LEAD_SEQUENCE_INTERVAL_MS) || 10 * 60_000;
  setTimeout(tick, Math.min(every, 60_000)).unref();
  setInterval(tick, every).unref();
}
