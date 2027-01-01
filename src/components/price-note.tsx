/** Az adminban az árhoz írt megjegyzés. A fontosnak jelölt figyelemfelkeltő dobozt kap. */
export function PriceNote({ note, important }: { note: string | null; important: boolean }) {
  if (!note) return null;
  if (!important) return <span className="price-note">{note}</span>;
  return (
    <span className="price-note price-note-important">
      <span aria-hidden="true" className="price-note-mark">!</span>
      <span><span className="sr-only">Fontos: </span>{note}</span>
    </span>
  );
}
