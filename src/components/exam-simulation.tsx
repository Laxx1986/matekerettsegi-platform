"use client";
import { useEffect, useMemo, useRef, useState } from "react";
import type { MouseEvent as ReactMouseEvent } from "react";
import Link from "next/link";
import { createClient } from "@/lib/supabase/client";

type Paper={id:string;year:number;session:string;exam_type:"erettsegi"|"kozepiskolai_felveteli";level:"kozep"|"emelt"|null;title:string};
type Option={id?:string;value?:string;label?:string;text?:string};
type Task={id:string;task_number:string;title:string;statement_md:string;statement_json:Record<string,unknown>;answer_type:string;max_points:number;status:string};
type TaskGroup={number:string;title:string;intro:string;tasks:Task[]};
type Score={taskNo:string;points:number;max:number;manual:boolean;correct:boolean|null;feedback:string};
type PlotPoint=[number,number];

const totalSeconds=(paper:Pick<Paper,"exam_type"|"level">)=>paper.exam_type==="kozepiskolai_felveteli"?45*60:paper.level==="emelt"?240*60:180*60;
function sortNo(a:string,b:string){const pa=a.match(/\d+/g)?.map(Number)??[999],pb=b.match(/\d+/g)?.map(Number)??[999];for(let i=0;i<Math.max(pa.length,pb.length);i++){const d=(pa[i]??0)-(pb[i]??0);if(d)return d;}return a.localeCompare(b,"hu")}
function middlePart(no:string){const n=Number(no.match(/^\s*(\d+)/)?.[1]??99);return n<=12?1:2;}
function clock(seconds:number){const s=Math.max(0,seconds);return String(Math.floor(s/3600)).padStart(2,"0")+":"+String(Math.floor((s%3600)/60)).padStart(2,"0")+":"+String(s%60).padStart(2,"0")}
function groupTasks(tasks:Task[]):TaskGroup[]{
 const map=new Map<string,Task[]>();
 for(const task of tasks){const n=task.task_number.split("/")[0];const arr=map.get(n)??[];arr.push(task);map.set(n,arr);}
 return Array.from(map.entries()).map(([number,items])=>({
   number,
   title:items[0]?.title??(number+". feladat"),
   intro:typeof items[0]?.statement_json?.group_intro==="string"?String(items[0].statement_json.group_intro):"",
   tasks:items.sort((a,b)=>sortNo(a.task_number,b.task_number))
 })).sort((a,b)=>Number(a.number)-Number(b.number));
}
function readPlotPoints(raw:string):PlotPoint[]{
 if(!raw)return [];
 return raw.split("|").map(part=>part.split(";").map(Number) as PlotPoint).filter(p=>p.length===2&&p.every(Number.isFinite));
}
export function ExamSimulation({paperId}:{paperId:string}){
 const [paper,setPaper]=useState<Paper|null>(null);const [tasks,setTasks]=useState<Task[]>([]);const [answers,setAnswers]=useState<Record<string,string>>({});const [started,setStarted]=useState(false);const [remaining,setRemaining]=useState(0);const [selected,setSelected]=useState(0);const [loading,setLoading]=useState(true);const [error,setError]=useState("");const [submitting,setSubmitting]=useState(false);const [finished,setFinished]=useState(false);const [scores,setScores]=useState<Score[]>([]);const [startAt,setStartAt]=useState<number|null>(null);const [phase2,setPhase2]=useState(false);const [restored,setRestored]=useState(false);const submitLock=useRef(false);const answersRef=useRef(answers);answersRef.current=answers;
 const groups=useMemo(()=>groupTasks(tasks),[tasks]);
 useEffect(()=>{async function load(){const sb=createClient();const {data:p,error:pe}=await sb.from("exam_papers").select("id,year,session,exam_type,level,title").eq("id",paperId).eq("status","published").maybeSingle();if(pe)throw pe;if(!p)throw new Error("A feladatsor nem található, vagy még nem publikált.");const {data:t,error:te}=await sb.from("tasks").select("id,task_number,title,statement_md,statement_json,answer_type,max_points,status").eq("paper_id",paperId).eq("status","published");if(te)throw te;const taskRows=((t??[]) as Task[]).sort((a,b)=>sortNo(a.task_number,b.task_number));setPaper(p as Paper);setTasks(taskRows);setRemaining(totalSeconds(p as Paper));const groupCount=new Set(taskRows.map(x=>x.task_number.split("/")[0])).size;try{const saved=localStorage.getItem("exam-session-v5-"+paperId);if(saved){const state=JSON.parse(saved) as {started?:boolean;startAt?:number|null;answers?:Record<string,string>;selected?:number;phase2?:boolean};if(state.started&&state.startAt){setStarted(true);setStartAt(state.startAt);setAnswers(state.answers??{});setSelected(Math.min(state.selected??0,Math.max(0,groupCount-1)));setPhase2(Boolean(state.phase2));setRemaining(Math.max(0,totalSeconds(p as Paper)-Math.floor((Date.now()-state.startAt)/1000)));}}}catch{}setRestored(true);setLoading(false)}load().catch(e=>{setError(e instanceof Error?e.message:"A feladatsor betöltése sikertelen.");setLoading(false)})},[paperId]);
 useEffect(()=>{if(!restored)return;try{if(started&&!finished&&startAt!==null)localStorage.setItem("exam-session-v5-"+paperId,JSON.stringify({started,startAt,answers,selected,phase2}));else if(finished)localStorage.removeItem("exam-session-v5-"+paperId);}catch{}},[restored,started,finished,startAt,answers,selected,phase2,paperId]);
 useEffect(()=>{if(!started||finished||startAt===null)return;const tick=()=>{const elapsed=Math.floor((Date.now()-startAt)/1000);const next=Math.max(0,totalSeconds(paper??{exam_type:"erettsegi",level:"kozep"})-elapsed);setRemaining(next);if(paper?.exam_type==="erettsegi"&&paper.level==="kozep"&&elapsed>=45*60)setPhase2(true);if(next===0)void submitExam(true)};tick();const timer=window.setInterval(tick,1000);return()=>window.clearInterval(timer)},[started,finished,startAt,paper?.level,paper?.exam_type]);
 const totalPoints=useMemo(()=>tasks.reduce((sum,t)=>sum+Number(t.max_points||0),0),[tasks]);
 const answered=tasks.filter(t=>{const mode=t.statement_json?.plot_mode;const shared=mode==="quadrilateral"?answers["__plot_quad"]:"";return (answers[t.id]??shared??"").trim().length>0;}).length;
 const currentGroup=groups[selected];
 const groupFirst=currentGroup?.tasks[0];
 const groupVisual=currentGroup?.tasks.find(t=>typeof t.statement_json?.visual_svg==="string");
 const visualSvg=groupVisual&&typeof groupVisual.statement_json.visual_svg==="string"?groupVisual.statement_json.visual_svg:null;
 const visualAlt=groupVisual&&typeof groupVisual.statement_json.visual_alt==="string"?String(groupVisual.statement_json.visual_alt):"A feladathoz tartozó ábra";
 const hasQuadrilateralPlot=Boolean(currentGroup?.tasks.some(t=>t.statement_json?.plot_mode==="quadrilateral"||t.statement_json?.plot_mode==="quadrilateral_reference"));
 const canEditQuadrilateral=Boolean(currentGroup?.tasks.some(t=>t.statement_json?.plot_mode==="quadrilateral"));
 const quadRaw=answers["__plot_quad"]??"";
 const quadPoints=readPlotPoints(quadRaw);
 const quadPolyline=quadPoints.map(([x,y])=>(310+44*x)+","+(270-44*y)).join(" ");
 const isEntrance=paper?.exam_type==="kozepiskolai_felveteli";
 const isMiddleExam=paper?.exam_type==="erettsegi"&&paper.level==="kozep";
 const part=currentGroup?middlePart(currentGroup.number):0;
 const locked=started&&isMiddleExam&&phase2&&part===1;
 async function submitExam(auto=false){if(submitLock.current||finished)return;submitLock.current=true;setSubmitting(true);setError("");try{const sb=createClient();const {data:{user}}=await sb.auth.getUser();if(!user)throw new Error("A beadáshoz be kell jelentkezned.");const list:Score[]=[];for(const t of tasks){const plotMode=t.statement_json?.plot_mode;const drawing=plotMode==="quadrilateral"?(answersRef.current["__plot_quad"]??""):"";const answer=(answersRef.current[t.id]??"").trim();if(!answer&&!drawing)continue;const payload:Record<string,unknown>=t.answer_type==="multiple_choice"?{option_id:answer}:{value:answer,...(drawing?{drawing}:{})};const {data,error}=await sb.rpc("submit_task_answer",{p_task_id:t.id,p_answer:payload});if(error)throw error;const r=data as {is_correct:boolean|null;requires_manual_review:boolean;awarded_points:number;max_points:number;feedback:string};list.push({taskNo:t.task_number,points:Number(r.awarded_points??0),max:Number(r.max_points??t.max_points),manual:Boolean(r.requires_manual_review),correct:r.is_correct,feedback:r.feedback??""});}setScores(list);setFinished(true);setStarted(false);setRemaining(0)}catch(e){setError(e instanceof Error?e.message:"A vizsga beadása sikertelen.")}finally{submitLock.current=false;setSubmitting(false)}}
 if(loading)return <div className="card muted">Feladatsor betöltése…</div>;if(error&&!paper)return <div className="card"><div className="callout">{error}</div><Link href="/vizsgak" className="btn btn-outline" style={{marginTop:12}}>Vissza</Link></div>;if(!paper)return null;
 if(finished){const earned=scores.reduce((s,r)=>s+r.points,0);const manual=scores.filter(s=>s.manual).length;return <div className="card"><div className="eyebrow">Vizsga lezárva</div><h1 style={{fontSize:34}}>Eredményed</h1><div className="grid grid-3" style={{margin:"18px 0"}}><div className="card"><div className="stat-label">Automatikusan elért pont</div><div className="stat-value">{earned} / {totalPoints||50}</div></div><div className="card"><div className="stat-label">Megválaszolt alpont</div><div className="stat-value">{answered} / {tasks.length}</div></div><div className="card"><div className="stat-label">Kézi ellenőrzés</div><div className="stat-value">{manual}</div></div></div><p className="muted">A kézi értékelésű feladatok pontjai ebben az automatikus összesítésben még nem szerepelnek. A beadott válaszok rögzültek a feladatpróbálkozások között.</p><div className="task-list" style={{marginTop:20}}>{scores.map((s,i)=><div className="task-row" key={s.taskNo+"-"+i}><div><div className="task-title">{s.taskNo}. feladat</div><div className="task-meta">{s.manual?"Kézi értékelés szükséges":s.correct?"Helyes válasz":"Nem helyes"}</div></div><span className="pill">{s.points} / {s.max} pont</span></div>)}</div><Link href="/vizsgak" className="btn btn-primary" style={{marginTop:18}}>Vissza a feladatsorokhoz</Link></div>}
 const entranceInstructions=typeof tasks[0]?.statement_json?.exam_instructions==="string"?String(tasks[0].statement_json.exam_instructions):"45 perc áll rendelkezésedre. A feladatsor 10 feladatból áll, összesen 50 pontot ér.";
 const scoreDistribution=[4,4,4,5,5,5,6,5,6,6];
 const plotClick=(event:ReactMouseEvent<SVGSVGElement>)=>{const bounds=event.currentTarget.getBoundingClientRect();const px=(event.clientX-bounds.left)/bounds.width*620;const py=(event.clientY-bounds.top)/bounds.height*440;const x=Math.round((px-310)/44);const y=Math.round((270-py)/44);if(x < -5 || x > 5 || y < -3 || y > 5)return;setAnswers(a=>{const points=readPlotPoints(a["__plot_quad"]??"");if(points.length>=4)return a;const next=points.concat([[x,y] as PlotPoint]);return {...a,__plot_quad:next.map(p=>p[0]+";"+p[1]).join("|")};});};
 return <div className="card"><div className="row" style={{flexWrap:"wrap",alignItems:"center"}}><div><div className="eyebrow">{isEntrance?"Központi felvételi":paper.level==="kozep"?"Középszint":"Emelt szint"} · {paper.year}</div><h1 style={{fontSize:28,margin:"6px 0"}}>{paper.title}</h1></div><span className="pill">{isEntrance?"45 perc":paper.level==="kozep"?"180 perc":"240 perc"}</span></div>
 {!started?<><div className="callout" style={{marginTop:16,whiteSpace:"pre-line"}}>{isEntrance?entranceInstructions:paper.level==="kozep"?"Középszint: a teljes írásbeli 180 perc. Az I. rész 45 perc után lezárul, ezután a II. részre 135 perc marad.":"Emelt szint: a teljes írásbeli 240 perc. Az időt szabadon oszthatod el a feladatok között."}</div>{isEntrance&&<div className="row" style={{gap:7,flexWrap:"wrap",marginTop:14}}>{scoreDistribution.map((p,i)=><span className="pill" key={i}>{i+1}. feladat · {p} pont</span>)}</div>}<p className="muted" style={{marginTop:14}}>A vizsga elindításával az időmérő megkezdődik. A feladatok az eredeti mintafeladatlap felépítését követik. A beadáskor a válaszok ellenőrzésre és mentésre kerülnek.</p><button className="btn btn-primary" style={{marginTop:12}} disabled={!tasks.length} onClick={()=>{setStartAt(Date.now());setStarted(true)}}>Vizsga indítása →</button></>:<>
 <div className="row" style={{margin:"18px 0",gap:12,flexWrap:"wrap"}}><div className="card" style={{flex:"1 1 170px",padding:14}}><div className="stat-label">Hátralévő idő</div><div className="stat-value" style={{fontVariantNumeric:"tabular-nums",color:remaining<300?"#b42318":"var(--ink)"}}>{clock(remaining)}</div>{isMiddleExam&&<div className="stat-note">{phase2?"II. rész · 135 perc":"I. rész · 45 perc"}</div>}</div><div className="card" style={{flex:"1 1 170px",padding:14}}><div className="stat-label">Megválaszolt alpont</div><div className="stat-value">{answered} / {tasks.length}</div><div className="stat-note">{totalPoints} összpontszám · {groups.length} főfeladat</div></div></div>
 <div className="row" style={{gap:6,flexWrap:"wrap",marginBottom:18}}>{groups.map((g,i)=>{const done=g.tasks.some(t=>(answers[t.id]??"").trim().length>0)||(g.tasks.some(t=>t.statement_json?.plot_mode==="quadrilateral")&&(answers["__plot_quad"]??"").length>0);return <button key={g.number} type="button" className={"btn "+(selected===i?"btn-primary":"btn-outline")} style={{padding:"8px 13px",minWidth:44}} onClick={()=>setSelected(i)} title={g.title}>{g.number}{done?" ✓":""}</button>})}</div>
 {currentGroup&&<div className="card" style={{background:"var(--surface-muted)",padding:20}}>
 <div className="row" style={{justifyContent:"space-between",flexWrap:"wrap",alignItems:"center"}}><div><div className="eyebrow">{currentGroup.number}. feladat</div><h2 style={{fontSize:23,marginTop:4}}>{currentGroup.title}</h2></div><span className="pill">{currentGroup.tasks.reduce((s,t)=>s+Number(t.max_points||0),0)} pont</span></div>
 {currentGroup.intro&&<p className="prose" style={{fontSize:17,whiteSpace:"pre-wrap",marginTop:12}}>{currentGroup.intro}</p>}
 {visualSvg&&<div className="task-visual" style={{marginTop:16,marginBottom:14,padding:12,background:"#fff",borderRadius:12,border:"1px solid #d9deea",overflowX:"auto"}}><img src={"data:image/svg+xml;charset=UTF-8,"+encodeURIComponent(visualSvg)} alt={visualAlt} style={{display:"block",width:"100%",maxWidth:760,height:"auto",margin:"0 auto"}} /></div>}
 {hasQuadrilateralPlot&&<div className="task-visual" style={{marginTop:16,marginBottom:14,padding:12,background:"#fff",borderRadius:12,border:"1px solid #d9deea"}}>
 <p className="muted small" style={{margin:"0 0 10px"}}>{canEditQuadrilateral?"Kattints a rácsra az A, B, C és D pontok megjelöléséhez, ebben a sorrendben. A pontok a rácspontokra illeszkednek.":"A négyszög koordináta-rendszerben ábrázolt csúcsai."}</p>
 <svg viewBox="0 0 620 440" role="img" aria-label="Koordináta-rendszer az A, B, C és D csúcsok berajzolásához." onClick={canEditQuadrilateral?plotClick:undefined} style={{display:"block",width:"100%",maxWidth:760,height:"auto",margin:"0 auto",cursor:canEditQuadrilateral?"crosshair":"default",touchAction:"manipulation"}}>
 <rect width="620" height="440" fill="#fff"/>
 {Array.from({length:11},(_,i)=>i-5).map(v=><line key={"gx"+v} x1={310+44*v} y1="50" x2={310+44*v} y2="402" stroke="#dce3ec" strokeWidth="1"/>)}
 {Array.from({length:9},(_,i)=>i-3).map(v=><line key={"gy"+v} x1="90" y1={270-44*v} x2="530" y2={270-44*v} stroke="#dce3ec" strokeWidth="1"/>)}
 <path d="M70 270 H550 M310 418 V30" stroke="#334155" strokeWidth="2.5"/>
 <path d="M550 270 l-9 -5 v10 z M310 30 l-5 9 h10 z" fill="#334155"/>
 {Array.from({length:11},(_,i)=>i-5).filter(v=>v!==0).map(v=><text key={"tx"+v} x={310+44*v} y="290" fontSize="13" textAnchor="middle" fill="#475569">{v}</text>)}
 {Array.from({length:9},(_,i)=>i-3).filter(v=>v!==0).map(v=><text key={"ty"+v} x="295" y={274-44*v} fontSize="13" textAnchor="end" fill="#475569">{v}</text>)}
 <text x="558" y="264" fontSize="14" fill="#334155">x</text><text x="321" y="30" fontSize="14" fill="#334155">y</text>
 {quadPoints.length>1&&<polyline points={quadPolyline} fill="none" stroke="#5366b7" strokeWidth="3"/>}
 {quadPoints.length===4&&<polygon points={quadPolyline} fill="#a5b4fc" fillOpacity=".22" stroke="#5366b7" strokeWidth="3"/>}
 {quadPoints.map((p,i)=><g key={"pt"+i}><circle cx={310+44*p[0]} cy={270-44*p[1]} r="7" fill="#4f46e5" stroke="#312e81" strokeWidth="2"/><text x={310+44*p[0]+10} y={270-44*p[1]-10} fontSize="15" fontWeight="700" fill="#312e81">{["A","B","C","D"][i]}({p[0]}; {p[1]})</text></g>)}
 </svg>
 <div className="row" style={{justifyContent:"space-between",alignItems:"center",marginTop:8,flexWrap:"wrap"}}><span className="muted small">{quadPoints.length===4?"Mind a négy csúcsot bejelölted.":quadPoints.length+" / 4 csúcs bejelölve."}</span>{canEditQuadrilateral&&quadPoints.length>0&&<button type="button" className="btn btn-outline" style={{padding:"5px 10px"}} onClick={()=>setAnswers(a=>({...a,__plot_quad:""}))}>Ábra törlése</button>}</div>
 </div>}
 <div style={{display:"grid",gap:16,marginTop:12}}>{currentGroup.tasks.map(t=>{const label=t.task_number.split("/")[1]??"";const manual=t.answer_type==="manual"||t.answer_type==="expression";const value=answers[t.id]??"";const isPlot=t.statement_json?.plot_mode==="quadrilateral";const isReadonlyPlot=t.statement_json?.plot_mode==="quadrilateral_reference";return <div key={t.id} className="field-wrap" style={{paddingBottom:14,borderBottom:"1px solid var(--line)"}}>
 <div className="row" style={{justifyContent:"space-between",alignItems:"flex-start",gap:10}}><div style={{fontSize:16,lineHeight:1.55,flex:"1 1 auto"}}><strong style={{marginRight:6}}>{label})</strong>{t.statement_md}</div><span className="pill" style={{flex:"0 0 auto"}}>{t.max_points} pont</span></div>
 {isPlot&&<p className="muted small" style={{marginTop:7}}>A rajzot a fenti koordináta-rendszerben készítsd el; a négy pontot kattintással jelölheted be.</p>}
 {isReadonlyPlot&&<p className="muted small" style={{marginTop:7}}>A fenti ábrán látható a berajzolt négyszög.</p>}
 {manual?<textarea className="field" rows={2} disabled={locked} value={value} onChange={e=>setAnswers(a=>({...a,[t.id]:e.target.value}))} placeholder="Írd ide a válaszodat és a kért indoklást / számítási menetet…"/>:<input className="field" disabled={locked} value={value} onChange={e=>setAnswers(a=>({...a,[t.id]:e.target.value}))} placeholder={t.answer_type==="numeric"?"Számérték (tizedesvessző is használható)":"Válasz megadása…"}/>}
 </div>})}</div>
 </div>}
 <div className="row" style={{justifyContent:"space-between",marginTop:18,flexWrap:"wrap"}}><button className="btn btn-outline" disabled={selected===0} onClick={()=>setSelected(v=>Math.max(0,v-1))}>← Előző feladat</button><button className="btn btn-outline" disabled={selected>=groups.length-1} onClick={()=>setSelected(v=>Math.min(groups.length-1,v+1))}>Következő feladat →</button></div>
 <button className="btn btn-primary" style={{marginTop:18}} disabled={submitting} onClick={()=>void submitExam(false)}>{submitting?"Beadás és értékelés…":"Vizsga beadása"}</button>{error&&<div className="callout" style={{marginTop:12}}>{error}</div>}
 </>}
 </div>
}