"use strict";
// Run with node walls.js. BigInt only. No external dependencies.
// t=0 denotes P, t=1 denotes R. Each sparse row is a Map from index to residue.
function verify(j){
 const m=1n<<BigInt(j), mask=m-1n, tri=i=>i*(i-1)/2;
 const id=(t,i,l)=>t*10000+i*100+l, p=id(0,0,0), z=id(0,2,2);
 const one=i=>new Map([[i,1n]]), donors=[new Map(),new Map()];
 const wt=(t,i,l)=>tri(i+t)+tri(l);
 function choose(n,k){let v=1n;for(let r=1;r<=k;r++) v=v*BigInt(n+1-r)/BigInt(r);return v}
 function put(a,g,x){let y=((a.get(g)||0n)+x)&mask;if(y)a.set(g,y);else a.delete(g)}
 function add(a,b,x){if(x)for(const [g,v] of b)put(a,g,x*v)}
 function scale(a,x){let r=new Map();add(r,a,x);return r}
 for(let t of [0,1]) for(let i=0;i<=4;i++)for(let l=0;l<=4;l++)for(let e of [0,1]){
    let a=new Map();donors[e].set(id(t,i,l),a);
    for(let [u,s,shift] of t?[[0,0,0]]:[[1,0,0],[0,0,1],[0,1,0]]){
      let send=(r,v)=>{
        let w=wt(u,r+shift,i);
        if(v%(1n<<BigInt(Math.max(0,w-wt(t,i,l)))))throw Error('weight');
        if(r+shift<=4)put(a,id(u,r+shift,i),v);else if(v&mask)throw Error('overflow')
      };
      if(!l){send(0,BigInt(e**s));continue}
      if(e&&!s)send(0,choose(0,l-1));
      let arr=[];
      for(let h=1;h<=l+1;h++)arr.push((s?0n:choose(2*h+e-1,l-1))+choose(2*h+e-2,l-1));
      for(let r=1;r<=l;r++){send(r,arr[0]);arr=arr.slice(1).map((x,i)=>x-arr[i])}
      if(arr[0])throw Error('Newton');
    }
 }
 function pull(row,e){let a=new Map();for(const [i,x] of row)add(a,donors[e].get(i),x);return a}
 function products(rows){return rows.flatMap(a=>[pull(a,0),pull(a,1)])}
 function inv(x){let v=1n;for(let i=1;i<j;i*=2)v=(v*(2n-x*v))&mask;if((x*v&mask)!=1n)throw Error('unit');return v}
 const lead=a=>Math.min(...a.keys());
 let pending;
 function reduce(row,B,insert){
   let a=new Map(row);
   while(a.size){
     let i=lead(a),v=a.get(i),h=v&-v,b=B.get(i);
     if(!b||h<b.get(i)){
       if(!insert)return false;
       let r=scale(a,inv(v/h));B.set(i,r);if(pending)pending.push(...products([r]));
       reduce(scale(r,m/h),B,true);a=new Map(b||[]);
     }else add(a,b,-v/b.get(i));
   }
   return true
 }
 function span(rows,close=false){
   let B=new Map();
   let todo=rows.slice();
   pending=close?todo:null;
   for(let r of todo)reduce(r,B,true);
   pending=null;
   if(close&&!products([...B.values()]).every(r=>reduce(r,B,false)))throw Error('closure');
   if(!rows.every(r=>reduce(r,B,false)))throw Error('compression');
   return B
 }

 const R=id(1,0,0),Y=id(0,0,1),str=a=>[...a].sort(([a],[b])=>a-b).map(([i,x])=>i+'='+x).join(',');
 function graph(seed,f,hash){
  const rows=[seed],ids=new Map([[hash(seed),0]]),T=[];
  for(let a of rows){
   let successors=[];
   for(let e of [0,1]){
    let b=f(a,e),k=hash(b);
    if(!ids.has(k)){ids.set(k,rows.length);rows.push(b)}
    successors.push(ids.get(k))
   }
   T.push(successors)
  }
  // Extract the class reachable from a late point on a fixed sequence.
  let u=0,rng=1;for(let i=0;i<4096;i++){rng=(Math.imul(rng,1664525)+1013904223)>>>0;u=T[u][rng>>>31]}
  let dist=new Map([[u,0]]),period=0,gcd=(a,b)=>b?gcd(b,a%b):a;
  for(let [i,n] of dist)for(let h of T[i]){
    if(!dist.has(h))dist.set(h,n+1);else period=gcd(period,Math.abs(n+1-dist.get(h)))
  }
  let pred=Array.from(T,()=>[]);T.forEach((t,i)=>t.forEach(h=>pred[h].push(i)));
  let back=new Set([u]);for(let i of back)for(let h of pred[i])back.add(h);
  if(back.size!==T.length||period!==1)throw Error('class');
  let ids2=[...dist.keys()],ix=new Map(ids2.map((h,i)=>[h,i]));
  return [ids2.map(i=>rows[i]),ids2.map(i=>T[i].map(h=>ix.get(h))),T.length]
 }
 function check(ok,s){if(!ok)throw Error(s)}
 function weights(t){
  let n=t.length,w=Array(n).fill(1n);
  for(let k=0;k<512;k++){
   let b=Array(n).fill(0n);t.forEach(([i,h],a)=>{b[i]+=w[a];b[h]+=w[a]});w=b
  }
  const gcd=(a,b)=>b?gcd(b,a%b):a;
  function rational(a,b){
   let x=0n,y=1n,p=1n,q=0n;
   while(b){let f=a/b;[a,b]=[b,a%b];[x,p]=[p,x+f*p];[y,q]=[q,y+f*q];if(q>10n**24n)break}
   return [x,y]
  }
  let r=w.map(x=>rational(x,BigInt(n)<<512n));
  let den=r.reduce((a,[p,q])=>a*q/gcd(a,q),1n);w=r.map(([p,q])=>p*(den/q));
  let b=Array(n).fill(0n);t.forEach(([i,h],a)=>{b[i]+=w[a];b[h]+=w[a]});
  check(w.every((v,i)=>v>0n&&v*2n===b[i])&&w.reduce((x,y)=>x+y)===den,'weights');
  return [w,den]
 }
 if(j===3){
  let obs=[one(p)],layer=obs;
  for(let i=1;i<=5;i++){layer=products(layer);obs=obs.concat(layer)}
  let O=[...span(obs).values()],J=[...span([...O,one(R)]).values()];
  for(let B of [O,J]){
   let M=span(B);check(products(B).every(r=>reduce(r,M,false)),'closed')
  }
  const D=i=>i%100<=2&&Math.floor(i/100)%100<=2?2n:1n;
  for(let row of J){
    let a=row;for(let e of [...'000100110101110000'.repeat(2)].reverse())a=pull(a,+e);
    for(let [i,x] of a)check((x*D(i)&mask)===0n,'coupling')
  }
  for(let e of [0,1])for(let [i,row] of donors[e])if(D(i)===2n){
   check((Number(row.get(z)||0n)%2)===+(i===z),'pure');
   for(let [i,x] of row)if(D(i)===1n)check(!(x&1n),'high')
  }
  let dot=(r,a)=>{let y=0n;for(let [i,x] of r)y+=x*(a.get(i)||0n);return y&mask};
  function push(a,e){let b=new Map();for(let [i,r] of donors[e])put(b,i,dot(r,a));return b}
  let [rows,t,count]=graph(one(z),push,a=>J.map(r=>dot(r,a)).join(''));
  check(count===153&&t.length===151&&new Set(rows.map(a=>O.map(r=>dot(r,a)).join(''))).size===151,'forward');
  let [w,den]=weights(t);
  check(new Set(w).size===37,'distinct');
  let sums=Array(4).fill(0n);
  rows.forEach((a,i)=>{
   let x=Number(a.get(p)||0n),y=Number(a.get(R)||0n);check(!(x%4||y%4),'multiples');sums[x/2+y/4]+=w[i]
  });
  check(sums.every((x,i)=>18633n*x===den*(i?4760n:4353n)),'pairs');
  console.log('151 forward states, 37 distinct weights. Pair numerators over 18633',sums.map(x=>Number(x*18633n/den)));
  return
 }
 let [rows,t,count]=graph(one(z),pull,str);
 let a=rows.map(r=>Number(r.get(p)||0n)),b=rows.map(r=>Number(r.get(R)||0n)),u=rows.map((r,i)=>(a[i]+Number(r.get(Y)||0n))%Number(m));
 check(t.every(([x,y],i)=>b[x]===a[i]&&b[y]===u[i]),'B identity');
 if(j===1){
   check(count===58&&t.length===48,'binary');
   let [w,den]=weights(t),sums=Array(4).fill(0n);
   w.forEach((v,i)=>sums[2*a[i]+u[i]]+=v);
   check(sums.every((v,i)=>v*40n===den*[11n,5n,5n,19n][i]),'binary joint');
   console.log('48 binary states. Joint numerators over 40',sums.map(x=>Number(x*40n/den)));return
 }
 check(count===7913&&t.length===7816,'four');
 function bound(f,lo,hi){
  let v=a.map((x,i)=>BigInt(f(x,b[i],u[i])));
  for(let n=0;n<256;n++)v=t.map(([x,y])=>v[x]+v[y]);
  let min=v.reduce((x,y)=>x<y?x:y),max=v.reduce((x,y)=>x>y?x:y);
  check(min*10n**15n>(lo<<256n)&&max*10n**15n<(hi<<256n),'bounds '+lo)
 }
 bound(x=>!x,199885578377821n,199885578377822n);
 bound((x,y)=>!y,199922503377550n,199922503377551n);
 bound((x,y)=>(!x)-(!y),-36924999730n,-36924999729n);
 bound((x,y,u)=>(!x&&(u===2))-(!u&&(x===2)),-180916061442n,-180916061440n);
 bound((x,y,u)=>(!x&&(u%2))-(!u&&(x%2)),107066061982n,107066061984n);
 console.log('7816 reverse states mod 4, all five intervals verified.')
}
for(let j of [3,1,2])verify(j)
