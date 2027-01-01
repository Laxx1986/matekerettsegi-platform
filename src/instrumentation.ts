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

  const { runSubscriberMails } = await import("@/lib/server/subscriber-mail");
  const subscribers = () => runSubscriberMails()
    .then(count => { if (count) console.log(`Előfizetői levelek: ${count} elküldve.`); })
    .catch(error => console.error("Előfizetői levelek:", error instanceof Error ? error.message : error));
  setTimeout(subscribers, Math.min(every, 90_000)).unref();
  setInterval(subscribers, every).unref();

  // Lejárt megőrzési idejű adatok törlése: induláskor, majd 12 óránként.
  const { runRetention } = await import("@/lib/server/retention-run");
  const clean = () => runRetention()
    .then(done => { if (done.subscribers || done.accounts) console.log(`Adattörlés: ${done.subscribers} feliratkozó, ${done.accounts} fiók.`); })
    .catch(error => console.error("Adattörlés:", error instanceof Error ? error.message : error));
  setTimeout(clean, 5 * 60_000).unref();
  setInterval(clean, 12 * 3_600_000).unref();
}
