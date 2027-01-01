"use strict";
// Run with node suffix.js. BigInt only. No external dependencies.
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
 for(let t of [0,1]) for(let i=0;tri(i+t)<j+2;i++)for(let l=0;wt(t,i,l)<j+2;l++)for(let e of [0,1]){
    let a=new Map();donors[e].set(id(t,i,l),a);
    for(let [u,s,shift] of t?[[0,0,0]]:[[1,0,0],[0,0,1],[0,1,0]]){
      let send=(r,v)=>{
        let w=wt(u,r+shift,i);
        if(v%(1n<<BigInt(Math.max(0,w-wt(t,i,l)))))throw Error('weight');
        if(w<j+2)put(a,id(u,r+shift,i),v);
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
 let encode=a=>[...a].sort(([i],[h])=>i-h).map(([i,x])=>i+"="+x).join(',');
 let rows=[one(z)],ids=new Map([[encode(rows[0]),0]]), T=[],good=[];
 for(let a of rows){
   let arr=[];
   for(let x=0;x<=1;x++)for(let y=0;y<=1;y++){
    let b=pull(pull(a,x),y),k=encode(b);
    if(!ids.has(k)){ids.set(k,rows.length);rows.push(b)}
    arr.push(ids.get(k))
   }
   T.push(arr)
   let u=r=>[1,2,3].map(i=>(Number(r.get(id(0,i,0))||0n)+Number(r.get(id(1,i,0))||0n)+Number(r.get(id(1,i-1,0))||0n))%4);
   let ok=r=>{let [i,k,l]=u(r);return (i%2==1&&!k&&!l)?1n:0n};
   good.push(ok(a))
 }
 for(let g of [good]){
   if(T.length!==7861||g.reduce((a,b)=>a+b)!==1920n)throw Error('orbit')
   for(let n=1;n<=32;n++){
     g=T.map(t=>g[t[0]]+g[t[1]]+g[t[2]]+g[t[3]])
     if(n==32){
        const min=g.reduce((a,b)=>a<b?a:b);
        if(min!==4611530216676786188n||min*100000n<=24999n*(1n<<64n))throw Error("lower");
        console.log("Minimum good paths of length 32:",String(min),"of",String(1n<<64n))
     }
   }
 }
}

verify(2)
