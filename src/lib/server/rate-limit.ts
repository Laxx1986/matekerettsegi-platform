const hits = new Map<string, number[]>();

// Memóriában számol: egy folyamat fut, újraindításkor nullázódik.
export function allowRequest(key: string, max: number, windowMs: number, now = Date.now()) {
  const recent = (hits.get(key) ?? []).filter(time => now - time < windowMs);
  const allowed = recent.length < max;
  if (allowed) recent.push(now);
  if (hits.size > 5000) hits.clear();
  hits.set(key, recent);
  return allowed;
}

// Az Apache a valódi címet a lista végére fűzi, az előtte lévőket a kliens is írhatja.
export function clientIp(request: Request) {
  return request.headers.get("x-forwarded-for")?.split(",").pop()?.trim() || "ismeretlen";
}
