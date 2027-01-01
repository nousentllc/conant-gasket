"use strict";
// Modulo 2^14, on the invariant lattice in Vanishing-repair.md.
// The code uses scaled coefficients. All modular products are BigInts.
const K=14,N=K+2,n=N+1,S=n*n,m=1n<<BigInt(K),mask=m-1n;
const w=a=>a*(a-1)/2, g=a=>Math.max(a-3,0),id=(a,c)=>n*a+c;
const pair=j=>[Math.floor(j/n),j%n], weight=j=>g(Math.max(...pair(j)));
function check(b,k){if(!b)throw Error(k)}
function C(a,i){let x=1n;for(let j=1;j<=i;j++)x=x*BigInt(a+1-j)/BigInt(j);return x}
function shift(x,e){
 if(e<0)check(x%(1n<<BigInt(-e))===0n,'nonintegral');
 return (x<<BigInt(e))&mask
}
let L=Array.from({length:n},()=>Array(n).fill(0n));
// Dependencies have lower total degree.
for(let t=1;t<=2*N;t++)for(let a=1;a<=N;a++){
 let c=t-a;if(c<0||c>N)continue;
 if(!c)L[a][c]=shift((a%2?-1n:1n)*C(2*a-2,a-1),w(a)-2*a+2);
 else for(let b=1;b<a;b++){
   let k=a-b-1;
   for(let h=1;h<=c;h++)for(let i=0;i<=k;i++){
     let e=1+(k+1)*(b-1)+w(k)-w(i)+i+h*(c-h);
     L[a][c]+=shift(((k-i)%2?-1n:1n)*C(2*k-i,k)*L[b][c-h]*L[h][i],e)
   }
 }
 L[a][c]&=mask;
 check(L[a][c]%(1n<<BigInt(g(Math.max(a,c))))===0n,'tail');
}
function zero(){return Array(S).fill(0n)}
function unit(j){let v=zero();v[j]=1n;return v}
function make(e){
 let A=Array.from({length:S},()=>new Map());
 for(let i=0;i<=N;i++)for(let l=0;l<=N;l++){
  let j=id(i,l);
  function send(a,c,v){
   if(a>N||c>N||!v)return;
   let k=id(c,a); // transpose after a cut
   check(v%(1n<<BigInt(Math.max(0,weight(k)-weight(j))))===0n,'unstable');
   A[k].set(j,((A[k].get(j)||0n)+v)&mask)
  }
  if(!i)send(0,l,BigInt(e));
  else for(let r=0;r<i;r++)for(let q=0;q<=1+e;q++){
    let a=i-1+r+q;if(a<=N)send(a,l,shift(C(i-1,r)*C(1+e,q),i-1-r+w(a)-w(i)));
  }
  for(let h=1;h+l<=N;h++)for(let d=0;d+i<=N;d++)if(L[h][d]){
   for(let r=0;r<=i;r++)for(let q=0;q<=e;q++){
    let a=i+d+r+q;
    if(a<=N)send(a,l+h,shift(-L[h][d]*C(i,r),i-r+w(a)-w(i)-w(d)+l*h))
   }
  }
 }
 return A.map(r=>[...r].filter(([j,v])=>!!v))
}
let H=[make(0),make(1)];
function half(v,e){return H[e].map(r=>{let x=0n;for(let [j,t] of r)x+=v[j]*t;return x&mask})}
function diff(v){let a=half(v,0);return half(v,1).map((x,j)=>(x-a[j])&mask)}
function D(v){return diff(diff(v))}
let low=[0,1,n,n+1],B=low.map(unit);
// D is lower triangular in the componentwise order and even off the low diagonal.
for(let j=0;j<S;j++){
 let v=D(unit(j)),[i,l]=pair(j);
 check(v[j]===shift(1n,Math.max(i-1,0)+Math.max(l-1,0)),'diagonal');
 v.forEach((x,k)=>{let [a,c]=pair(k);if(x)check(a>=i&&c>=l,'order')});
 if(!low.includes(j))check(v.every(x=>!(x&1n)),'high input')
}
// Every fixed vector satisfies the high equations with its own prescribed low data.
// Do not require the four extensions to solve the low equations as well.
for(let b of B){
 for(let j=0;j<S;j++)if(!low.includes(j)){
  let t=D(unit(j))[j],v=D(b)[j];
  let inv=1n;for(let k=1;k<K;k*=2)inv=(inv*(2n-(1n-t)*inv))&mask;
  b[j]=(v*inv)&mask
 }
 let a=D(b);check(a.every((x,j)=>low.includes(j)||x===b[j]),'extension');
 check(b.every((x,j)=>x%(1n<<BigInt(weight(j)))===0n),'extension tail')
}
function apply(v,w){for(let d of w)v=half(v,+d);return v}
let W='1011100100100000'.repeat(16), z=id(2,2), ref=apply(unit(z),W);
function parity(v){let p=0n;for(let i=2;i<=N;i++)for(let l=2;l<=N;l++)p^=v[id(i,l)]&1n;return p}
check((ref[z]&1n)&&parity(ref)===1n,'parity');
let T=['','00','01','10'].map(w=>B.map(b=>{
 let v=apply(b,w+W);
 check(v.every((x,j)=>!((x*ref[z]-v[z]*ref[j])&mask)),'image');
 return v[z]
}));
function det(A){return !A.length?1n:A[0].reduce((x,t,j)=>x+(j%2?-t:t)*det(A.slice(1).map(r=>r.filter((_,i)=>i!==j))),0n)}
check((det(T)&511n)===256n,'determinant');
console.log(JSON.stringify(T.map(r=>r.map(Number))));
console.log("v2(det) = 8. All 16 images verified. Reference parity = 1.");
function test(v){
 let C=0,H=[],V=[];
 for(let k=0;k<S;k++){
   let [i,l]=pair(k);
   C+=Number(v[k])*(i>=2&&l>=2?1:(i>=2&&l===1||l>=2&&i===1)?2:0)
 }
 for(let r=3;r<=N;r++){
   let h=0n,t=0n;
   for(let i=r;i<=N;i++)for(let l=2;l<=N;l++){h^=(v[id(i,l)]&1n);t^=(v[id(l,i)]&1n)}
   H.push(Number(h));V.push(Number(t))
 }
 return [C%4,H,V]
}
for(let k=0;k<S;k++)if(Math.max(...pair(k))<N-1)for(let e of [0,1]){
 let [c,h,v]=test(unit(k)),[d,v1,h1]=test(half(unit(k),e));
 check((d-(e?-1:1)*c+2*e*h[0])%4===0,'C');
 check(v.join()===v1.join()&&[...h.slice(1),0].join()===h1.join(),'tail sum')
}
console.log('C, H and V checked on 225 scaled unit inputs, each with both digits.');
