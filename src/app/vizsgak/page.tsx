"use client";
import { useEffect, useState } from "react";
import Link from "next/link";
import { SiteHeader } from "@/components/site-header";
import { SiteFooter } from "@/components/site-footer";
import { createClient } from "@/lib/supabase/client";

type Paper = { id:string; year:number; session:string; exam_type:"erettsegi"|"kozepiskolai_felveteli"; level:"kozep"|"emelt"|null; title:string };
export default function ExamListPage(){
 const [papers,setPapers]=useState<Paper[]>([]); const [loading,setLoading]=useState(true); const [error,setError]=useState("");
 useEffect(()=>{async function load(){const sb=createClient();const {data,error}=await sb.from("exam_papers").select("id,year,session,exam_type,level,title").eq("status","published").order("year",{ascending:false});if(error)throw error;setPapers((data??[]) as Paper[]);setLoading(false)}load().catch(e=>{setError(e instanceof Error?e.message:"A feladatsorok nem tölthetők be.");setLoading(false)})},[]);
 return <div className="shell"><SiteHeader/><main className="container" style={{paddingTop:38,paddingBottom:48}}><div className="eyebrow">Vizsgaszimuláció</div><h1 style={{fontSize:36}}>Feladatsorok</h1><p className="lead" style={{maxWidth:760}}>Gyakorolj teljes vizsgaszimulációval, a megfelelő időkeret mellett.</p>
 <div className="grid grid-2" style={{margin:"22px 0"}}><div className="card"><div className="stat-label">Középszint</div><div className="stat-value">180 perc</div><div className="stat-note">I. rész: 45 perc · II. rész: 135 perc</div></div><div className="card"><div className="stat-label">Emelt szint</div><div className="stat-value">240 perc</div><div className="stat-note">A teljes idő szabadon osztható a feladatok között</div></div></div>
 {loading?<div className="card muted">Publikált feladatsorok betöltése…</div>:error?<div className="callout">{error}</div>:papers.length===0?<div className="card"><h3>Még nincs publikált érettségi feladatsor</h3><p className="muted">Amint az adminfelületen publikálásra kerül egy feladatsor, itt elindíthatod a vizsgaszimulációt.</p><Link className="btn btn-outline" href="/feladatok" style={{marginTop:12}}>Gyakorlás feladatbankból →</Link></div>:<div className="task-list">{papers.map(p=><Link className="task-row" href={`/vizsgak/${p.id}`} key={p.id}><div><div className="task-title">{p.title}</div><div className="task-meta"><span>{p.year}</span><span>·</span><span>{p.session==="egyeb"?"Minta":p.session}</span><span>·</span><span>{p.exam_type==="kozepiskolai_felveteli"?"Központi felvételi":p.level==="kozep"?"Középszint":"Emelt szint"}</span><span>·</span><span>{p.exam_type==="kozepiskolai_felveteli"?"45 perc":p.level==="kozep"?"180 perc":"240 perc"}</span></div></div><span className="pill">Vizsga indítása →</span></Link>)}</div>}
 </main><SiteFooter/></div>
}
