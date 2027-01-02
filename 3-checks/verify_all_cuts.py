#!/usr/bin/env python3
"""The finite checks behind Theorem 8.23: for b = 6, 10, 14, ... the bubbles thin out to nothing.

Everything is computed from the pen rule in exact arithmetic (fractions for tau, integers modulo 2^90
for the scaled operators). Written by Claude. all_cuts_certificate.json is Gemini's certificate; the
last part compares it with the values found here. Standard library only; about fifteen seconds.
Exits nonzero on failure.
"""
from fractions import Fraction as Q
from math import comb, ceil
import json, os, sys, time
M=90; MOD=1<<M; t0=time.time(); bad=[]
c2=lambda a:a*(a-1)//2
def v2(x):
    x%=MOD
    return M if x==0 else (x&-x).bit_length()-1
def report(name,ok):
    print('ok  ' if ok else 'FAIL',name,f'[{time.time()-t0:.0f}s]',flush=True)
    if not ok: bad.append(name)
def polymul(p,q,n):
    r=[0]*(n+1)
    for i,x in enumerate(p):
        if x:
            for j,y in enumerate(q[:n+1-i]): r[i+j]+=x*y
    return r
class Rule:
    """Scaled matrices of J_e and S_e (rows: output index, columns: input index) and the series tau."""
    def __init__(s,b,N):
        s.b,s.N=b,N; n=N+2; g=[0]+[comb(b,k) for k in range(1,n+1)]; s.pw=[[1]+[0]*n]; s.c={}
        for _ in range(n+1): s.pw.append(polymul(s.pw[-1],g,n))
    def kap(s,e,i,j): return sum(comb(e,t)*s.pw[i][j-t] for t in range(min(e,j)+1))      # coefficient of l^j in (1+l)^e G^i
    def mat(s,f,e):
        if (f,e) not in s.c:
            h=(lambda k,a:s.kap(e,k,a)) if f=='S' else (lambda k,a:s.kap(e,k,a+1)-(s.kap(e,k-1,a) if k else 0))
            out=[]
            for a in range(s.N+1):
                row=[Q(h(k,a))*Q(2)**(c2(a)-c2(k)) for k in range(s.N+1)]; assert all(x.denominator==1 for x in row)
                out.append([int(x)%MOD for x in row])
            s.c[f,e]=out
        return s.c[f,e]
    def J(s,e): return s.mat('J',e)
    def S(s,e): return s.mat('S',e)
    def tau(s):
        N,b=s.N,s.b; bn=[Q(1)]
        for k in range(1,N+2): bn.append(bn[-1]*(Q(1,b)-k+1)/k)
        sb=[Q(0)]+bn[1:N+1]; den=[-x for x in bn[1:N+2]]; den[0]+=1; inv=[1/den[0]]
        for n in range(1,N+1): inv.append(-sum(den[k]*inv[n-k] for k in range(1,n+1))/den[0])
        eps=polymul(sb,inv,N)[:N+1]; P=[[Q(1)]+[Q(0)]*N]
        for _ in range(N): P.append(polymul(P[-1],sb,N)[:N+1])
        zero=lambda:[[Q(0)]*(N+1) for _ in range(N+1)]; t=zero()
        while True:                                                   # t = eps - eps*t(y,x^(1/b))*t
            G=[[sum(P[q][i]*t[j][q] for q in range(i+1) if t[j][q]) for j in range(N+1)] for i in range(N+1)]
            EG=[[sum(eps[p]*G[i-p][j] for p in range(i+1)) for j in range(N+1)] for i in range(N+1)]
            new=zero()
            for p in range(N+1):
                new[p][0]+=eps[p]
                for q in range(N+1):
                    if EG[p][q]:
                        for i in range(N+1-p):
                            for j in range(N+1-q):
                                if t[i][j]: new[i+p][j+q]-=EG[p][q]*t[i][j]
            if new==t: break
            t=new
        conv=lambda x:x.numerator*pow(x.denominator,-1,MOD)%MOD
        s.t=[[conv(t[i][j]*Q(2)**(c2(i)+c2(j))) for j in range(N+1)] for i in range(N+1)]; return s.t
def mul(A,B,N):
    R=[[0]*(N+1) for _ in range(N+1)]
    for p in range(N+1):
        for q in range(N+1):
            x=A[p][q]
            if x:
                for i in range(p,N+1):
                    for j in range(q,N+1):
                        y=B[i-p][j-q]
                        if y: R[i][j]=(R[i][j]+(x*y<<(p*(i-p)+q*(j-q))))%MOD
    return R
def ax(m,F): n=len(F); return [[sum(m[i][k]*F[k][j] for k in range(n) if m[i][k])%MOD for j in range(n)] for i in range(n)]
def ay(m,F): n=len(F); return [[sum(m[j][k]*F[i][k] for k in range(n) if m[j][k])%MOD for j in range(n)] for i in range(n)]
def T(r,e,f,F):
    A=ax(r.J(e),F); B=ay(r.J(f),A); C=ay(r.S(f),ax(r.S(e),F)); D=mul(r.t,ay(r.S(f),A),r.N); n=r.N+1
    return [[(B[i][j]+C[i][j]+D[i][j])%MOD for j in range(n)] for i in range(n)]
def const(r,e,f,F):                 # the constant term of T(r,e,f,F); tau has none
    n=r.N+1; J,K,S,U=r.J(e)[0],r.J(f)[0],r.S(e)[0],r.S(f)[0]
    return sum((J[i]*K[j]+S[i]*U[j])*F[i][j] for i in range(n) for j in range(n))%MOD
def unit(i,j,N): return [[int((a,c)==(i,j)) for c in range(N+1)] for a in range(N+1)]
def lin(*L): n=len(L[0][1]); return [[sum(c*F[i][j] for c,F in L)%MOD for j in range(n)] for i in range(n)]

# 1. the operators against the pen rule: all cells two levels below the blank page
for b in (6,10,14):
    P=[[1]]; R=[[1]]
    for _ in range(2):
        n=len(P); m=b*n; X=[[0]*n for _ in range(n)]
        for p in range(1,n): X[p]=[X[p-1][q]+P[p-1][q] for q in range(n)]
        V=[[R[p//b][q]+(b-1)*X[p//b][q]+p%b*P[p//b][q] for q in range(n)] for p in range(m)]
        P2=[[0]*m for _ in range(m)]
        for p in range(m):
            run=0
            for q in range(n):
                for f in range(b): P2[p][b*q+f]=P[p//b][q]+(b-1)*run+f*V[p][q]
                run+=V[p][q]
        P,R=P2,[[V[p][q//b] for q in range(m)] for p in range(m)]
    r=Rule(b,3); F0=[row[:] for row in r.tau()]; F0[0][0]+=1; ok=True
    for e in range(b):
        for f in range(b):
            F=T(r,e,f,F0)
            ok&=all(const(r,g,h,F)==P[b*e+g][b*f+h] for g in range(b) for h in range(b))
    report(f'b={b}: constant terms are the colours drawn by the pen rule, all {b**4} cells',ok)

# 2. entries of J and S: (i), (ii), (iii), and the factor 4 in row 3 for digits up to 3
ok=True
for b in range(6,38,4):
    r=Rule(b,12)
    for e in range(b):
        J,S=r.J(e),r.S(e)
        ok&=all(J[a][a+1]==(b-1)*(b//2)**a%MOD and not any(J[a][a+2:]) for a in range(12))
        ok&=all(v2(J[a][a])>=a-2 and all(v2(J[a][k])>=a-1 for k in range(a)) and all(v2(S[a][k])>=a for k in range(a+1)) for a in range(3,12))
        ok&=[x%2 for x in J[2]]==[0,0,1,1]+[0]*9
        if e<4: ok&=all(x%4==0 for x in J[3][:4])
report('entries of J and S, b = 6..34, all digits, indices up to 11',ok)

# 3. the seven pairs of words
LOCK={'0100':('01','21'),'0111':('00','11'),'1000':('201','221'),'1100':('301','321'),'0011':('001','021'),'1011':('001','021'),'1111':('101','121')}
ok=True
for b in range(6,38,4):
    r=Rule(b,8)
    for s,ws in LOCK.items():
        out=[]
        for w in ws:
            x=[int(c) for c in s]+[0]*5
            for c in w: x=[sum(r.J(int(c))[a][k]*x[k] for k in range(9))%MOD for a in range(9)]
            out.append(x)
        ok&=all(y%2==0 for x in out for y in x) and (sum(out[0][2:])-sum(out[1][2:]))%4==2
report('the seven pairs of words, b = 6..34 (the period needed is 16)',ok)

# 4. tau: divisible by 2^(max(p,q)-3), for every b.  This is now proved, in a stronger form, by hand and in Lean (46-all-cuts, Uriel)
bound=lambda p,q:ceil(Q(c2(p)+c2(q)-2*p-q+2)-Q(p*q,2))
short=[(p,q) for p in range(1,80) for q in range(80) if max(p,q)>=4 and bound(p,q)<max(p,q)-3]
report(f'the bound on the denominators leaves {len(short)} pairs',len(short)==56 and max(map(max,short))==10)
ok=ok2=True; tab={}
for b in range(6,262,4):                                            # all residues 2 mod 4 modulo 256
    t=Rule(b,10).tau(); ok&=all(v2(t[p][q])>=max(p,q)-3 for p,q in short); tab[b]=t
for b in range(262,518,4): tab[b]=Rule(b,10).tau()                     # shifts by 256, for j = 7 (Uriel saw that they were missing)
for j in range(2,8): ok2&=any(b+2**(j+1) in tab for b in tab) and all((tab[b][p][q]-tab[b+2**(j+1)][p][q])%2**j==0 for b in tab if b+2**(j+1) in tab for p in range(11) for q in range(11))
report('those pairs, for the 64 residues of b modulo 256',ok); report('b = b\' mod 2^(j+1) gives the same tau mod 2^j, j = 2..7',ok2)

# 5. the corner: D, the fixed series psi*, and the finite check, with Gemini's certificate beside it
here=os.path.dirname(os.path.abspath(__file__)); C=json.load(open(os.path.join(here,'all_cuts_certificate.json')))
K=C['step4_corner_lemma_finite_check_F']['classes_mod_16']; L=C['step2_1d_universal_survival']['J_scaled_mod4_8x8_by_b_mod_8']
N=7; okD=okp=okF=okC=True
for b in range(6,38,4):
    r=Rule(b,N); r.tau(); be=b-1; inv=pow(be,-1,MOD); g=b*inv%MOD
    D=lambda F:lin((1,T(r,1,1,F)),(-1,T(r,1,0,F)),(-1,T(r,0,1,F)),(1,T(r,0,0,F)))
    for i in range(N-1):
        for j in range(N-1):
            X=D(unit(i,j,N)); low=(X[0][0],X[0][1],X[1][0],X[1][1])
            okD&=not any(X[a][c] for a in range(N) for c in range(N) if a<i or c<j)
            if max(i,j)>1: okD&=all(x%2==0 for row in X[:N] for x in row[:N])
            else: okD&=low=={(0,0):(1,0,0,g),(0,1):(0,be,0,0),(1,0):(0,0,be,0),(1,1):(0,0,0,be*be)}[i,j]
    F=lin((b-2,unit(0,0,N)),(-inv,unit(1,1,N)))
    for _ in range(70): F=D(F)
    X=D(F); okp&=all((X[i][j]-F[i][j])%2**60==0 for i in range(N) for j in range(N)) and (F[0][0],F[0][1],F[1][0])==(b-2,0,0) and (F[1][1]+inv)%MOD==0
    c=K[str(b%16)]; six=lambda A:[[A[i][j]%8 for j in range(6)] for i in range(6)]
    okC&=six(F)==c['psi_star_mod8_6x6'] and six(r.t)==c['tau_scaled_mod8_6x6']
    okC&=all(six(r.J(e))==c['J_scaled_mod8_6x6'][str(e)] and six(r.S(e))==c['S_scaled_mod8_6x6'][str(e)] for e in (0,1))
    okC&=all([[x%4 for x in row] for row in r.J(e)]==L[str(b%8)][str(e)] for e in range(4))
    for e,f in ([(0,1),(0,1),(1,1),(1,0)] if b%8==6 else [(0,1),(0,1),(1,1),(0,1),(1,1)]): F=T(r,e,f,F)
    Z=six(F); okC&=Z==c['sigma_mod8_6x6']
    okF&=all(x%4==0 for row in Z for x in row) and sum(Z[i][j] for i in range(2,6) for j in range(2,6))%8==4
report('D on the corner; it never lowers an index and halves the rest',okD); report('the fixed series psi*',okp)
report('the finite check of Step 6, b = 6..34 (the period needed is 32)',okF); report("Gemini's certificate agrees in every entry",okC)

# 6. modulo 2: the square, the parity, and the address of eight levels from Theorem 8.18
N=5; ref=None; ok=ok2=ok3=True; word=[(0,0),(0,0),(1,0),(0,1),(0,1),(1,1),(0,0),(1,0)]
for b in range(2,38,4):
    r=Rule(b,N); r.tau(); m={}
    for e in range(min(b,8)):
        for f in range(min(b,8)):
            A=[]
            for i in range(4):
                for j in range(4):
                    F=[[x%2 for x in row[:N]] for row in T(r,e,f,unit(i,j,N))[:N]]
                    ok&=not any(F[a][c] for a in range(N) for c in range(N) if max(a,c)>3) and (F[2][2]+F[2][3]+F[3][2]+F[3][3])%2==int(min(i,j)>=2)
                    A.append([F[a][c] for a in range(4) for c in range(4)])
            m[e,f]=A
    q={k:m[k] for k in ((0,0),(0,1),(1,0),(1,1))}; ref=ref or q; ok2&=q==ref; im=[]
    for k in range(16):
        x=[int(k==n) for n in range(16)]
        for d in word: x=[sum(x[n]*q[d][n][a] for n in range(16))%2 for a in range(16)]
        im.append(tuple(x))
    o=[k for k in range(16) if k//4>=2 and k%4>=2]; ok3&=all(not any(im[k]) for k in range(16) if k not in o) and len({im[k] for k in o})==1
report('modulo 2 the 4x4 square is closed and the parity is conserved',ok); report('digits 0 and 1: the same matrices as for b = 2',ok2)
report('the address of eight levels kills every state with even parity',ok3)

# 7. v can rise by 2 and by 3 (the rises by 3 are Gemini's)
for b,w,d in ((6,[(1,2),(0,0),(3,1)],2),(6,[(5,0),(3,1),(2,4),(0,1)],2),(10,[(6,3),(8,9),(5,0)],2),(14,[(2,5),(11,12),(1,1)],2),
              (6,[(1,4),(2,2),(4,2),(3,3),(1,1)],3),(10,[(0,6),(3,0),(9,5)],3),(14,[(4,10),(7,2),(5,1)],3)):
    N=12; r=Rule(b,N); F=[row[:] for row in r.tau()]; F[0][0]+=1; v=[0]
    for e,f in w: F=T(r,e,f,F); v.append(min(v2(F[i][j]) for i in range(N-len(w)) for j in range(N-len(w))))
    report(f'b={b}, digits {w}: v = {v}',v[-1]-v[-2]==d)
print('all checks passed' if not bad else f'FAILED: {bad}'); sys.exit(bool(bad))
