import type { Metadata } from "next";
import { LegalPage } from "@/components/legal-page";
import { LEGAL } from "@/lib/legal-config";

export const metadata: Metadata = { title: "Impresszum | Tudástér" };

export default function ImprintPage() {
  return (
    <LegalPage title="Impresszum">
      <h2>Szolgáltató adatai</h2>
      <p>Név: {LEGAL.companyName}</p>
      <p>Jogi forma: {LEGAL.legalForm}</p>
      <p>Székhely: {LEGAL.seat}</p>
      <p>Levelezési cím: {LEGAL.mailingAddress}</p>
      <p>Adószám: {LEGAL.taxNumber}</p>
      <p>Nyilvántartási szám: {LEGAL.registrationNumber}</p>
      <p>E-mail: {LEGAL.email}</p>
      <p>Telefon: {LEGAL.phone}</p>
      <p>Weboldal: {LEGAL.site}</p>
      <h2>Tárhelyszolgáltató</h2>
      <p>{LEGAL.hosting}</p>
      <h2>Fizetésközvetítő</h2>
      <p>A bankkártyás fizetést a Stripe (Stripe Payments Europe, Ltd.) kezeli.</p>
    </LegalPage>
  );
}
