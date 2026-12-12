"use client";

import Link from "next/link";
import { useEffect, useMemo, useState } from "react";
import { SiteHeader } from "@/components/site-header";
import { SiteFooter } from "@/components/site-footer";
import { SolutionView } from "@/components/solution-view";

type Option = { id: string; label: string };
type Task = { id: string; task_number: string; title: string; statement_md: string; statement_json: { options?: Option[] }; answer_type: string; max_points: number; source_page: number | null; answer_key: { expected_answer: Record<string,string|number>; solution_md: string|null; grading_config: Record<string,unknown> } | null };
type Paper = { id: string; title: string; year: number; session: string; exam_type: string; subject: string; status: string };
type Result = { correct: boolean | null; message: string; reveal: boolean };

export default function AdminExamPreviewPage() {
  const paperId = "70ec9d8a-c6a4-4921-b39f-4c9c0a6379bf";
  const [paper,setPaper]=useState<Paper|null>(null);
  const [tasks,setTasks]=useState<Task[]>([]);
  const [answers,setAnswers]=useState<Record<string,string>>({});
  const [results,setResults]=useState<Record<string,Result>>({});
  const [error,setError]=useState("");
  const [loading,setLoading]=useState(true);
  useEffect(()=>{fetch(`/api/admin/exam-preview?paperId=${paperId}`).then(async r=>{const j=await r.json();if(!r.ok)throw new Error(j.error||"A feladatsor nem tölthető be.");setPaper(j.paper);setTasks(j.tasks??[])}).catch(e=>setError(e.message)).finally(()=>setLoading(false));},[]);
  const totalPoints=useMemo(()=>tasks.reduce((s,t)=>s+Number(t.max_points||0),0),[tasks]);
  function check(task:Task){
    const key=task.answer_key?.expected_answer??{};const value=(answers[task.id]??"").trim();
    if(task.answer_type==="manual") {setResults(p=>({...p,[task.id]:{correct:null,message:"Kézi értékelést igényel. Admin teszt nézetben a mintamegoldást meg tudod nézni.",reveal:true}}));return;}
    let correct=false;
    if(task.answer_type==="numeric") {const n=Number(value.replace(",","."));const target=Number(key.value);const tol=Number(task.answer_key?.grading_config?.tolerance??0);correct=value!==""&&Number.isFinite(n)&&Number.isFinite(target)&&Math.abs(n-target)<=tol;}
    else if(task.answer_type==="multiple_choice") correct=value===String(key.correct_option_id??"");
    else if(task.answer_type==="text") correct=value.toLowerCase().replace(/\s/g,"")===String(key.value??"").toLowerCase().replace(/\s/g,"");
    else correct=false;
    setResults(p=>({...p,[task.id]:{correct,message:correct?"Helyes válasz!":"Nem egyezik a megadott válaszkulccsal.",reveal:!correct}}));
  }
  function reveal(task:Task){setResults(p=>({...p,[task.id]:{...(p[task.id]??{correct:null,message:"Admini megtekintés.",reveal:false}),reveal:true}}));}
  return <div className="shell"><SiteHeader/><main className="container" style={{paddingTop:32,paddingBottom:44}}>
    <div className="eyebrow">Admin · feladatsor próba</div><h1 style={{fontSize:34}}>Tanulói megoldás előnézete</h1>
    <p className="lead">Itt végigpróbálhatod a feladatokat, válaszokat adhatsz, és azonnal ellenőrizheted a válaszkulcsot. Ez csak admin preview; nem rögzít tanulói próbálkozást.</p>
    <div style={{marginTop:16}}><Link className="btn btn-outline" href="/admin">← Vissza az adminhoz</Link></div>
    {loading&&<div className="callout" style={{marginTop:20}}>Feladatsor betöltése…</div>}
    {error&&<div className="callout" style={{marginTop:20,background:"#fff1f0",color:"#a6322b"}}>{error}</div>}
    {paper&&<><section className="card" style={{marginTop:20}}><div className="row" style={{flexWrap:"wrap"}}><div><h2>{paper.title}</h2><p className="topic-desc" style={{marginTop:8}}>Piszkozat · {tasks.length} részfeladat · {totalPoints} pont · forrás- és kulcsellenőrző admin teszt</p></div><span className="pill">Admin-only</span></div></section>
    <div className="task-list" style={{marginTop:18}}>{tasks.map(task=>{const result=results[task.id];const options=task.statement_json?.options??[];return <section className="card" key={task.id} style={{marginBottom:14}}>
      <div className="row" style={{alignItems:"flex-start",flexWrap:"wrap"}}><div style={{flex:"1 1 280px"}}><div className="eyebrow">{task.task_number} · {task.max_points} pont{task.source_page?` · forrásoldal ${task.source_page}`:""}</div><h3 style={{marginTop:6}}>{task.title}</h3><p style={{whiteSpace:"pre-wrap",marginTop:10,lineHeight:1.65}}>{task.statement_md}</p></div><span className="pill">{task.answer_type==="manual"?"Kézi értékelés":task.answer_type==="multiple_choice"?"Feleletválasztós":task.answer_type==="numeric"?"Numerikus":"Szöveges"}</span></div>
      {task.answer_type==="multiple_choice"?<div className="field-wrap" style={{marginTop:14}}><label className="label">Válasz</label><div className="grid grid-2">{options.map(option=><label key={option.id} className="card" style={{display:"flex",gap:10,alignItems:"center",cursor:"pointer",padding:12}}><input type="radio" name={task.id} checked={answers[task.id]===option.id} onChange={()=>setAnswers(p=>({...p,[task.id]:option.id}))}/><span><strong>{option.id})</strong> {option.label}</span></label>)}</div></div>:task.answer_type==="manual"?<div className="callout" style={{marginTop:14}}>Ez a feladat rajzot, levezetést vagy szabály szerinti kézi értékelést igényel.</div>:<div className="field-wrap" style={{marginTop:14}}><label className="label">Válasz</label><input className="field" value={answers[task.id]??""} onChange={e=>setAnswers(p=>({...p,[task.id]:e.target.value}))} placeholder={task.answer_type==="numeric"?"Szám (tizedesvessző vagy pont)":"Koordináták például: 7;-2"}/></div>}
      <div className="row" style={{marginTop:14,flexWrap:"wrap"}}><button className="btn btn-primary" onClick={()=>check(task)}>Válasz ellenőrzése</button><button className="btn btn-outline" onClick={()=>reveal(task)}>Mintamegoldás megmutatása</button>{result&&<span className="pill" style={{background:result.correct===true?"#e8f7ed":result.correct===false?"#fff1f0":"#f2f2f2",color:result.correct===true?"#176b35":result.correct===false?"#a6322b":"#555"}}>{result.message}</span>}</div>
      {result?.reveal&&<div className="callout" style={{marginTop:14,whiteSpace:"pre-wrap"}}><strong>Válaszkulcs / mintamegoldás (admin):</strong><div style={{marginTop:8}}>{task.answer_type==="multiple_choice"?`Helyes opció: ${String(task.answer_key?.expected_answer?.correct_option_id??"nincs beállítva")}`:task.answer_type==="manual"?"Kézi értékelés; az útmutató szerinti rubricát nézd.":`Elvárt válasz: ${String(task.answer_key?.expected_answer?.value??"nincs beállítva")}`}</div>{task.answer_key?.solution_md&&<div style={{whiteSpace:"normal"}}><SolutionView markdown={task.answer_key.solution_md} open title="Megoldás (ahogy a diák látja)"/></div>}</div>}
    </section>})}</div></>}
  </main><SiteFooter/></div>;
}
