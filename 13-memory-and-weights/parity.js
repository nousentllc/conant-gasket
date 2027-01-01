function run(n,dir) {
 const m=1<<n, one=(j,i)=>1<<(m*j+i)
 function step(x,d){
 let out=0
 for(let j=0;j<n;j++){
 let b=1<<j,e=d&b,y=0
 if(x&one(j,0))out|=b
 for(let i=0;i<m;i++) if(!(i&b)){
 for(let l=0;l<n;l++) if(x&one(l,i))y^=one(l,i)^(e?one(l,i+b):0)
 let t=(j+n+dir)%n
 if(x&one(j,i+b))y^=one(t,i)^(e?0:one(t,i+b))
 if(e&&(x&one(j,i)))y^=one(t,i)
 }
 x=y
 }
 return [x,out]
 }
 let f=0;for(let j=0;j<n;j++)f|=one(j,0)
 let states=[f],idx=new Map([[f,0]]),edges=[],obs=[]
 for(let x of states){
 let es=[],os=[]
 for(let d=0;d<m;d++){let [y,o]=step(x,d);if(!idx.has(y)){idx.set(y,states.length);states.push(y)}es.push(idx.get(y));os.push(o)}
 edges.push(es);obs.push(os.join(','))
 }
 function group(keys){let t=new Map();return keys.map(k=>{if(!t.has(k))t.set(k,t.size);return t.get(k)})}
 let q=group(obs),silent=obs.map(o=>!/[1-9]/.test(o)),layers=[]
 for(;;){
 layers.push([new Set(q).size,silent.filter(Boolean).length])
 let p=group(edges.map((e,i)=>q[i]+':'+e.map(j=>q[j]).join(','))),s=edges.map((e,i)=>silent[i]&&e.every(j=>silent[j]))
 if(p.every((v,i)=>v===q[i])&&s.every((v,i)=>v===silent[i]))break
 q=p;silent=s
 }
 let reach=silent.slice()
 for(;;){let r=edges.map((e,i)=>reach[i]||e.some(j=>reach[j]));if(r.every((v,i)=>v===reach[i]))break;reach=r}
 let back=Array(states.length).fill(false);back[0]=true
 for(;;){let r=edges.map((e,i)=>back[i]||e.some(j=>back[j]));if(r.every((v,i)=>v===back[i]))break;back=r}
 return {n,dir,states:states.length,layers,canReachSilent:reach.filter(Boolean).length,canReturn:back.filter(Boolean).length}
}
for(let [n,d] of [[2,1],[3,1],[3,-1]])console.log(JSON.stringify(run(n,d)))
