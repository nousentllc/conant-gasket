// Independent expansion, with no binomial calls. Run from the module directory.
const fs=require('fs')
const data=fs.readFileSync('Six.lean','utf8')
function table(n){
 return data.split('def '+n+' ')[1].split('\n').slice(2,10).map(s=>s.split('vec ')[1].match(/-?\d+/g).map(BigInt))
}
const I=[0,1,2,3,4,5,6,7]
function mul(a,b){return I.map(i=>I.reduce((v,j)=>v+(j<=i?a[j]*b[i-j]:0n),0n))}
const one=[1n,0n,0n,0n,0n,0n,0n,0n]
const lin=(a,b,c=0n)=>[a,b,c,0n,0n,0n,0n,0n]
const x=lin(1n,1n),sub=lin(0n,2n,1n)
const inv=I.map(i=>i%2?-1n:1n)
const w=k=>2n**BigInt(k*(k-1)/2)
function eq(a,b){if(a!==b)throw Error(a+' differs from '+b)}
// epsilon times 1024, checked by x*epsilon^2=lambda^2 through degree 8.
const E=[0n,1024n,-512n,384n,-320n,280n,-252n,231n]
for(let k=0;k<=8;k++){
 let v=0n
 for(const i of I)for(const j of I)if(i+j===k||i+j+1===k)v+=E[i]*E[j]
 eq(v,k===2?1024n**2n:0n)
}
const X2=mul(x,x)
for(const row of [false,true])for(const e of [0,1]){
 const S=table((row?'row':'col')+'Step'+e)
 for(const i of I){
  let a=e?X2:x,den=w(i+2)
  if(i<6){for(let l=0;l<i+1;l++)a=mul(a,sub)}
  else{
   const b=i===6?one:inv
   const u=mul(e?x:one,mul(b,b))
   den=1024n
   a=u.map((v,k)=>row?1536n*v:1024n*v+BigInt(e-(i-6))*mul(E,b)[k])
  }
  for(const k of I){
   if(k<6)eq(den*S[k][i],2n*w(k+2)*(a[k+2]+inv[k+2]*a[1]))
   else eq(S[k][i],k===i?BigInt(e-(i-6)):0n)
  }
 }
}
console.log('256 entries agree with polynomial expansion')
