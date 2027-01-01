"use client";

import { useState, type ReactNode } from "react";

type Level = { code: string; name: string };

/** Szintválasztó gombsor. A kiválasztott szint árai jelennek meg alatta. */
export function LevelPicker({ levels, value, onChange }: { levels: Level[]; value: string; onChange: (code: string) => void }) {
  if (levels.length < 2) return null;
  return (
    <div className="level-picker" role="group" aria-label="Melyik szint érdekel?">
      {levels.map(level => (
        <button key={level.code} type="button" aria-pressed={level.code === value} onClick={() => onChange(level.code)}>{level.name}</button>
      ))}
    </div>
  );
}

/** Szerveren megrajzolt kártyák között vált. */
export function LevelTabs({ items, initial }: { items: (Level & { content: ReactNode })[]; initial: string }) {
  const [code, setCode] = useState(() => (items.find(item => item.code === initial) ?? items[0])?.code ?? "");
  return (
    <>
      <LevelPicker levels={items} value={code} onChange={setCode} />
      {items.find(item => item.code === code)?.content}
    </>
  );
}
