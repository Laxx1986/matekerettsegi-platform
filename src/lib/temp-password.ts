import { randomInt } from "node:crypto";

// Félreolvasható karakterek (0/O, 1/l/I) nélkül, mert levélből gépelik be.
const SETS = ["abcdefghijkmnpqrstuvwxyz", "ABCDEFGHJKLMNPQRSTUVWXYZ", "23456789"];

export function temporaryPassword(length = 12) {
  const all = SETS.join("");
  const chars = SETS.map(set => set[randomInt(set.length)]);
  while (chars.length < length) chars.push(all[randomInt(all.length)]);
  for (let i = chars.length - 1; i > 0; i--) {
    const j = randomInt(i + 1);
    [chars[i], chars[j]] = [chars[j], chars[i]];
  }
  return chars.join("");
}
