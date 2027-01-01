from u1 import group
from ranks import basis,prod,same,sweep,pairs
def build(D):
    m=1<<D
    mask=sum(1<<i for i in range(0,m,2))
    def rot(x):
        return sum((x>>a&1)<<((a>>1)|((a&1)<<(D-1))) for a in range(m))
    def cut(s,e):
        a=s[0]&mask;b=(s[0]>>1)&mask
        v=[(x&mask)*(1+2*e) for x in s]
        v[1]^=b^a if e else 3*b
        return tuple(rot(x) for x in v[1:]+v[:1])
    X=[(1,)*D];lookup={X[0]:0};T=[]
    for s in X:
        row=[]
        for e in (0,1):
            y=cut(s,e)
            if y not in lookup:lookup[y]=len(X);X.append(y)
            row.append(lookup[y])
        T.append((s[0]&1,*row))
    for free in (False,True):
        q=[0]*len(T)
        while True:
            A=[(o,*sorted((q[i],q[j]))) if free else (o,q[i],q[j]) for o,i,j in T]
            w=group(A)
            if w==q:break
            q=w
        C=list(dict.fromkeys(A))
        print('D',D,'free',free,'raw',len(T),'classes',len(C),flush=True)
    return C
if __name__=='__main__':
    for D in (2,3,4):
        C=build(D);n=len(C)
        A=[[(o,i),(o,j)] for o,i,j in C]
        B=[[1]*n]
        for t in range(1,26):
            V=sweep(A,B)
            print(t,same(V),len(V),flush=True)
            if len(B)==len(V):break
            B=V
