/** Az admin szerkesztőből érkező mezők ellenőrzése. */
export function parseLeadMailInput(body: unknown) {
  const data = (body ?? {}) as Record<string, unknown>;
  const text = (value: unknown, max: number) => (typeof value === "string" ? value.slice(0, max) : "");
  const delay = Number(data.delay_days);
  return {
    subject: text(data.subject, 200).trim(),
    preview_text: text(data.preview_text, 200).trim(),
    body_md: text(data.body_md, 20_000),
    delay_days: Number.isInteger(delay) && delay >= 0 && delay <= 365 ? delay : null,
    active: data.active === true
  };
}
