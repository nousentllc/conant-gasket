// The 2x2x2 board with queried cell (1,1,1) realizes any parity state.
// Subset mask I gives the single value at the vertex with those axes zero.
function physical(x,d,dir){
 let pos=7, out=0
 let B=Array.from({length:8},(_,i)=>[0,1,2].map(j=>(x>>(8*j+(7-i)))&1))
 for(let j=0;j<3;j++){
   let stride=2**(2*j),e=(d>>j)&1
   out|=B[pos][j]<<j
   let C=new Array(B.length*2)
   for(let k=0;k<B.length;k+=2*stride)for(let b=0;b<stride;b++){
     let sum=0
     for(let i=0;i<4;i++){
       let p=B[k+b+(i>>1)*stride]
       if(i%2)sum^=p[j]
       C[2*k+b+i*stride]=[p[0]^(sum&dir[j][0]),p[1]^(sum&dir[j][1]),p[2]^(sum&dir[j][2])]
     }
   }
   pos=(pos%stride)+stride*(2+e+4*Math.floor(pos/(stride*2)))
   B=C
 }
 let y=0
 for(let p=0;p<64;p++){
   let mask=0,ok=true
   for(let j=0;j<3;j++){
     let a=(p>>(2*j))&3,b=(pos>>(2*j))&3
     if(a>b){ok=false;break}
     if(a<b)mask|=1<<j
   }
   if(ok)for(let l=0;l<3;l++)y^=B[p][l]<<(8*l+mask)
 }
 return [y,out]
}
function run(n,dir) {
 const m=1<<n, one=(j,i)=>1<<(m*j+i)
 function step(x,d){
 let out=0
 for(let j=0;j<n;j++){
 let b=1<<j,e=d&b,y=0
 if(x&one(j,0))out|=b
 for(let i=0;i<m;i++) if(!(i&b)){
 for(let l=0;l<n;l++) if(x&one(l,i))y^=one(l,i)^(e?one(l,i+b):0)
 for(let t=0;t<n;t++)if(dir[j][t]){
 if(x&one(j,i+b))y^=one(t,i)^(e?0:one(t,i+b))
 if(e&&(x&one(j,i)))y^=one(t,i)}
 }
 x=y
 }
 return [x,out]
 }
 let f=0;for(let j=0;j<n;j++)f|=one(j,0)
 let states=[f],idx=new Map([[f,0]]),edges=[],obs=[]
 for(let x of states){if(states.length>50000)throw Error("size")
 let es=[],os=[]
 for(let d=0;d<m;d++){let [y,o]=step(x,d);let [v,z]=physical(x,d,dir);if(y!==v||o!==z)throw Error([dir,x,d,y,v,o,z].join(','));if(!idx.has(y)){idx.set(y,states.length);states.push(y)}es.push(idx.get(y));os.push(o)}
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

for(let code=0;code<64;code++){
 let bit=0,dir=Array.from({length:3},(_,i)=>Array.from({length:3},(_,j)=>+(i!==j && (code>>bit++ & 1))))
 let r=run(3,dir)
 console.log(JSON.stringify({code,graph:dir.flat().join(''),states:r.states,classes:r.layers.at(-1)[0],silent:r.layers.at(-1)[1],canReach:r.canReachSilent,phase:r.canReachSilent===r.states?'full':r.canReachSilent===0?'none':'mixed'}))
}
