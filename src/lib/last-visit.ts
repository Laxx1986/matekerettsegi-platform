"use client";

import { createClient } from "@/lib/supabase/client";

let cached: Promise<string | null> | null = null;

/**
 * Rögzíti a belépést, és visszaadja az előző belépés idejét (ISO), első belépésnél null.
 * Egy oldalbetöltésen belül egyszer fut le, a többi hívás ugyanazt az értéket kapja.
 */
export function getPreviousVisit(): Promise<string | null> {
  if (!cached) {
    cached = (async () => {
      try {
        const supabase = createClient();
        const { data: { session } } = await supabase.auth.getSession();
        if (!session) return null;
        const { data, error } = await supabase.rpc("touch_visit");
        if (error) return null;
        return typeof data === "string" ? data : null;
      } catch {
        return null;
      }
    })();
  }
  return cached;
}
