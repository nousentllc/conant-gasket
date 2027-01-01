"use strict";
// Run with node fourier.js. BigInt only. No external dependencies.
// t=0 denotes P, t=1 denotes R. Each sparse row is a Map from index to residue.
function verifyBinary(j){
 const m=1n<<BigInt(j), mask=m-1n, tri=i=>i*(i-1)/2;
 const id=(t,i,l)=>t*10000+i*100+l, p=id(0,0,0), z=id(0,2,2);
 const one=i=>new Map([[i,1n]]), donors=[new Map(),new Map()];
 const wt=(t,i,l)=>tri(i+t)+tri(l);
 function choose(n,k){let v=1n;for(let r=1;r<=k;r++) v=v*BigInt(n+1-r)/BigInt(r);return v}
 function put(a,g,x){let y=((a.get(g)||0n)+x)&mask;if(y)a.set(g,y);else a.delete(g)}
 function add(a,b,x){if(x)for(const [g,v] of b)put(a,g,x*v)}
 function scale(a,x){let r=new Map();add(r,a,x);return r}
 for(let t of [0,1]) for(let i=0;i<=2;i++)for(let l=0;l<=2;l++)for(let e of [0,1]){
    let a=new Map();donors[e].set(id(t,i,l),a);
    for(let [u,s,shift] of t?[[0,0,0]]:[[1,0,0],[0,0,1],[0,1,0]]){
      let send=(r,v)=>{
        let w=wt(u,r+shift,i);
        if(v%(1n<<BigInt(Math.max(0,w-wt(t,i,l)))))throw Error('weight');
        if(r+shift<=2)put(a,id(u,r+shift,i),v);else if(v&mask)throw Error('overflow')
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

 const R=id(1,0,0),str=a=>[...a].sort(([a],[b])=>a-b).map(([i,x])=>i+'='+x).join(',');
 function check(q,key){if(!q)throw Error(key)}
 function graph(seed,f){
  const rows=[seed],ids=new Map([[str(seed),0]]),T=[];
  for(let a of rows){
   let successors=[];
   for(let e of [0,1])for(let h of [0,1]){
    let b=f(f(a,e),h),k=str(b);
    if(!ids.has(k)){ids.set(k,rows.length);rows.push(b)}
    successors.push(ids.get(k))
   }
   T.push(successors)
  }
  return {rows,ids,T}
 }
 let dot=(r,a)=>{let y=0n;for(let [i,x] of r)y+=x*(a.get(i)||0n);return y&mask};
 function push(a,e){let b=new Map();for(let [i,r] of donors[e])put(b,i,dot(r,a));return b}
 let start=one(p);start.set(R,1n);
 let G=graph(start,push),U=graph(one(z),pull);
 let nz=G.rows.map((r,i)=>i).filter(i=>G.rows[i].has(p)||G.T[i].some(h=>G.rows[h].has(R)));
 let Q=new Set(nz);
 do{let old=Q.size;G.T.forEach((t,i)=>{if(t.some(k=>Q.has(k)))Q.add(i)});if(old===Q.size)break}while(true);
 let v=0;for(let i=0;i<100;i++)v=U.T[v][(i*3+Math.floor(i/7))%4];
 let rec=new Set([v]);for(let i of rec)for(let h of U.T[i])rec.add(h);
 let flip=G.rows.map(r=>{let b=new Map(r);put(b,z,1n);return G.ids.get(str(b))});
 let X=[...Q].filter(i=>!G.rows[i].has(z)),F=G.rows.map((r,i)=>i).filter(i=>!Q.has(i)),B=[...rec];
 let V=G.rows.map(x=>B.map(u=>dot(U.rows[u],x)?-1:1));
 let L=X.map(i=>V[i].slice(1).map(t=>t-V[i][0]));
 let mat=B.slice(1).map(i=>B.slice(1).map(h=>U.T[h].filter(t=>t===i).length-U.T[B[0]].filter(t=>t===i).length));

 function rankQ(A){
  const gcd=(x,y)=>y?gcd(y,x%y):x;
  A=A.map(r=>r.map(BigInt));let h=0;
  for(let j=0;j<A[0].length;j++){
   let k=A.findIndex((r,i)=>i>=h&&r[j]);if(k<0)continue;
   [A[k],A[h]]=[A[h],A[k]];
   for(let i=h+1;i<A.length;i++)if(A[i][j]){
    let a=A[i][j];for(let l=j;l<A[i].length;l++)A[i][l]=A[i][l]*A[h][j]-a*A[h][l];
    let u=A[i].reduce(gcd);if(u)A[i]=A[i].map(x=>x/u)
   }
   h++
  }
  return h
 }
 function mul(A,B){return A.map(r=>B[0].map((_,k)=>r.reduce((s,x,i)=>s+B[i][k]*x,0)))}
 function sub(d){return mat.map((r,i)=>r.map((x,j)=>x-d*+(i===j)))}

 check(G.rows.length===726&&X.length===348&&F.length===30&&Q.size===696,'forward');
 check(B.length===48&&U.rows.length===54,'reverse');
 let pred=U.T.map(()=>[]);U.T.forEach((r,i)=>r.forEach(k=>pred[k].push(i)));
 let back=new Set([v]);for(let i of back)for(let h of pred[i])back.add(h);
 check(back.size===54,'recurrent');
 check(G.rows.every((r,i)=>flip[i]!==undefined&&flip[flip[i]]===i&&Q.has(i)===Q.has(flip[i])&&G.T[i].every((h,d)=>G.T[flip[i]][d]===flip[h])),'flip');
 check(F.every(i=>V[i].every(t=>t===V[i][0])),'absorption');
 check(B.every(i=>U.rows[i].get(z)===1n),'character');
 let A=X.map(i=>L[0].map((_,k)=>G.T[i].reduce((s,h)=>s+V[h][k+1]-V[h][0],0)));
 let C=mul(L,mat);
 check(A.every((r,i)=>r.every((x,j)=>x===C[i][j])),'intertwining');
 let H=mul(mul(mul(mat,mat),mat),mul(sub(1),sub(-1)));
 check(rankQ(L)===33&&rankQ(L.concat(H))===33&&rankQ(H)===19,'image and kernel');
 check(rankQ(mul(H,H))===19&&rankQ(mul(L,H))===19,'injective');
 // Newton identities over Z. Rows and columns use the 47 differences.
 let powers=mat.map((r,i)=>r.map((x,j)=>BigInt(+(i===j))));
 let adj=mat.map(r=>r.map(BigInt)),tr=[0n],coeff=[1n];
 for(let k=1;k<=47;k++){
   powers=powers.map(r=>r.map((_,l)=>r.reduce((s,x,i)=>s+adj[i][l]*x,0n)));
   tr.push(powers.reduce((s,r,i)=>s+r[i],0n));
   let a=-coeff.reduce((s,x,i)=>s+x*tr[k-i],0n);
   check(a%BigInt(k)===0n,'division');
   coeff.push(a/BigInt(k))
 }
 function poly(A,B){let v=Array(A.length+B.length-1).fill(0n);A.forEach((x,i)=>B.forEach((y,j)=>v[i+j]+=x*BigInt(y)));return v}
 let a=[1n];
 for(let [k,t] of [[22,[1,0]],[2,[1,-2]],[4,[1,-1]],[2,[1,1]],[2,[1,2]],[2,[1,-2,2]],[2,[1,-1,-4]],[1,[1,-4,0,8,4,-16,64,-64]]])
   for(let i=0;i<k;i++)a=poly(a,t);
 check(coeff.join()===a.join(),'polynomial');
 console.log("The 348 by 47 map has rank 33. The 19-dimensional image of B^3(B^2-I) embeds. Characteristic polynomial verified.");
}
verifyBinary(1)
"use strict";
// Run with node fourier.js. BigInt only. No external dependencies.
// t=0 denotes P, t=1 denotes R. Each sparse row is a Map from index to residue.
function verifyFour(j){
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
 let rows=[one(z)],ids=new Map([[encode(rows[0]),0]]), T=[];
 for(let a of rows){
   let arr=[];
   for(let x=0;x<=1;x++)for(let y=0;y<=1;y++){
    let b=pull(pull(a,x),y),k=encode(b);
    if(!ids.has(k)){ids.set(k,rows.length);rows.push(b)}
    arr.push(ids.get(k))
   }
   T.push(arr)

 }

 let k=0,rng=1;for(let j=0;j<500;j++){rng=(Math.imul(1664525,rng)+1013904223)>>>0;k=T[k][rng>>>30]}
 let rec=new Set([k]);for(let i of rec)for(let h of T[i])rec.add(h);
 let pred=T.map(()=>[]);T.forEach((t,i)=>t.forEach(h=>pred[h].push(i)));
 let back=new Set([k]);for(let i of back)for(let h of pred[i])back.add(h);
 let count=[0,0,0,0],mix=[0,0,0,0];
 for(let i of rec){
  let x=Number(rows[i].get(z)||0n);count[x]++;
  for(let h of T[i])if(Number(rows[h].get(z)||0n)!==x)mix[x]++
 }
 if(T.length!==7861||rec.size!==7816||back.size!==7861||count.join()!=='0,3908,0,3908'||mix.join()!=='0,7816,0,7816'||T[0].map(i=>Number(rows[i].get(z)||0n)).join()!=='1,3,3,1')throw Error('lift');
 if([...rec].some(i=>T[i].filter(h=>rows[h].get(z)!==rows[i].get(z)).length!==2))throw Error('coupling')
 console.log("Modulo four, 3908 states per odd character. Two of four transitions change the character at every recurrent state.");
}
verifyFour(2)
