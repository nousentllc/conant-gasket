"""Produce witnesses only. All checked by Lean. No library dependencies."""
from pathlib import Path
import json
def pack(a,w=12):
    assert all(0<=x<2**w for x in a)
    return hex(sum(int(x)<<(w*i) for i,x in enumerate(a)))
def sorter(a):
    ii=sorted(range(len(a)),key=a.__getitem__)
    assert len(set(a))==len(a)
    inv=[0]*len(ii)
    for i,k in enumerate(ii):inv[k]=i
    return '⟨'+pack(inv)+','+pack(ii)+'⟩'
def cut(s,d,e):
    j,x=s
    m=[85,51,15][j]
    a,b=x[j]&m,(x[j]>>(1<<j))&m
    u=[(y&m)*(1+(e<<(1<<j))) for y in x]
    u[(j+d)%3]^=(a^b if e else b|(b<<(1<<j)))
    return (j+1)%3,tuple(u)
def machine(d):
    X=[(0,(1,1,1))]
    I={X[0]:0}
    E=[];P=[0]
    for i,s in enumerate(X):
        r=[]
        for e in range(2):
            y=cut(s,d,e)
            if y not in I:
                I[y]=len(X);X.append(y);P.append(i)
            r.append(I[y])
        E.append(r)
    return X,E,P
def raw(d):
    X,E,P=machine(d)
    phases=[x[0] for x in X]
    words=[a+256*b+65536*c for j,(a,b,c) in X]
    args=[str(len(X)),str(phases.count(0)),pack(phases,2),pack(words,24),pack([e[0] for e in E]),pack([e[1] for e in E]),pack(P),sorter([p*16777216+w for p,w in zip(phases,words)])]
    return 'def g : Graph := ⟨\n  '+',\n  '.join(args)+'⟩\n' + f'theorem closed : valid {d} g = true := by decide +kernel\n'
def write(name,d,imports,body):
    Path(name+'.lean').write_text(''.join('import '+k+'\n' for k in imports)+f'namespace Atlas.D{d}\nset_option maxRecDepth 16000\nset_option maxHeartbeats 200000000\n'+body+f'end Atlas.D{d}\n')
if __name__=='__main__':
    for d in (2,1):write('Raw'+str(d),d,['Table'],raw(d))
def labels(d,s):
    X,E,_=machine(d)
    N=len(X)
    C=[2*j+(x[j]&1) for j,x in X]
    t=[0]*N
    while True:
        tr={}
        def pair(x,y):return sorted((x,y)) if s else (x,y)
        a=[tr.setdefault((c,*pair(t[x],t[y])),len(tr)) for c,(x,y) in zip(C,E)]
        if t==a:break
        t=a
    order=sorted(range(len(tr)),key=lambda i:X[t.index(i)][0])
    rev={i:k for k,i in enumerate(order)}
    t=[rev[i] for i in t]
    reps=[t.index(i) for i in range(len(tr))]
    colors=[C[i] for i in reps]
    L,R=map(list,zip(*(pair(t[E[i][0]],t[E[i][1]]) for i in reps)))
    hist=[]
    prev=[0]*len(tr)
    for k in range(10):
        def key(c,x,y):
            x,y=pair(x,y)
            return (c*8191+x*65537+y*131071+x*y*17)%4294967291
        prev=[key(c,prev[x],prev[y]) for c,x,y in zip(colors,L,R)]
        hist.insert(0,pack(prev,32))
        if len(set(prev))==len(prev):break
    width=sum(c<2 for c in colors)
    print(d,s,len(tr),width,len(hist),flush=True)
    args=[str(len(tr)),str(width),pack(t),pack(reps),pack(colors,3),pack(L),pack(R),sorter(prev),'[\n'+',\n'.join(hist)+']']
    name='free' if s else 'ordered'
    return ('def '+name+' : Types := ⟨\n  '+',\n  '.join(args)+'⟩\n' +
      f'theorem {name}OK : good g {str(s).lower()} {name} = true := by decide +kernel\n'),(t,reps,L,R)
if __name__=='__main__':
    for d in (2,1):
        write('Label'+str(d),d,['Types','Raw'+str(d)],labels(d,False)[0]+labels(d,True)[0])
def specimen(d):
    E,S=json.loads(Path(f'../15-lineage/evidence/graph{d}.json').read_text())
    z=138 if d==1 else len(E)
    h=[int(i!=z) for i in range(len(E))]
    for _ in range(80 if d==1 else 0):h=[sum(h[j] for j in r) for r in E]
    q=10**11
    b=[(q*sum(h[j] for j in r),v) for r,v in zip(E,h) if v]
    lo=min(x//y for x,y in b)
    hi=max((x+y-1)//y for x,y in b)
    def paths(reverse,k):
        p={0:0}
        for t in range(k):
            pairs=[(j,i,u) if reverse else (i,j,u) for i,r in enumerate(E) for u,j in enumerate(r)]
            p={j:(p[i]*8+u if reverse else p[i]+(u<<(t*3))) for i,j,u in pairs if i in p}
        return pack([p[i] if i!=z else 0 for i in range(len(E))],3*k)
    args=['g','ordered','free',str(z),paths(False,7),paths(True,4),pack(h,256),str(lo),str(hi)]
    return 'def spec : Sample := ⟨\n  '+',\n  '.join(args)+'⟩\ntheorem fit : witness spec = true := by decide +kernel\n'
if __name__=='__main__':
    for d in (1,2):write('Model'+str(d),d,['Signals'],specimen(d))
