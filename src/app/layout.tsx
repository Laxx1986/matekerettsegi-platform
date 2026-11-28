import type { Metadata } from "next";
import "./globals.css";

export const metadata: Metadata = {
  title: "MatekÉrettségi – Interaktív felkészülés",
  description: "Közép- és emelt szintű matematikaérettségi gyakorlóplatform."
};

export default function RootLayout({ children }: Readonly<{ children: React.ReactNode }>) {
  return <html lang="hu"><body>{children}</body></html>;
}
