"use strict";
// Run with node depth.js. BigInt only. No external dependencies.
// t=0 denotes P, t=1 denotes R. Each sparse row is a Map from index to residue.
function verify(j,d,lower){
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
 let B=span([one(p)],true), c=pull(pull(one(z),1),1);
 let a=[pull(c,0),pull(c,1),scale(c,4n)];add(a[0],c,-1n);add(a[1],c,-3n);
 for(let i=0;i<2*d;i++)a=products([...span(a).values()]);
 if(!a.every(r=>reduce(r,B,false)))throw Error('upper '+j);
 let s={j,d,coordinates:donors[0].size,bubbleRows:B.size};
 if(lower){
   let path=e=>{let r=pull(pull(c,0),e);for(let i=0;i<2*d-2;i++)r=pull(r,0);return r};
   let f=path(0),g=path(1);
   let dot=(r,x)=>{let y=0n;for(let [i,v] of r)y+=v*(x.get(i)||0n);return y&mask};
   let x;
   if(j===37){x=one(id(0,9,2));x.set(z,1n<<35n)}
   else{
     const rhs=1000000;let r=new Map(f);put(r,rhs,m/2n);
     let E=span([...B.values(),r,g]);if(E.has(rhs))throw Error('inconsistent '+j);
     x=one(rhs);
     for(let i of [...E.keys()].sort((a,b)=>b-a)){
        let t=E.get(i),q=(-dot(t,x))&mask,h=t.get(i);
        if(q%h)throw Error('division');
        put(x,i,q/h)
     }
     x.delete(rhs)
   }
   if([...B.values()].some(r=>dot(r,x))||dot(f,x)!==m/2n||dot(g,x)!==0n)throw Error('lower '+j);
   s.witnessTerms=x.size;
   if(typeof process!=='undefined'&&process.argv.includes('--witness'))s.state=[...x].map(([i,v])=>[i,String(v)])
 }
 return s
}
const endpoints=[0,3,6,10,15,21,28,37,47,58,70];
for(let d=1;d<endpoints.length;d++){
 for(let j of [endpoints[d-1]+1,endpoints[d]])console.log(JSON.stringify(verify(j,d,j!==endpoints[d]||j===37)))
}
