// Node or JavaScript ES2020. All probabilities below are small dyadic fractions.
function checkInformation(write) {
    const assert = x => {if (!x) throw Error('check failed')}
    const add = (m,k,a) => m.set(k,(m.get(k)||0)+a)
    function step(d,s) {
        const N=1<<d, x=s%N,y=s>>d
        let o=x&1
        for(let i=y;i;i>>=1)o^=i&1
        const X=(x>>1)+(o<<(d-1))
        return [o,X+N*(y&1),X+N*((y>>1)+((x&1)<<(d-1)))]
    }
    function times(d,s) {
        let w=new Map([[s,1]]),z=new Map()
        for(let h=0;h<=2*d;h++){
            let q=new Map()
            for(const [i,p] of w) {
                let [o,l,r]=step(d,i)
                if(o)add(z,h,p)
                else { add(q,l,p/2);add(q,r,p/2) }
            }
            w=q
        }
        for(const [i,p] of w){assert(!i);add(z,'never',p)}
        return z
    }
    for (const [d,weights] of [[5,[21,-24,-42,56,3,-14]],[6,[105,-112,-210,240,7,-30]]]) {
        const N=1<<d,m=N/2,seen=new Set([N-1])
        for(const s of seen){const [,l,r]=step(d,s);seen.add(l);seen.add(r)}
        const rows=[0,N*(m+m/2),N*6,2+N*(1+m/2),m,m+1+2*N]
        let Z=new Map()
        rows.forEach((i,j)=>{
            assert(seen.has(i))
            let q=times(d,i)
            for(const [a,p] of q)for(const [b,r] of q)add(Z,a+','+b,weights[j]*p*r)
        })
        assert([...Z.values()].every(x=>x===0))
        const sum=weights.reduce((a,b)=>a+Math.max(0,b),0)
        assert(weights.reduce((a,b)=>a+b,0)===0 && weights[0]*16>3*sum)
        write('D'+d+' exact timing gap at least '+weights[0]+'/'+sum+'; all pair timing differences zero')
    }
    function path(s,h){
        if(!h)return new Map([['',1]])
        let [o,l,r]=step(5,s),z=new Map()
        for(const t of [l,r])for(const [w,p]of path(t,h-1))add(z,o+w,p/2)
        return z
    }
    function obs(s,mode){
        let z=new Map()
        if(typeof mode==='number'){
            z.set('',1)
            for(let j=0;j<mode;j++){
                const t=new Map()
                for(const [a,p]of z)for(const [w,q]of path(s,4))add(t,a+w,p*q)
                z=t
            }
        } else {
            let [o,l,r]=step(5,s),g=[path(l,3),path(r,3)]
            for(let k of [0,1])for(let [a,p] of g[k])for(let [b,q]of g[k^(mode==='opposite')])add(z,o+a+o+b,p*q/2)
        }
        return z
    }
    const H=a=>a.reduce((v,p)=>v-(p?p*Math.log2(p):0),0)
    let rows=[8,0,12*32,2+5*32,6*32,4+6*32],P=[1,3,0,12,0,0],Q=[0,0,4,0,6,6]
    write('H(X) bits '+H(P.map((v,j)=>(v+Q[j])/32)).toFixed(10))
    for(let mode of [1,2,3,'same','opposite']){
        let Z=rows.map(i=>obs(i,mode)),keys=[...new Set(Z.flatMap(t=>[...t.keys()]))]
        let mix=w=>keys.map(k=>w.reduce((v,b,j)=>v+b*(Z[j].get(k)||0)/16,0))
        let p=mix(P),q=mix(Q),tv=p.reduce((v,b,j)=>v+Math.abs(b-q[j])/2,0)
        let I=H(p.map((v,j)=>(v+q[j])/2))-(H(p)+H(q))/2
        if(mode===1||mode===2)assert(tv===0 && Math.abs(I)<1e-12)
        if(typeof mode==='string')assert(tv===1/8)
        write('D5 four cuts '+mode+' TV '+tv+' ancestral bits '+I.toFixed(10))
    }
}

checkInformation(console.log)
