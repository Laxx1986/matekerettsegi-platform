import Link from "next/link";
import { SiteHeader } from "@/components/site-header";
import { SiteFooter } from "@/components/site-footer";
import { ExamSimulation } from "@/components/exam-simulation";
export default async function ExamPage({params}:{params:Promise<{id:string}>}){const {id}=await params;return <div className="shell"><SiteHeader/><main className="container" style={{maxWidth:980,paddingTop:36,paddingBottom:44}}><Link href="/vizsgak" className="small" style={{color:"var(--brand)",fontWeight:700}}>← Vissza a vizsgafeladatsorokhoz</Link><div style={{marginTop:18}}><ExamSimulation paperId={id}/></div></main><SiteFooter/></div>}
