const ICONS: Record<string, string> = {
  alapmuveletek: "+",
  tortek: "½",
  algebra: "∑",
  szoveges_feladatok: "✎",
  aranyossag: "∝",
  egyenletek: "=",
  szazalek: "%",
  fuggvenyek: "ƒ",
  geometria: "△",
  geometriai_alapok: "∠",
  mertekegysegek: "㎏",
  kombinatorika: "!",
  diagramok: "▥",
  statisztika: "◷",
  sorozatok: "↗",
  logika: "∩",
  logikai_gondolkodas: "?",
  analizis: "∫"
};

export function topicIcon(slug: string) {
  return ICONS[slug] ?? "∑";
}
