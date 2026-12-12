import type { ReactNode } from "react";

// Egyszerű, biztonságos megjelenítő a megoldókulcs szövegéhez (solution_md).
// Támogatott: "## Cím" sorok, "1. lépés" számozott listák, "- " felsorolás, **félkövér**.
// HTML-t nem értelmez, a React minden szöveget escape-el.

function inline(text: string): ReactNode[] {
  return text.split(/(\*\*[^*]+\*\*)/g).filter(Boolean).map((part, i) =>
    part.startsWith("**") && part.endsWith("**")
      ? <strong key={i}>{part.slice(2, -2)}</strong>
      : <span key={i}>{part}</span>
  );
}

type Block =
  | { kind: "h"; text: string }
  | { kind: "ol"; items: string[] }
  | { kind: "ul"; items: string[] }
  | { kind: "p"; text: string };

function parse(md: string): Block[] {
  const blocks: Block[] = [];
  for (const raw of md.replace(/\r\n/g, "\n").split("\n")) {
    const line = raw.trim();
    if (!line) continue;
    const last = blocks[blocks.length - 1];
    if (line.startsWith("## ") || line.startsWith("### ")) {
      blocks.push({ kind: "h", text: line.replace(/^#+\s*/, "") });
    } else if (/^\d+[.)]\s+/.test(line)) {
      const item = line.replace(/^\d+[.)]\s+/, "");
      if (last && last.kind === "ol") last.items.push(item); else blocks.push({ kind: "ol", items: [item] });
    } else if (/^[-•]\s+/.test(line)) {
      const item = line.replace(/^[-•]\s+/, "");
      if (last && last.kind === "ul") last.items.push(item); else blocks.push({ kind: "ul", items: [item] });
    } else {
      blocks.push({ kind: "p", text: line });
    }
  }
  return blocks;
}

export function SolutionView({ markdown, open = false, title = "Megoldás lépésről lépésre" }: { markdown: string; open?: boolean; title?: string }) {
  const blocks = parse(markdown);
  if (!blocks.length) return null;
  return (
    <details className="solution-view" open={open} style={{ marginTop: 12, border: "1px solid var(--line)", borderRadius: 12, padding: "10px 14px", background: "rgba(120,140,190,.08)" }}>
      <summary style={{ cursor: "pointer", fontWeight: 800 }}>{title}</summary>
      <div className="prose" style={{ marginTop: 10, fontSize: 15 }}>
        {blocks.map((b, i) => {
          if (b.kind === "h") return <h4 key={i} style={{ margin: "16px 0 6px", fontSize: 13, fontWeight: 800, letterSpacing: ".04em", textTransform: "uppercase", color: "var(--brand)" }}>{inline(b.text)}</h4>;
          if (b.kind === "ol") return <ol key={i} style={{ margin: "0 0 10px", paddingLeft: 24, listStyle: "decimal" }}>{b.items.map((it, j) => <li key={j} style={{ marginBottom: 4, display: "list-item" }}>{inline(it)}</li>)}</ol>;
          if (b.kind === "ul") return <ul key={i} style={{ margin: "0 0 10px", paddingLeft: 24, listStyle: "disc" }}>{b.items.map((it, j) => <li key={j} style={{ marginBottom: 4, display: "list-item" }}>{inline(it)}</li>)}</ul>;
          return <p key={i}>{inline(b.text)}</p>;
        })}
      </div>
    </details>
  );
}
