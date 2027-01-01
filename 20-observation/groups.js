const {machine}=require('./check.js')
// Build every terminal group without using row elimination or LP.
function groups(d,write){
    const {c,n,nodes:T,keys,repr}=machine(d),U=c[1],S=c[0]
    const assert=(x,s)=>{if(!x)throw Error(s)}
    let seen=new Set([S]),nonbasic=0,residual=d-3
    const memo=new Map()
    function hits(i){
        if(memo.has(i))return memo.get(i)
        let [o,a,b]=T[i],p=new Map()
        if(o)p.set(i,1)
        else if(i!==S)for(let v of [a,b])for(let [j,q]of hits(v))p.set(j+T.length,(p.get(j+T.length)||0)+q/2)
        memo.set(i,p)
        return p
    }
    function id(x,y){
        let s=x+n*y
        assert(keys.has(s),'unreachable')
        return c[s]
    }
    for(let t=2;t<=d;t++)for(let u=0;u<(n>>t);u++){
        let odd=0
        for(let i=u;i;i>>=1)odd^=i&1
        if(odd)continue
        let Z=id(0,u+n/2)
        if(u){nonbasic++;residual+=+(t>2)}
        assert((Z===U)===(u===0),'alias')
        let rows=[]
        for(let k=0;k<=Math.min(t,d-1);k++){
            let x=1<<k,y=(u<<t)+(k<t?(1<<(t-1)):0)+(k&&k<t?(1<<(k-1)):0)
            let i=id(x,y)
            if(t===2&&k===2){assert(i===rows[1],'duplicate');continue}
            assert(!seen.has(i),'repeat')
            rows.push(i);seen.add(i)
            let p=new Map()
            function put(h,v,a){if(a)p.set(h*T.length+v,(p.get(h*T.length+v)||0)+a)}
            put(t,U,2**(-t));put(t,Z,2**(-t))
            if(k){
                put(k,U,1-2**(1-k))
                if(k<t)put(k+1,U,2**(-k))
            }
            const q=hits(i)
            assert(q.size===p.size&&[...q].every(([j,a])=>p.get(j)===a),'first hit')
            let [o,l,r]=T[i]
            assert(o===0,'parent')
            function never(a){return 1-[...hits(a).values()].reduce((x,y)=>x+y,0)}
            function term(a){return hits(a).get((t-1)*T.length+Z)||0}
            let sep=term(l)*never(r)+term(r)*never(l)
            assert((sep>0)===(k===0),'opposite selector')
        }
    }
    for(let [i,g]of repr.entries()){
        if(T[i][0]||T[T[i][1]][0])continue
        for(let [x,y]of g){
            let k=x<2?0:31-Math.clz32(x)
            if(x<2||(!(x&1)&&x===(1<<k)&&!(y%2**(k-1))))assert(seen.has(i),'not listed')
        }
    }
    assert(residual===n/8-1,'nullity count')
    write(JSON.stringify({d,listed:seen.size,nonbasic,residual}))
}
for(let d=4;d<=8;d++)groups(d,console.log)
