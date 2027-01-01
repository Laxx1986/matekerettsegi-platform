import { lowestLabel } from "@/lib/price-history";

const forint = (amount: number) => `${amount.toLocaleString("hu-HU")} Ft`;
const day = (value: string) => new Intl.DateTimeFormat("hu-HU", { timeZone: "Europe/Budapest", dateStyle: "long" }).format(new Date(value));

type Props = { amount: number; regular: number | null; lowest: number; promoEndsAt: string | null; className: string };

/** Ár, futó akciónál áthúzott normál árral, és mindig a 30 napos legalacsonyabb árral. */
export function PriceTag({ amount, regular, lowest, promoEndsAt, className }: Props) {
  return (
    <div>
      {regular !== null && <div style={{ fontSize: 15, opacity: 0.8 }}><s>{forint(regular)}</s> helyett most</div>}
      <div className={className}>{forint(amount)}</div>
      {promoEndsAt && <div style={{ fontSize: 14, marginTop: 6, fontWeight: 700 }}>Az akció utolsó napja: {day(promoEndsAt)}</div>}
      <div style={{ fontSize: 12.5, marginTop: 6, opacity: 0.75 }}>{lowestLabel()}: {forint(lowest)}</div>
    </div>
  );
}
