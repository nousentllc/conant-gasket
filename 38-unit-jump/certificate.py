"""Writes RiseCertData.lean from Uriel's rules.json: explicit multipliers for every implication of R22. Needs numpy."""
import json,numpy as np,time
from tables_window import M,q,L,LL
J=[c for c in range(49) if q[c]<=5]; qq=np.array([q[c] for c in J]); n=len(J); assert n==30
Z=[i for i in range(n) if qq[i]==0]; assert len(Z)==11
T=[(M[d][np.ix_(J,J)]%64).astype(np.int64) for d in range(4)]
D=[2,18,576,578,594,1728,1730,1746]; Y=[0]+D
rules={tuple(map(int,k.split(','))):np.array(v,dtype=np.int64)%32 for k,v in json.load(open('../37-first-double-jump/uriel-r22/rules.json'))['rules'].items()}
rules={k:v[(v!=0).any(1)] for k,v in rules.items()}
print({k:len(v) for k,v in rules.items()})
bits=lambda a:np.array([a>>i&1 for i in range(11)])
I=np.zeros((11,n),dtype=np.int64); I[range(11),Z]=1
val=lambda x:(x&-x).bit_length()-1
class Solver:
    """x*R = b (mod 64); R rows = generators (multipliers limited by their scaling already inside R)"""
    def __init__(s,R):
        R=R%64; m,c=R.shape; H=np.hstack([R,np.eye(m,dtype=np.int64)]); s.c=c; s.piv=[]
        for j in range(c):
            while H[:,j].any():
                nz=np.flatnonzero(H[:,j]); i=min(nz,key=lambda i:val(int(H[i,j]))); g=1<<val(int(H[i,j]))
                u=H[i]*pow(int(H[i,j]//g),-1,64)%64
                H=(H-H[:,j:j+1]//g*u)%64; H[i]=u*(64//g)%64; s.piv.append((j,g,u)); break
    def solve(s,b):
        V=np.concatenate([b%64,np.zeros(0,dtype=np.int64)]); x=0
        for j,g,u in s.piv:
            if V[j]%g: return None
            f=V[j]//g; V=(V-f*u[:s.c])%64; x=(x+f*u[s.c:])%64
        return None if V.any() else (x if not isinstance(x,int) else None)
w=(1<<qq)
def enc(s,r,e): return sum(int(v)<<(3*i) for i,v in enumerate(list(r%8)+list(s%4)+list(e%2)))
nrows=0
def chk(Au,At,Ad,a,y,g,N):
    r=np.array([N>>(3*i)&7 for i in range(11)]); s=np.array([N>>(3*i)&7 for i in range(11,22)]); e=np.array([N>>(3*i)&7 for i in range(22,33)])
    V=(g+8*r@Ad[Z]+16*s@I)%64; W=(V@At+32*e@I)%64; U=W@Au%64
    return not (U*w%64).any(), (s@bits(a)+r@bits(y))%2
def entry(u,t):
    global nrows; cells=[]
    for a in D:
        for d in range(4):
            # row j -> (row on m scaled by profile)
            base=np.vstack([8*T[d][Z],16*I])@T[t]
            R=np.vstack([base@T[u],32*T[u][Z]])*w%64
            for y in Y:
                con=32*np.concatenate([bits(y),bits(a),0*bits(a)])%64
                S=Solver(np.hstack([R,con[:,None]]))
                x=S.solve(np.concatenate([np.zeros(n,dtype=np.int64),[32]]))
                key=(a,d,y)
                def pack(x): return enc(x[11:22],x[:11],x[22:33])
                if x is None:
                    assert key in rules,(u,t,key); cell=[]
                    for row in rules[key]:
                        g=row[:n]; b=np.concatenate([-(g@T[t]@T[u])*w,[2*row[n]]])
                        x=S.solve(b); assert x is not None,(u,t,key,'goal')
                        N=pack(x); ok,K=chk(T[u],T[t],T[d],a,y,g,N); assert ok and (32*K-2*row[n])%64==0,(u,t,key)
                        cell.append(N)
                else:
                    N=pack(x); ok,K=chk(T[u],T[t],T[d],a,y,0*I[0],N); assert ok and K==1
                    cell=[N]
                nrows+=len(cell); cells.append(cell)
    return cells
def steps():
    global nrows; out=[]
    for (a,d0,b),Lr in rules.items():
        cells=[]; m=len(Lr)
        for d in range(4):
            base=np.vstack([8*T[d][Z],16*I])@T[d0]
            R=np.vstack([base,32*I,2*Lr[:,:n]])*w%64
            for y in Y:
                con=np.concatenate([32*bits(y),32*bits(b),32*bits(a),-2*Lr[:,n]])%64
                S=Solver(np.hstack([R,con[:,None]])); key=(b,d,y)
                f0=S.solve(np.concatenate([0*I[0],[32]]))
                def one(g,c):
                    x=S.solve(np.concatenate([-(g@T[d0])*w,[c]])); assert x is not None,((a,d0,b),key)
                    N=enc(x[11:22],x[:11],x[22:33]); ell=[int(v)%32 for v in x[33:]]
                    return (N,ell)
                if f0 is None: assert key in rules; cell=[one(r[:n],2*r[n]) for r in rules[key]]
                else: cell=[one(0*I[0],32)]
                nrows+=len(cell); cells.append(cell)
        out.append(cells)
    return out
def back(u,d):
    R=np.vstack([8*T[d][Z],16*I])@T[u]*w%64
    # all (r,s) with r in 0..3, s in 0..1 giving zero; we want generators of relations: brute kernel via Solver structure
    S=[]; m,c=R.shape; H=np.hstack([R,np.eye(m,dtype=np.int64)])
    for j in range(c):
        while H[:,j].any():
            i=min(np.flatnonzero(H[:,j]),key=lambda i:val(int(H[i,j]))); g=1<<val(int(H[i,j])); uu=H[i]*pow(int(H[i,j]//g),-1,64)%64
            H=(H-H[:,j:j+1]//g*uu)%64; H[i]=uu*(64//g)%64; break
    rel=set()
    for h in H:
        x=h[c:]; r=x[:11]%8; s=x[11:]%4
        if not ((r%2).any() or (s%2).any()): continue
        assert not (((8*r@T[d][Z]+16*s@I)@T[u])*w%64).any()
        rel.add((enc(s,r,0*s)))
    rel=sorted(rel)
    pr=lambda N:(sum((N>>(3*i)&1)<<i for i in range(11)),sum((N>>(3*i)&1)<<(i-11) for i in range(11,22)))
    # drop redundant over F2
    B=[];keep=[]
    for N in rel:
        rr,ss=pr(N); v=rr|ss<<11
        for b in B: v=min(v,v^b)
        if v: B.append(v); keep.append(N)
    par=lambda z:bin(z).count('1')&1
    for a in range(2048):
        for y in Y:
            if all((par(pr(N)[0]&y)^par(pr(N)[1]&a))==0 for N in keep): assert a in Y,(u,d,a,y)
    return keep
if __name__=='__main__':
    t0=time.time(); E={(u,t):entry(u,t) for u in range(4) for t in range(4)}; print('entry rows',nrows,time.time()-t0)
    St=steps(); print('rows',nrows); Bk=[[back(u,d) for d in range(4)] for u in range(4)]; print('separators',[[len(x) for x in r] for r in Bk],time.time()-t0)
    s='import RiseWindow\nset_option maxRecDepth 100000\nnamespace UnitStep\n'
    s+=f'def posJ : List ℕ := {L(J)}\ndef posZ : List ℕ := {L(Z)}\n'
    for d in range(4): s+=f'def t{d} : List (List ℕ) := {LL(T[d].tolist())}\n'
    s+=f'def unitZ : List (List ℕ) := {LL(I.tolist())}\n'
    s+='/-- the twelve triples (parity before, digit, parity after) with their equations modulo 32; the last list holds the constants -/\n'
    s+='def rules : List ((ℕ × ℕ × ℕ) × List (List ℕ × ℕ)) := ['+',\n  '.join(f'(({Y.index(a)},{d},{Y.index(b)}),['+',\n    '.join(f'({L(r[:n].tolist())},{r[n]})' for r in v)+'])' for (a,d,b),v in rules.items())+']\n'
    HH={(t,u):T[t]@T[u]%64 for t in range(4) for u in range(4)}; GG={(d,t):T[d][Z]@T[t]%64 for d in range(4) for t in range(4)}
    for (t,u),m_ in HH.items(): s+=f'def h{t}{u} : List (List ℕ) := {LL(m_.tolist())}\n'
    for (d,t),m_ in GG.items(): s+=f'def g{d}{t} : List (List ℕ) := {LL(m_.tolist())}\n'
    for (d,t),m_ in GG.items():
        for u in range(4): s+=f'def f{d}{t}{u} : List (List ℕ) := {LL((m_@T[u]%64).tolist())}\n'
    def nest(nm,k): return '['+','.join(nest(nm+str(i),k-1) for i in range(4))+']' if k else nm
    s+=f'def hT : List (List (List (List ℕ))) := {nest("h",2)}\ndef gT : List (List (List (List ℕ))) := {nest("g",2)}\ndef fT : List (List (List (List (List ℕ)))) := {nest("f",3)}\n'
    for (u,t),c in E.items(): s+=f'def e{u}{t} : List (List ℕ) := {LL(c)}\n'
    s+=f'/-- parity 0 and the eight parities that a run of rises can have -/\ndef labels : List (List ℕ) := {LL([bits(y).tolist() for y in Y])}\n'
    s+='def sep : List (List (List ℕ)) := ['+',\n  '.join(LL(r) for r in Bk)+']\n'
    s+='def stepL : List (List (List (ℕ × List ℕ))) := ['+',\n  '.join('['+',\n   '.join('['+','.join(f'({N},{L(l)})' for N,l in cell)+']' for cell in c)+']' for c in St)+']\n'
    open('RiseCertData.lean','w').write(s+'end UnitStep\n'); print(len(s))
