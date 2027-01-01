// Independent physical-board test. Index x + nx*(y+ny*z).
function check(pattern,blocks) {
 let n=[4*blocks,1,1],fields=[0,1,2].map(()=>Array.from({length:n[0]},(_,x)=>
    pattern.includes(x>>2)?[1,13,3,15][x%4]:0))
 let log=[]
 for(let k=0;k<=9;k++){
   let j=k%3, stride=[1,n[0],n[0]*n[1]][j],width=stride*n[j]
   log.push(fields[j])
   if(k===9)break
   let f=fields.map(()=>[])
   for(let a=0;a<fields[j].length;a+=width) for(let b=0;b<stride;b++){
     let prefix=0
     for(let i=0;i<n[j];i++){
       let src=a+b+stride*i
       for(let e=0;e<2;e++){
         let dst=2*a+b+stride*(2*i+e)
         for(let l=0;l<3;l++)f[l][dst]=(fields[l][src]+(l===(j+1)%3?prefix:0))%16
         if(e===0)prefix+=fields[j][src]
       }
     }
   }
   fields=f;n[j]*=2
 }
 return log
}
let ref=check([0],1)
for(let A of [[0,1,4,6],[0,1,3,7],[0,1,4,10,12,17],[0,1,8,11,13,17]]){
 let N=A.length===4?12:18,total=0
 check(A,N).forEach((row,k)=>{
   let w=4*2**Math.ceil(k/3)
   row.forEach((v,i)=>{
     let block=Math.floor(i/w)%N
     let expected=A.includes(block)?ref[k][Math.floor(i/(w*N))*w+i%w]:0
     if(v!==expected)throw Error([A,k,i,v,expected].join(','))
     total++
   })
 })
 console.log(JSON.stringify({A,total}))
}
