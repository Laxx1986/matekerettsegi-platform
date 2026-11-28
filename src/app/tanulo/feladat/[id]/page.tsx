import { SiteHeader } from "@/components/site-header";
import { SiteFooter } from "@/components/site-footer";
import { StudentTaskSolve } from "@/components/student-task-solve";
import Link from "next/link";
export default async function StudentTaskPage({params,searchParams}:{params:Promise<{id:string}>;searchParams:Promise<{assignment?:string}>}){const {id}=await params;const search=await searchParams;return<div className="shell"><SiteHeader/><main className="container" style={{maxWidth:850,paddingTop:36,paddingBottom:40}}><Link href="/feladataim" className="small" style={{color:"var(--brand)",fontWeight:700}}>← Vissza a kiosztott feladatokhoz</Link><div style={{marginTop:20}}><StudentTaskSolve taskId={id} assignmentId={search.assignment??null}/></div></main><SiteFooter/></div>}
