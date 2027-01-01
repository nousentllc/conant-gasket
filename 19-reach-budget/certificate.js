// node certificate.js > Six.lean
// All operations on matrix entries use exact integers.
const seq=n=>Array.from({length:n},(_,i)=>i), I=seq(8)
const matrix=f=>I.map(i=>I.map(j=>f(i,j)))
function div(a,b){if(a%b!==0n)throw Error("inexact division");return a/b}
function bin(n,k){
 if(k<0)return 0n
 let x=1n
 for(let a=0;a<k;a++)x=div(x*BigInt(n-a),BigInt(a+1))
 return x
}
function dy(a,k){return k>=0?a<<BigInt(k):div(a,1n<<BigInt(-k))}
const d=k=>k*(k-1)/2
function J(e,k,i){
 let z=0n
 for(let a=0;a<=e+1;a++){
  const h=k+1-i-a
  z+=dy(bin(e+1,a)*bin(i-1,h),i-1-h)
 }
 return dy(z,d(k)-d(i))
}
// Twice the scaled source at k for the basis indexed by i.
// epsilon*x^-i = lambda*(1+lambda)^(-1/2-i).
function src(row,e,k,i){
 let z=dy(BigInt(row?3:2)*bin(e-2*i,k),d(k))
 if(row||e===i)return z
 let a=BigInt(e-i),b=1n
 for(let t=0;t<k-1;t++){a*=BigInt(-1-2*i-2*t);b*=BigInt(t+1)}
 return z+div(dy(a,1+d(k)-(k-1)),b)
}
const q=(k,a,b)=>a+dy(k%2?-b:b,d(k))
function step(row,e){return matrix((a,b)=>{
 if(a>=6)return a===b?BigInt(a===6?e:e-1):0n
 let k=a+2
 return b<6?2n*q(k,J(e,k,b+2),J(e,1,b+2)):
  q(k,src(row,e,k,b-6),src(row,e,1,b-6))
})}
const mul=(A,B)=>matrix((i,j)=>I.reduce((s,k)=>s+A[i][k]*B[k][j],0n))
function det(A){
 if(!A.length)return 1n
 return A[0].reduce((s,a,j)=>a===0n?s:s+(j%2?-a:a)*det(minor(A,0,j)),0n)
}
const minor=(A,i,j)=>A.filter((_,k)=>k!==i).map(r=>r.filter((_,k)=>k!==j))
const log=console.log
log(`import Std
namespace Six
abbrev I := Fin 8
abbrev Mat := I → I → Int
def vec (a b c d e f g h : Int) (i : I) : Int :=
  match i.val with
  | 0 => a | 1 => b | 2 => c | 3 => d | 4 => e | 5 => f | 6 => g | _ => h
def dot (a b : I → Int) : Int :=
  a 0*b 0 + a 1*b 1 + a 2*b 2 + a 3*b 3 + a 4*b 4 + a 5*b 5 + a 6*b 6 + a 7*b 7
def mul (A B : Mat) (i j : I) := dot (A i) (fun k => B k j)
def scale (i : I) : Int := if i.val < 6 then 360 else 90
set_option maxHeartbeats 4000000
`)
function emit(name,M){
 log('def '+name+' (i : I) : I → Int :=\n  match i.val with')
 I.forEach(i=>log('  | '+(i===7?'_':i)+' => vec '+M[i].map(x=>x<0n?'('+x+')':String(x)).join(' ')))
}
const ids=[0,1,2,4,5,6,9,10],names=['col','row']
for(const row of [0,1]){
 const r=names[row],S=[step(row,0),step(row,1)]
 const A=ids.map(t=>{
  let e=Number(t>=6),n=1+Math.floor(t%6/2),U=S[1-e]
  for(let i=0;i<n;i++)U=mul(U,S[e])
  return U[t%2].map(x=>dy(x,1-n))
 })
 let D=det(A)
 const B=matrix((i,j)=>div((i<6?360n:90n)*((i+j)%2?-1n:1n)*det(minor(A,j,i)),D))
 mul(B,A).forEach((u,i)=>u.forEach((x,j)=>{if(x!==(i===j?(i<6?360n:90n):0n))throw Error('inverse')}))
 emit(r+'Jet',A); emit(r+'Inv',B)
 log('theorem '+r+'Check : ∀ i j : I, mul '+r+'Inv '+r+'Jet i j = (if j = i then scale i else 0) := by decide +kernel')
 S.forEach((s,e)=>emit(r+'Step'+e,s))
}
for(const row of [0,1])for(const e of [0,1]){
 const r=names[row],a=r+'Step'+e,other=r+'Step'+(1-e),S=step(row,e)
 let U=S
 for(let j of [2,3]){
  const n=a+'p'+j
  U=mul(S,U); emit(n,U)
  log('theorem '+n+'Check : ∀ i k : I, mul '+a+' '+(j===2?a:a+'p2')+' i k = '+n+' i k := by decide +kernel')
 }
 ids.forEach((idx,i)=>{
  if(Number(idx>=6)!==e)return
  const j=1+Math.floor(idx%6/2)
  log('theorem '+r+'Word'+i+' : ∀ k : I, mul '+other+' '+(j===1?a:a+'p'+j)+' '+idx%2+' k = '+2**(j-1)+' * '+r+'Jet '+i+' k := by decide +kernel')
 })
}
log('end Six')
