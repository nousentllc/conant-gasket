function machine(d,full=false){
    const n=1<<d, m=n>>1, num=n*n
    const parity=Array(n).fill(0)
    for(let y=1;y<n;y++) parity[y]=parity[y>>1]^(y&1)
    const keys=new Set(full?Array.from({length:num},(_,i)=>i):[n-1])
    let out=new Uint8Array(num), l=new Uint32Array(num),r=new Uint32Array(num)
    for(const s of keys){
        let x=s%n,y=s>>d, o=(x&1)^parity[y], X=(x>>1)+m*o
        out[s]=o;l[s]=X+n*(y&1);r[s]=X+n*((y>>1)+m*(x&1))
        keys.add(l[s]); keys.add(r[s])
    }
    let c=new Uint32Array(num),nodes=[],depth=[]
    for(let i=1;;i++){
        const b=new Uint32Array(num),mp=new Map()
        for(const s of keys){
            let a=c[l[s]],z=c[r[s]],k=(Math.max(a,z)*num+Math.min(a,z))*2+out[s]
            if(!mp.has(k))mp.set(k,mp.size)
            b[s]=mp.get(k)
        }
        c=b
        if(mp.size===depth.at(-1))break
        depth.push(mp.size)
    }
    const block=Array.from({length:n},()=>new Map()),repr=[]
    for(const s of keys){
        let a=c[s],x=s%n,y=s>>d
        block[x].set(a,s)
        if(!nodes[a]){nodes[a]=[out[s],c[l[s]],c[r[s]]];repr[a]=[]}
        repr[a].push([x,y])
    }
    return {nodes,block,repr,c,keys,l,r,out,depth,n,m}
}
// Independent modular pivots on the columns of local word spaces.
function local(d,M,write){
    const {nodes,block,repr,c,keys,l,r,out,depth,n,m}=M
    const B=block.reduce((k,g)=>k+g.size,0), P=65537
    function inv(a){let b=1;for(let i=0;i<16;i++){b=b*a%P;a=a*a%P}return b}
    let V=block.map(g=>[new Int32Array(g.size).fill(1)])
    const idx=new Int32Array(n*n)
    for(const g of block){let i=0;for(const s of g.values())idx[s]=i++}
    for(const s of keys)idx[s]=idx[block[s%n].get(c[s])]
    let dims=[]
    for(let h=1;h<=2*d+2;h++){
        const W=[]
        for(let x=0;x<n;x++){
            const rows=[...block[x].values()],N=rows.length
            if(V[x].length===N){W.push(V[x]);continue}
            let piv=new Array(N)
            for(let o=0;o<2;o++){
                const X=(x>>1)+o*m
                for(const f of V[X]){
                    let z=new Int32Array(N)
                    for(let i=0;i<N;i++){
                        let s=rows[i]
                        if(out[s]===o) z[i]=(f[idx[l[s]]]+f[idx[r[s]]])%P
                    }
                    for(let i=0;i<N;i++)if(z[i]){
                        if(!piv[i]){
                            let a=inv(z[i])
                            for(let j=i;j<N;j++)z[j]=a*z[j]%P
                            piv[i]=z;break
                        }
                        let a=z[i],v=piv[i]
                        for(let j=i;j<N;j++)z[j]=(z[j]-a*v[j])%P
                    }
                }
            }
            W.push(piv.filter(Boolean))
        }
        V=W
        dims.push(V.reduce((k,t)=>k+t.length,0))
        if(dims.at(-1)===B)break
    }
    if(dims.at(-1)!==B||B!==keys.size-(d-1)*m||nodes.length!==B-2*m)throw Error('local')
    write(JSON.stringify({d,N:keys.size,Q:nodes.length,B,types2D:depth[2*d-1],depth:depth.length,dims}))
}

// Sparse exact column reduction by primitive integer operations.
function add(z,i,t){let v=(z.get(i)||0n)+t;if(v)z.set(i,v);else z.delete(i)}
function gcd(x,y){while(y){let t=x%y;x=y;y=t}return x<0n?-x:x}
function sub(x,b,j){
    const u=b.get(j),v=x.get(j)
    if(u!==1n)for(let [i,a]of x)x.set(i,a*u)
    for(let [i,a]of b)add(x,i,-v*a)
    let d=0n
    for(let a of x.values()){d=gcd(d,a);if(d===1n)break}
    if(d>1n)for(let [i,a] of x)x.set(i,a/d)
}
function basis(F){
    let R=new Map()
    for(let w of F){
        let x=new Map(w)
        while(x.size){
            let i=Infinity
            for(let j of x.keys())if(j<i)i=j
            if(R.has(i))sub(x,R.get(i),i)
            else{R.set(i,x);break}
        }
    }
    for(let i of [...R.keys()].sort((a,b)=>b-a)){
        let x=R.get(i)
        if(x.size>1)for(let j of [...x.keys()])if(j!==i&&R.has(j))sub(x,R.get(j),j)
    }
    return R
}
function dual(R,n){
    let w=Array.from({length:n},()=>[])
    for(let [i,b] of R)for(let [j,a] of b)w[j].push([i,a])
    return w
}
function build(n,fill){
    let F=new Map()
    function put(k,i,t){
        if(!F.has(k))F.set(k,new Map())
        add(F.get(k),i,t)
    }
    for(let i=0;i<n;i++)fill(put,i)
    return basis([...F.values()].sort((a,b)=>a.size-b.size))
}
function lift(T,R){
    const n=T.length,w=dual(R,n)
    return build(n,(put,i)=>{
        let [o,x,y]=T[i]
        for(let z of [x,y])for(let [j,a]of w[z])put(o*n+j,i,a)
    })
}
function mul(n,R,S){
    const w=dual(R,n),v=R===S?w:dual(S,n)
    return build(n,(put,i)=>{
        for(let [j,a]of w[i])for(let [k,b]of v[i])
            if(w!==v||j<=k)put(j*n+k,i,a*b)
    })
}
function opp(T,R){
    const n=T.length,w=dual(R,n)
    return build(n,(put,i)=>{
        let [o,x,y]=T[i]
        for(let [j,a]of w[x])for(let [k,b]of w[y])
            put((o*n+Math.max(j,k))*n+Math.min(j,k),i,a*b)
    })
}
function ranks(d,M,write,details=true){
    let T=M.nodes,n=T.length,R=new Map(T.map((_,i)=>[i,new Map([[i,1n]])])),loss=[]
    for(let i=0;i<d;i++){
        let S=lift(T,R)
        loss.push(R.size-S.size);R=S
    }
    let P=mul(n,R,R)
    if(!details)return {R,P}
    let O=opp(T,R),H=lift(T,P)
    let joint=basis([...O.values(),...H.values()]).size,triple=mul(n,P,R).size
    let s=M.c[0]
    if(O.get(s)?.size!==1||joint!==n||triple!==n||n-R.size!==(d-2)*M.m||
        n-P.size!==M.m/4-1||n-O.size!==M.m/2||n-H.size!==5*M.m/4-2)throw Error('rank')
    write(JSON.stringify({d,loss,single:R.size,ordinary:P.size,opposite:O.size,same:H.size,joint,triple}))
    return {R,P,O,H}
}
function nulls(n,B){
    let W=new Map()
    for(let i=0;i<n;i++)if(!B.has(i))W.set(i,new Map([[i,1n]]))
    for(let [i,b]of B)for(let [j,a]of b)if(j!==i){
        let w=W.get(j),p=b.get(i),q=-a*w.get(j),f=p/gcd(p,q)
        if(f!==1n)for(let [k,v]of w)w.set(k,v*f)
        w.set(i,q*f/p)
    }
    return [...W.values()]
}

// Phase I simplex in a box. Row [x ... rhs] has a positive basic coefficient.
// Every pivot is integral. A separate substitution checks the final certificate.
function solveBox(A,n,cap){
    const m=A.length,N=n+m,rows=[],piv=[],high=new Set()
    for(let i=0;i<m;i++){
        let r=A[i],q=new Map()
        for(let [j,a]of r)if(a)q.set(j===n?N:j,(r.get(n)||0n)<0n?-a:a)
        q.set(n+i,1n);piv.push(n+i);rows.push(q)
    }
    let cost=new Map()
    for(let r of rows)for(let [j,v]of r)if(j<n||j===N)add(cost,j,v)
    for(let step=0;step<20000;step++){
        let j=N
        for(let [k,v]of cost)if(k<N&&v>0n&&k<j)j=k
        if(!cost.has(N)){
            let ans=Array.from({length:n},(_,k)=>[high.has(k)?cap:0n,1n])
            for(let i=0;i<m;i++)if(piv[i]<n){
                let r=rows[i],k=piv[i],a=r.get(N)||0n,b=r.get(k)
                if(high.has(k))a=cap*b-a
                let g=gcd(a,b);ans[k]=[a/g,b/g]
            }
            return ans
        }
        if(j===N)throw Error('infeasible')
        let leave=-1,u=cap,v=j<n?1n:0n
        for(let i=0;i<m;i++){
            let r=rows[i],a=r.get(j)||0n,k=piv[i],b=r.get(N)||0n
            if(!a||(a<0n&&k>=n))continue
            if(a<0n){a=-a;b=cap*r.get(k)-b}
            if(b<0n)throw Error('range')
            if(b*v<a*u||(b*v===a*u&&(leave===-1||k<piv[leave]))){leave=i;u=b;v=a}
        }
        function flip(k){
            high.has(k)?high.delete(k):high.add(k)
            for(let r of [...rows,cost])if(r.has(k)){
                let a=r.get(k);r.set(k,-a);add(r,N,-cap*a)
            }
        }
        if(leave===-1){flip(j);continue}
        let b=rows[leave]
        if(b.get(j)<0n){
            flip(piv[leave])
            for(let [k,a]of b)b.set(k,-a)
        }
        for(let r of [...rows,cost])if(r!==b&&r.has(j))sub(r,b,j)
        piv[leave]=j
    }
    throw Error('iteration cap')
}
function certifyBox(M,R,mult,cap){
    let W=nulls(M.nodes.length,R),s=M.c[0]
    let J=[...new Set(W.flatMap(w=>[...w.keys()]))].sort((a,b)=>a-b),n=J.length
    let A=W.map(w=>{
        let r=new Map([...w].map(([i,a])=>[J.indexOf(i),a]))
        r.set(n,(w.get(s)||0n)*mult);return r
    })
    let g=solveBox(A,n,cap),b=1n
    for(let [u,v]of g){
        if(!(v>0n&&u>=0n&&u<=cap*v))throw Error('bound')
        b=b*v/gcd(b,v)
    }
    let h=new Map(g.map(([u,v],i)=>[J[i],u*(b/v)]))
    for(let w of W){
        let z=0n
        for(let [i,a]of w)z+=a*h.get(i)
        if(z!==mult*b*(w.get(s)||0n))throw Error('substitution')
    }
    return {support:n,denom:String(b),scores:[...h].map(([i,a])=>[i,String(a)])}
}

function runChecks(write,ds,full=false){
    for(let d of ds){
        const M=machine(d,full)
        write(JSON.stringify({d,full}))
        local(d,M,write)
        const {P,H}=ranks(d,M,write)
        const g=certifyBox(M,P,16n,3n),h=certifyBox(M,H,2n,1n)
        write(JSON.stringify({d,g,h}))
    }
}

function sparse(d){
 const M=machine(d),W=nulls(M.nodes.length,ranks(d,M,null,false).P),n=W.length
 const groups=new Map()
 for(let i of new Set(W.flatMap(w=>[...w.keys()]))){
  let a=W.map(w=>w.get(i)||0n),g=a.reduce(gcd,0n);if(a.find(x=>x)<0n)g=-g
  let key=a.map(x=>x/g).join(',')
  if(!groups.has(key))groups.set(key,{row:new Map(a.flatMap((x,j)=>x?[[j,x/g]]:[])),ids:[]})
  groups.get(key).ids.push(i)
 }
 const G=[...groups.values()].sort((a,b)=>b.ids.length-a.ids.length),hits=[]
 let count=0
 function visit(i,left,R,ids){
   if(R.size===n)return
   if(i===G.length){hits.push([ids,n-R.size]);return}
   let {row,ids:z}=G[i]
   if(z.length<=left)visit(i+1,left-z.length,R,ids.concat(z))
   let x=new Map(row)
   while(x.size){let j=Math.min(...x.keys());if(!R.has(j)){R.set(j,x);visit(i+1,left,R,ids);R.delete(j);return}sub(x,R.get(j),j)}
   visit(i+1,left,R,ids)
 }
 visit(0,6,new Map(),[])
 const v=[8,0,12*M.n,2+5*M.n,6*M.n,4+6*M.n].map(i=>M.c[i])
 if(hits.length!==1||hits[0][1]!==1||hits[0][0].length!==6||!v.every(i=>hits[0][0].includes(i)))throw Error('failed')
 const a=[1n,3n,-4n,12n,-6n,-6n],b=new Map(v.map((s,i)=>[s,a[i]]))
 if(basis([...W,b]).size!==n)throw Error('witness')
 let sizes=[1,0,0,0,0,0,0];for(let z of G)for(let k=6;k>=z.ids.length;k--)sizes[k]+=sizes[k-z.ids.length]
 return {d,classes:G.length,possible:sizes.reduce((x,y)=>x+y)-1,hits,canonical:v}
}
for(let d=4;d<=8;d++)console.log(JSON.stringify(sparse(d)))

