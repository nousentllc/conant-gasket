// D=2,h=2. Each field uses 4 mod-4 digits and 4 parity digits.
// Order code i+3*j. There is no need to retain (2,2).
function solve(){
function advance(x,d){
 let out=0
 for(let j=0;j<2;j++){
   let e=(d>>j)&1,z=0,t=1-j
   out|=((x>>(16*j))&3)<<(2*j)
   for(let k=0;k<=2;k++){
     let p=j? k:3*k,q=j?3:1
     let at=(l,i)=> (x>>>(16*l+2*(p+i*q)))&3
     for(let i=0;i<=(k===2?1:2);i++){
       let mask=(i===2||k===2)?1:3
       let copy=l=>i===0?at(l,0):i===1?2*at(l,1)+e*at(l,0):at(l,1)
       let adv=i===0?at(j,1)+e*at(j,0):i===1?2*at(j,2)+(1+e)*at(j,1):e*at(j,1)+at(j,2)
       z|=(copy(j)&mask)<<(16*j+2*(p+i*q))
       z|=((copy(t)+adv)&mask)<<(16*t+2*(p+i*q))
     }
   }
   x=z
 }
 return [x,out]
}
let xs=[65537],m=new Map([[65537,0]]),edges=[],obs=[]
for(let x of xs){
 let next=[],o=0
 for(let d=0;d<4;d++){let [y,c]=advance(x,d);if(!m.has(y)){m.set(y,xs.length);xs.push(y)}next.push(m.get(y));o=o*16+c}
 obs.push(o);edges.push(next)
}
function minimal(os,save){
 let p=os,prev=0,counts=[]
 for(;;){
   let dict=new Map()
   p=edges.map((e,i)=>{let s=p[i]+':'+e.map(j=>p[j]).join(',');if(!dict.has(s))dict.set(s,dict.size);return dict.get(s)})
   counts.push(dict.size)
   if(prev===dict.size){if(save)save.push(...p);return counts}
   prev=dict.size
 }
}
let silent=obs.map(x=>x===0)
for(;;){
 let s=silent.map((v,i)=>v&&edges[i].every(j=>silent[j]))
 if(s.every((v,i)=>v===silent[i]))break
 silent=s
}
let colors=[],bubble=[],a=minimal(obs,colors),b=minimal(silent,bubble)
let orbit=new Map(),back=new Map(),fixed=new Set()
xs.forEach((x,i)=>{
 let neg
 // negate only positions 0,1,3,4 = low-bit mask 0x145 per field
 neg=x^((x&0x01450145)<<1)
 let j=m.get(neg)
 if(j===undefined)throw Error('missing negative')
 let key=Math.min(colors[i],colors[j])
 if(orbit.has(key)&&orbit.get(key)!==bubble[i]||back.has(bubble[i])&&back.get(bubble[i])!==key)throw Error('different partitions')
 orbit.set(key,bubble[i]);back.set(bubble[i],key)
 if(colors[i]===colors[j])fixed.add(colors[i])
})
return {raw:xs.length,colors:a,bubble:b,silentRaw:silent.filter(Boolean).length,signOrbits:orbit.size,fixedColors:fixed.size}
}
console.log(JSON.stringify(solve()))
