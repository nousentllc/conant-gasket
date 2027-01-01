const {machine,ranks,nulls}=require('./check.js')
// Direct check of the closed-form score and the support reduction.
// Timing coordinates are dyadic, with denominators at most 2^(D+1).
function sharp(d,M,P,write){
    const {nodes:T,c,n,repr}=M
    const W=nulls(T.length,P),J=new Set(W.flatMap(w=>[...w.keys()]))
    const S=c[0],U=c[1]
    const bit=(x,k)=>(x>>k)&1
    let expected=new Set(),extras=new Set(),late=new Set()
    for(let [i,[o,a,b]] of T.entries()){
        if(o||T[a][0]||T[b][0])continue
        for(let [x,y]of repr[i]){
            let k=x<2?0:31-Math.clz32(x)
            if(k&&((x&~1)!==(1<<k)))continue
            if(k&&(y%2**(k-1)))continue
            if(!k||!(x&1))expected.add(i)
            else extras.add(i)
        }
    }
    function timings(i){
        let p=Array(d+3).fill(0),g=new Map([[i,1]]),hit=new Map()
        for(let t=0;t<=d+2;t++){
            let v=new Map()
            for(let [j,q] of g){
                let [o,a,b]=T[j]
                if(o){
                    p[t]+=q
                    if(j!==U)hit.set(t+','+j,q)
                }else for(let z of [a,b])v.set(z,(v.get(z)||0)+q/2)
            }
            g=v
        }
        if([...g.keys()].some(z=>z!==S))throw Error('late')
        return {p,hit}
    }
    function score(p){
        let z=13
        for(let i=2;i<=d;i++){
            let q=2**(1-i),a=p[i]
            z+=13*(1-a)*(1-a/q)-13
            if(i===3)z+=a-4*a*a
            for(let j=i+1;j<=d;j++)z+=(i<=3?20:19.5)*a*p[j]*2**(j-1)
        }
        return z
    }
    let low=0,high=-3,G=new Map()
    const keys=new Set()
    for(let i of expected){
        let {p,hit}=timings(i),z=score(p)
        for(let key of hit.keys())keys.add(key)
        if(p[0]||p[1]||p[d+1]||p[d+2]||(i===S?z!==13:z< -3||z>0))throw Error('score '+[d,i,z])
        if(i!==S){low=Math.min(low,z);high=Math.max(high,z)}
        G.set(i,16*(i===S)-z)
    }
    for(let i of extras){
        let {p,hit}=timings(i)
        if(p[d+1])late.add(i)
        else if(hit.size!==1||[...hit.keys()].some(k=>keys.has(k)))throw Error('terminal')
    }
    for(let i of J)if(!expected.has(i))throw Error('support')
    for(let w of W){
        let total=0n
        for(let [i,a]of w)total+=a*BigInt(G.get(i)*2**(d+4))
        if(total!==16n*(w.get(S)||0n)*2n**BigInt(d+4))throw Error('identity')
    }
    write(JSON.stringify({d,admissible:expected.size,extra:extras.size,late:late.size,pairSupport:J.size,low,high,S:13,identity:true}))
}

for(let d=4;d<=8;d++){
    for(const full of [false,true]){
        let M=machine(d,full)
        sharp(d,M,ranks(d,M,null,false).P,s=>console.log(JSON.stringify({full,...JSON.parse(s)})))
    }
}
