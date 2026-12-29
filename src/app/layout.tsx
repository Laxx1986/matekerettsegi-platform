import type { Metadata } from "next";
import "./globals.css";
import { CookieConsent } from "@/components/cookie-consent";
import { ActivityTracker } from "@/components/activity-tracker";

function appUrl() {
  try { return new URL(process.env.NEXT_PUBLIC_APP_URL ?? "http://localhost:3000"); }
  catch { return new URL("http://localhost:3000"); }
}

export const metadata: Metadata = {
  metadataBase: appUrl(),
  title: "EduUp | Online tanulási platform",
  description: "Interaktív matematika felkészülés a 8. osztályos központi felvételire, valamint a közép- és emelt szintű érettségire. Gyakorlás témakörök szerint és vizsgaszimuláció."
};

export default function RootLayout({ children }: Readonly<{ children: React.ReactNode }>) {
  return <html lang="hu"><body>{children}<CookieConsent /><ActivityTracker /></body></html>;
}
