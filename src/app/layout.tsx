import type { Metadata } from "next";
import "./globals.css";

export const metadata: Metadata = {
  title: "Tudora | Online tanulási platform",
  description: "Interaktív matematika felkészülés a 8. osztályos központi felvételire, valamint a közép- és emelt szintű érettségire. Gyakorlás témakörök szerint és vizsgaszimuláció."
};

export default function RootLayout({ children }: Readonly<{ children: React.ReactNode }>) {
  return <html lang="hu"><body>{children}</body></html>;
}
