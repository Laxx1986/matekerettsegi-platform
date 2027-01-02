"use client";

import { useState } from "react";
import { DEFAULT_UNLOCK, type UnlockPlan } from "@/lib/unlock";

const FIELDS = [
  ["day1_sets", "Induláskor nyitott feladatsor"],
  ["day8_sets", "8. naptól még ennyi sor"],
  ["weekly_sets", "15. naptól hetente még"],
  ["day1_percent", "Többi feladat 1-7. nap (%)"],
  ["day8_percent", "Többi feladat 8-14. nap (%)"]
] as const;

/** Megnyitási ütem egy árhoz. A módosítás a már megvett hozzáférést nem változtatja meg. */
export function UnlockEditor({ plan, save }: { plan: UnlockPlan | null; save: (plan: UnlockPlan | null) => Promise<void> }) {
  const [open, setOpen] = useState(false);
  const [on, setOn] = useState(!!plan);
  const [values, setValues] = useState<UnlockPlan>(plan ?? DEFAULT_UNLOCK);
  const [busy, setBusy] = useState(false);
  const [message, setMessage] = useState("");

  async function submit() {
    setBusy(true);
    setMessage("");
    try { await save(on ? values : null); setOpen(false); }
    catch (error) { setMessage(error instanceof Error ? error.message : "Nem sikerült menteni."); }
    finally { setBusy(false); }
  }

  const row = { display: "flex", gap: 8, alignItems: "center" } as const;
  if (!open) {
    return (
      <button type="button" className="btn btn-outline" style={{ marginTop: 8 }} onClick={() => setOpen(true)}>
        Megnyitás: {plan ? `${plan.day1_sets} / +${plan.day8_sets} / heti ${plan.weekly_sets}` : "minden azonnal"}
      </button>
    );
  }
  return (
    <div style={{ marginTop: 10, display: "grid", gap: 8 }}>
      <label className="small" style={row}><input type="checkbox" checked={on} onChange={e => setOn(e.target.checked)} /> Fokozatos megnyitás</label>
      {on && (
        <>
          <label className="small" style={row}><input type="checkbox" checked={values.lock_tasks} onChange={e => setValues({ ...values, lock_tasks: e.target.checked })} /> A zárt sorok feladatai a témakörök között is zárva</label>
          {FIELDS.filter(([key]) => !values.lock_tasks || !key.endsWith("percent")).map(([key, label]) => (
            <label key={key} className="small" style={row}>
              <input className="field" type="number" min={0} max={100} step={1} style={{ width: 90 }} value={values[key]} onChange={e => setValues({ ...values, [key]: Number(e.target.value) })} /> {label}
            </label>
          ))}
        </>
      )}
      <div style={{ display: "flex", gap: 8 }}>
        <button type="button" className="btn btn-primary" disabled={busy} onClick={submit}>Mentés</button>
        <button type="button" className="btn btn-outline" disabled={busy} onClick={() => setOpen(false)}>Mégse</button>
      </div>
      {message && <div className="callout" role="alert">{message}</div>}
    </div>
  );
}
