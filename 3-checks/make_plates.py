"""Draws the nine new plates of the visual appendix and the two maps used in the text (plate_gasket, plate_facets).
Needs numpy, scipy, matplotlib.  Run: python3 make_plates.py [folder]      (about a minute; default folder: plates)

Everything shown is computed here from the pen rule or from the running sums; nothing is drawn by hand.
"""
import os, sys, time
from collections import Counter, defaultdict
from fractions import Fraction as Fr
from pathlib import Path
import numpy as np
import matplotlib; matplotlib.use("Agg")
import matplotlib.pyplot as plt
from matplotlib.lines import Line2D
from matplotlib.patches import Patch
from verify_classification import system, simulate, transfer

OUT = Path(sys.argv[1] if len(sys.argv) > 1 else "plates"); OUT.mkdir(parents=True, exist_ok=True); t0 = time.time()
plt.rcParams.update({"font.size": 9, "axes.titlesize": 9, "axes.labelsize": 9, "legend.fontsize": 8, "legend.title_fontsize": 8, "xtick.labelsize": 7, "ytick.labelsize": 7,
                     "axes.titlelocation": "left", "legend.frameon": False, "axes.spines.top": False, "axes.spines.right": False, "savefig.dpi": 400, "savefig.bbox": "tight"})
def set_frame(a, style):
    for s in a.spines.values(): s.set_visible(style == "boxed")

# ---------- data: the 81 states, the nine classes, growth of the white part
def child(c,e,f):
    v,h,P,R,XP,YP,YR,XYP=c; T=(R+XP+e*P)%2; YT=(YR+XYP+e*YP)%2
    return ((v if e==0 else P),(h if f==0 else T),(P+YT+f*T)%2,T,(XYP+f*XP+e*(P+YR+XYP+f*(R+XP)))%2,(YT+f*(P+YT))%2,f*T%2,(XYP+f*XYP+e*(YR+XYP+f*(P+YR+XYP)))%2)
root=(1,1,1,1,0,0,0,0); st=[root]; ix={root:0}; ch=[]
for s in st:
    r=[]
    for e in (0,1):
        for f in (0,1):
            t=child(s,e,f)
            if t not in ix: ix[t]=len(st); st.append(t)
            r.append(ix[t])
    ch.append(r)
ch=np.array(ch); dead=np.array([not any(s[2:]) for s in st]); print("states:",len(st),"crossed:",int((~dead).sum()))
# nine classes
lab=np.where(dead,0,1)
while True:
    sig={}; new=np.array([sig.setdefault((0,) if dead[i] else (1,int(lab[i]),tuple(sorted(lab[ch[i]]))),len(sig)) for i in range(len(st))])
    if len(set(new))==len(set(lab)): break
    lab=new
A=np.array([[np.sum(ch[i]==j) for j in range(len(st))] for i in range(len(st))],float); L=np.where(~dead)[0]; M77=A[np.ix_(L,L)]; tau=np.zeros(len(st)); tau[L]=np.linalg.solve(np.eye(len(L))-M77/4,np.ones(len(L)))
waits=sorted({round(x,6) for x in tau[L]}); cls=np.full(len(st),-1); 
for i in L: cls[i]=waits.index(round(tau[i],6))
print("classes:",len(waits),[str(Fr(w).limit_denominator(38)) for w in waits],"states in each:",[int((cls==k).sum()) for k in range(9)])
def grid(n):
    G=np.array([[0]])
    for _ in range(n):
        H=np.zeros((2*len(G),)*2,int)
        for k,(e,f) in enumerate(((0,0),(0,1),(1,0),(1,1))): H[e::2,f::2]=ch[G,k]
        G=H
    return G
G9=grid(9); share=[float((cls[G9]==k).mean()) for k in range(-1,9)]; print("level 9: white",round(share[0],4),"classes",[round(x,4) for x in share[1:]])
ev=np.linalg.eigvals(M77); print("largest eigenvalue:",max(ev.real))
# growth of the blank share with 2,4,8,16 colours: random descent, exact test at each level
def val2(a,k): a%=2**k; return k if a==0 else (a&-a).bit_length()-1
def reduce_rows(A_,k):
    A_=np.array(A_)%2**k; out=[]
    for c in range(A_.shape[1]):
        nz=np.nonzero(A_[:,c])[0] if len(A_) else []
        if not len(nz): continue
        i=min(nz,key=lambda i:val2(int(A_[i,c]),k)); w=val2(int(A_[i,c]),k); p=A_[i]*pow(int(A_[i,c])>>w,-1,2**k)%2**k; A_=np.delete(A_,i,0)
        A_=(A_-np.outer(A_[:,c]>>w,p))%2**k; out.append(p); e=p*2**(k-w)%2**k
        A_=np.vstack([A_,e]) if e.any() else A_; A_=A_[A_.any(1)]
    return np.array(out)
def setup(k):
    K=max(k+1,2); Ms,leak=system(2,2**k,K); assert leak==0; I=[(t,i,j) for t in (0,1) for i in range(K+1) for j in range(K+1)]; at={x:n for n,x in enumerate(I)}; Ls=[Ms[d] for d in sorted(Ms)]
    nd={at[0,0,0],at[1,0,0],at[0,1,0]}
    while True:
        n2=nd.union(*(np.nonzero(M[r])[0].tolist() for M in Ls for r in nd))
        if n2==nd: break
        nd=n2
    nd=sorted(nd); R=[M[np.ix_(nd,nd)] for M in Ls]; P=np.zeros(len(nd),int);P[nd.index(at[0,0,0])]=1;T=np.zeros(len(nd),int);T[nd.index(at[1,0,0])]=1;T[nd.index(at[0,1,0])]=1; O=reduce_rows([P,T],k)
    while True:
        O2=reduce_rows(np.vstack([O]+[O@M%2**k for M in R]),k)
        if O2.shape==O.shape and (O2==O).all(): break
        O=O2
    s=np.zeros(len(nd),int); s[nd.index(at[0,0,0])]=1; s[nd.index(at[1,0,0])]=1; return R,O,s,2**k
rng=np.random.default_rng(31); N=40000; Lv=260; blank={}
for k in (1,2,3,4):
    R,O,s,m=setup(k); X=np.repeat(s[None],N,0).astype(np.int32); Ht=O.T.astype(np.int32); RT=[M.T.astype(np.int32) for M in R]; y=[]
    for l in range(Lv+1):
        y.append(float((~((X@Ht)%m).any(1)).mean())); d=rng.integers(0,4,N); Xn=np.empty_like(X)
        for j,M in enumerate(RT): Xn[d==j]=X[d==j]@M%m
        X=Xn
    blank[m]=np.array(y); print(m,"colours: blank share at levels 20, 60, 120, 260:",[round(y[i],3) for i in (20,60,120,260)],round(time.time()-t0,1),"s")

# ---------- drawing helpers
def raster(V,H,s,bg=(255,255,255),pal=None,frame=(20,20,20)):
    n=len(V); im=np.empty((n*s+1,n*s+1,3),np.uint8); im[:]=bg
    for c in range(1,int(max(V.max(),H.max()))+1):
        col=(20,20,20) if pal is None else pal[c]
        for p,q in np.argwhere(V==c): im[p*s,q*s:(q+1)*s+1]=col
        for p,q in np.argwhere(H==c): im[p*s:(p+1)*s+1,q*s]=col
    im[-1,:]=frame; im[:,-1]=frame
    return im
def bare(a):
    a.set_xticks([]); a.set_yticks([])
    for s in a.spines.values(): s.set_visible(False)

# ---------- the gasket
V,H=simulate(2,2,9); fig,ax=plt.subplots(figsize=(6.4,6.4)); ax.set_position([0,0,1,1]); ax.imshow(raster(V,H,5).transpose(1,0,2),interpolation="nearest"); bare(ax)
fig.savefig(OUT / "plate_gasket.png"); plt.close(fig)

# ---------- the family
pal={1:(38,70,130),2:(214,120,30),3:(40,140,110),4:(160,60,130),5:(120,120,40),6:(90,160,215),7:(190,60,60)}
p3={2:(38,70,130),4:(214,120,30),6:(40,140,110),1:(0,0,0),3:(0,0,0),5:(0,0,0),7:(0,0,0)}  # odd colours never occur inside
lev={2:6,3:4,4:3,5:2,6:2}; cols=(2,3,4,6,8)
def verdict(b,m):
    pr=[p for p in range(2,m+1) if m%p==0 and all(p%q for q in range(2,p))]
    if any(b%p for p in pr): return "no white blocks",(120,40,40)
    if m%8==0 and b%4==2: return "part of the page",(150,90,0)
    return "white blocks fill it",(20,90,60)
fig,ax=plt.subplots(5,5,figsize=(6.4,7.15)); fig.subplots_adjust(left=.06,right=.995,top=.96,bottom=.105,wspace=.06,hspace=.2)
for i,b in enumerate((2,3,4,5,6)):
    for j,m in enumerate(cols):
        V,H=simulate(b,m,lev[b]); s=max(3,round(420/len(V))); a=ax[i,j]; a.imshow(raster(V,H,s,pal=pal).transpose(1,0,2),interpolation="antialiased"); bare(a); t,c=verdict(b,m); a.set_title(t,fontsize=7,color=np.array(c)/255,pad=2.5,loc="center")
        if i==4: a.set_xlabel(f"{m} colours",fontsize=8,labelpad=4)
        if j==0: a.set_ylabel(f"gaps cut in {b}",fontsize=8,labelpad=4)
fig.legend(handles=[Line2D([],[],color=np.array(pal[c])/255,lw=2,label=str(c)) for c in range(1,8)],loc="lower center",ncols=7,title="Line colour (0 is blank)",title_fontsize=8,bbox_to_anchor=(.53,-.004),columnspacing=1.4,handlelength=1.3)
fig.savefig(OUT / "plate_family.png",dpi=330); plt.close(fig)

# ---------- facets
n=7; V,H=simulate(2,2,n); N=2**n; W_=np.zeros((N,N),int); fac=[]
for p,q in np.argwhere((V==1)&(H==1)):
    w=1
    while p+w<N and not V[p+w,q]: w+=1
    h=1
    while q+h<N and not H[p,q+h]: h+=1
    fac.append((p,q,w,h))
Rk=[1]+[2**(k-1)+1 for k in range(1,12)]; names=("R_k x R_k","R_k x R_{k+1}","R_k x 2R_k","R_{k+1} x 2R_k","2R_k x R_{k+2}","2R_k x R_{k+1}")
def cl(w,h):
    if min(w,h)<3: return 6
    for k in range(1,10):
        r=Rk[k]
        for i,t in enumerate(((r,r),(r,Rk[k+1]),(r,2*r),(Rk[k+1],2*r),(2*r,Rk[k+2]),(2*r,Rk[k+1]))):
            if (w,h)==t: return i
    raise ValueError((w,h))
cnt=Counter(cl(w,h) for *_,w,h in fac); print("facets at level 7:",len(fac),"covered:",sum(w*h for *_,w,h in fac)==N*N,{(names+("a side of 1 or 2",))[k]:v for k,v in sorted(cnt.items())})
cp=[(86,130,190),(120,175,140),(200,170,90),(150,120,180),(95,165,185),(214,70,50),(236,237,240)]; s=9; im=np.full((N*s+1,N*s+1,3),255,np.uint8)
for p,q,w,h in fac: im[p*s:(p+w)*s+1,q*s:(q+h)*s+1]=(150,152,158); im[p*s+1:(p+w)*s,q*s+1:(q+h)*s]=cp[cl(w,h)]
fig,ax=plt.subplots(figsize=(6.4,6.95)); ax.set_position([0.005,.075,.99,.912]); ax.imshow(im.transpose(1,0,2),interpolation="antialiased"); bare(ax)
lb=(r"$R_k\times R_k$",r"$R_k\times R_{k+1}$",r"$R_k\times 2R_k$",r"$R_{k+1}\times 2R_k$",r"$2R_k\times R_{k+2}$",r"$2R_k\times R_{k+1}$ (missing from the 2023 list)","a side of 1 or 2")
fig.legend(handles=[Patch(fc=np.array(cp[i])/255,ec=(.55,.55,.58),lw=.5,label=lb[i]) for i in range(7)],loc="lower center",ncols=4,bbox_to_anchor=(.5,0),columnspacing=1.2,handlelength=1.2)
fig.savefig(OUT / "plate_facets.png"); plt.close(fig)

# ---------- nine classes
nine=np.array([plt.get_cmap('viridis')(x)[:3] for x in np.linspace(.02,.98,9)][::-1]); wl=["555/38","819/38","490/19","517/19","55/2","528/19","530/19","536/19","1097/38"]
def colour(c,void=(1,1,1)): lut=np.vstack([void,nine]); return lut[c+1]
im=colour(cls[G9]); fig,ax=plt.subplots(figsize=(6.4,6.95)); ax.set_position([.005,.085,.99,.905]); ax.imshow(np.kron(im.transpose(1,0,2),np.ones((4,4,1))),interpolation="nearest"); bare(ax)
fig.legend(handles=[Patch(fc=nine[k],label=wl[k]) for k in range(9)]+[Patch(fc="white",ec=".5",lw=.6,label="white block")],loc="lower center",ncols=10,title="Mean number of levels until the cell is in a white block",title_fontsize=8,bbox_to_anchor=(.5,-.003),columnspacing=.9,handlelength=1.1,handletextpad=.35)
fig.savefig(OUT / "plate_nine.png"); plt.close(fig)

# ---------- family tree
S_=2400; yy,xx=np.mgrid[0:S_,0:S_]; X_=(xx-S_/2+.5)/(S_/2); Y_=(S_/2-yy-.5)/(S_/2); r=np.hypot(X_,Y_); th=(np.arctan2(X_,Y_)/(2*np.pi))%1; edges=np.array([0]+[1-.80*.62**k for k in range(0,8)]+[1.0]); D=len(edges)-1; ring=np.searchsorted(edges,r,side='right')-1
state=np.zeros((S_,S_),int); out=np.ones((S_,S_,3)); order=((0,0),(1,0),(1,1),(0,1)); num={d:k for k,d in enumerate(((0,0),(0,1),(1,0),(1,1)))}; oi=np.array([num[d] for d in order])
cur=np.zeros((S_,S_),int); t=th.copy()
for d in range(D):
    m_=(ring==d)&(r<1); out[m_]=colour(cls[cur[m_]],void=(.93,.93,.94)); t=t*4; dg=np.minimum(t.astype(int),3); t-=dg; cur=ch[cur,oi[dg]]
lw=.0016
for k in range(1,D): out[abs(r-edges[k])<lw]=(1,1,1)
for d in range(1,6):
    g=(th*4**d)%1; g=np.minimum(g,1-g)/4**d*2*np.pi*r; out[(ring>=d)&(ring<=d+1)&(g<lw*(1-.12*d))&(r<1)]=(1,1,1)
fig,ax=plt.subplots(figsize=(6.4,6.95)); ax.set_position([.005,.085,.99,.905]); ax.imshow(out,interpolation="antialiased"); bare(ax)
fig.legend(handles=[Patch(fc=nine[k],label=wl[k]) for k in range(9)]+[Patch(fc=(.93,.93,.94),label="white block")],loc="lower center",ncols=10,title="Mean number of levels until the cell is in a white block",title_fontsize=8,bbox_to_anchor=(.5,-.003),columnspacing=.9,handlelength=1.1,handletextpad=.35)
fig.savefig(OUT / "plate_tree.png",dpi=330); plt.close(fig)

# ---------- inside the two big blocks
V8,H8=simulate(2,8,9); fig,ax=plt.subplots(1,2,figsize=(6.4,3.62)); fig.subplots_adjust(left=.004,right=.996,top=.925,bottom=.1,wspace=.03)
for a,(x0,y0,t) in zip(ax,((320,192,"The block [5/8, 3/4] x [3/8, 1/2]"),(384,448,"The block [3/4, 7/8] x [7/8, 1]"))):
    v=V8[x0:x0+64,y0:y0+64]; h=H8[x0:x0+64,y0:y0+64]; im=raster(v,h,18,pal=p3)
    for _ in range(1):                                                 # thicken lines by one pixel each way
        q=im.copy(); 
        for sh,axx in ((1,0),(1,1)): r_=np.roll(im,sh,axx); q=np.minimum(q,r_)
        im=q
    a.imshow(im.transpose(1,0,2),interpolation="antialiased"); bare(a); a.set_title(t)
fig.legend(handles=[Line2D([],[],color=np.array(p3[c])/255,lw=2,label=f"colour {c}") for c in (2,4,6)],loc="lower center",ncols=3,bbox_to_anchor=(.5,-.01))
fig.savefig(OUT / "plate_tapestry.png"); plt.close(fig)

# ---------- growth
fig,ax=plt.subplots(figsize=(6.4,3.3)); fig.subplots_adjust(left=.09,right=.83,top=.97,bottom=.145); x=np.arange(261); cc={2:(.15,.27,.51),4:(.16,.55,.43),8:(.84,.47,.12),16:(.63,.24,.51)}; lim={2:1,4:1,8:.425,16:.213879}; ls={2:"-",4:(0,(6,1.5)),8:(0,(3,1.2)),16:(0,(1,1))}
for m in (2,4,8,16):
    ax.plot(x,100*blank[m],color=cc[m],lw=2,ls=ls[m]); ax.plot([0,260],[100*lim[m]]*2,color=cc[m],lw=.7,alpha=.7)
for m,y_,s_ in ((2,103,"2 colours"),(4,95.5,"4 colours"),(8,42.5,"8 colours\nlimit 17/40"),(16,21.4,"16 colours\nlimit 0.2139")): ax.text(264,y_,s_,color=np.array(cc[m])*.8,fontsize=8,va="center",clip_on=False)
ax.set_xlim(0,260); ax.set_ylim(0,104); ax.set_xlabel("Level"); ax.set_ylabel("Page blank for ever (%)")
fig.savefig(OUT / "plate_growth.png"); plt.close(fig)

# ---------- spectrum
p=np.array([1,-1,-2,2,-4,0,4,-4.]); q7=np.array([1,-5,0,20,-8,-16,16,-16.]); rx=np.roots(p); ry=np.roots(q7); print("squares of the roots of p are the roots of q:",max(min(abs(x*x-ry)) for x in rx)<1e-9)
evs=np.linalg.eigvals(M77); oth=[e for e in evs if min(abs(e-ry))>1e-6 and abs(e)>.05]; extra=sorted({(round(float(e.real),3),round(float(e.imag),3)) for e in oth}); print("other nonzero eigenvalues:",extra)
fig,ax=plt.subplots(1,2,figsize=(6.4,3.15)); fig.subplots_adjust(left=.08,right=.99,top=.9,bottom=.27,wspace=.24)
ax[0].axhline(0,color=".8",lw=.6); ax[0].axvline(0,color=".8",lw=.6); ax[1].axhline(0,color=".8",lw=.6); ax[1].axvline(0,color=".8",lw=.6)
cm=plt.get_cmap("viridis")(np.linspace(.05,.85,7)); od=np.argsort(-abs(rx))
for k,i in enumerate(od):
    ax[0].plot(rx[i].real,rx[i].imag,"o",ms=6,color=cm[k]); ax[0].plot(-rx[i].real,-rx[i].imag,"o",ms=6,mfc="white",mec=cm[k],mew=1.3); w=rx[i]**2; ax[1].plot(w.real,w.imag,"o",ms=6.5,color=cm[k],zorder=3)
for a_,b_ in extra: ax[1].plot(a_,b_,"x",ms=6,color=(.72,.25,.15),mew=1.4,zorder=2)
ax[0].set_title("Growth per stage: x"); ax[1].set_title("Growth per level: y = x²"); ax[0].set_xlim(-2.4,2.4); ax[0].set_ylim(-1.7,1.7); ax[1].set_xlim(-2.4,4.5); ax[1].set_ylim(-1.7,1.7)
for a in ax: a.set_xlabel("Real part"); a.set_ylabel("Imaginary part",labelpad=1)
ax[1].annotate("3.8494",(3.8494,0),(3.8494,.35),ha="center",fontsize=8); ax[0].annotate("1.9620",(1.962,0),(1.9,.28),ha="center",fontsize=8)
fig.legend(handles=[Line2D([],[],marker="o",ls="",color=".35",label="Barker's factor, degree 7"),Line2D([],[],marker="o",ls="",mfc="white",mec=".35",label="the same, sign changed"),Line2D([],[],marker="x",ls="",color=(.72,.25,.15),mew=1.4,label="other eigenvalues of the 77 kinds")],loc="lower center",ncols=3,bbox_to_anchor=(.53,-.01),columnspacing=1.4)
fig.savefig(OUT / "plate_spectrum.png"); plt.close(fig)

# ---------- coefficients of the series lambda
from verify_independent import series
data = {(b, p_): series(b, p_, 162)[0] for b, p_ in ((2, 3), (2, 5), (2, 7), (5, 3))}
fig,ax=plt.subplots(2,2,figsize=(6.4,6.6)); fig.subplots_adjust(left=.085,right=.985,top=.965,bottom=.065,wspace=.14,hspace=.2); n=162
for i,(a,((b,p_),L_)) in enumerate(zip(ax.flat,data.items())):
    lut=np.vstack([[1,1,1],plt.get_cmap('viridis')(np.linspace(.08,.9,p_-1))[:,:3]]); a.imshow(np.kron(lut[L_.T],np.ones((5,5,1))),extent=(0,n,n,0),interpolation="nearest"); a.set_title(f"Gaps cut in {b}, modulo {p_}"); a.set_xticks((0,50,100,150)); a.set_yticks((0,50,100,150)); a.set_xlim(0,n); a.set_ylim(n,0); set_frame(a,"boxed")
    if i>1: a.set_xlabel("Order in x")
    if i%2==0: a.set_ylabel("Order in y",labelpad=2)
fig.savefig(OUT / "plate_lambda.png"); plt.close(fig)
# ---------- colour-symmetric trains
from matplotlib.collections import LineCollection
V_, H_ = simulate(2, 2, 8)
fig = plt.figure(figsize=(6.5, 4.5)); ink, red, blue, pale = (.12, .12, .16), (.84, .33, .1), (.1, .35, .75), (.78, .78, .8)
spec = [("a   Column 8", (.02, .1, .13, .8), (26, 38, 64, 128), "v", 32, None, 2), ("b   Column 12", (.185, .1, .13, .8), (42, 54, 128, 192), "v", 48, None, 2), ("c   Column 6", (.35, .1, .13, .8), (42, 54, 0, 64), "v", 48, (0, 64), 3),
        ("d   Row 16", (.53, .64, .45, .13), (64, 128, 58, 70), "h", 64, None, 2), ("e   Row 8", (.53, .26, .45, .13), (0, 64, 58, 70), "h", 64, None, 3)]
for title, box, (x0, x1, y0, y1), axis, at_, turn, m_ in spec:
    mir = lambda q, c: q if turn is None else sum(turn) - q - c; pw = [2**k for k in range(m_ + 1)]; seg = {"pale": [], "ink": [], "red": []}
    for p in range(x0, x1 + 1):
        for q in range(y0, y1 + 1):
            if q < y1 and V_[p, q]:
                if axis == "v": k = "ink" if p == at_ else "pale" if abs(p - at_) not in pw else "red" if not V_[2 * at_ - p, mir(q, 1)] else "ink"
                else: k = "pale" if q not in (at_ - 1, at_) else "ink" if V_[p, 2 * at_ - 1 - q] else "red"
                seg[k].append(((p, q), (p, q + 1)))
            if p < x1 and H_[p, q]:
                if axis == "v": k = "pale" if p not in (at_ - 1, at_) else "ink" if q in (y0, y1) or H_[2 * at_ - 1 - p, mir(q, 0)] else "red"
                else: k = "ink" if q == at_ else "pale" if abs(q - at_) not in (pw if at_ == 64 and x0 else [1]) else "ink" if H_[p, 2 * at_ - q] else "red"
                seg[k].append(((p, q), (p + 1, q)))
    a = fig.add_axes(box)
    for k, c, w in (("pale", pale, .8), ("ink", ink, 1.1), ("red", red, 1.7)): a.add_collection(LineCollection(seg[k], colors=[c], lw=w, capstyle="projecting"))
    a.set_xlim(x0 - .3, x1 + .3); a.set_ylim(y1 + .3, y0 - .3); a.set_aspect("equal"); a.set_xticks([]); a.set_yticks([]); set_frame(a, "none"); a.set_title(title, fontsize=8.5, pad=11 if axis == "v" else 5)
    for u, w in ((-2.6, -.8), (.8, 2.6)):
        if axis == "v": e_ = y0 if u < 0 else y1; a.plot([at_, at_], [e_ + u, e_ + w], color=blue, lw=2, clip_on=False)
        else: e_ = x0 if u < 0 else x1; a.plot([e_ + u, e_ + w], [at_, at_], color=blue, lw=2, clip_on=False)
fig.legend(handles=[Line2D([], [], color=ink, lw=1.4, label="partner is drawn"), Line2D([], [], color=red, lw=2.2, label="partner is missing"), Line2D([], [], color=pale, lw=1.4, label="not part of the pattern"), Line2D([], [], color=blue, lw=2.2, label="axis")], loc="lower center", ncols=4, bbox_to_anchor=(.5, -.02))
fig.savefig(OUT / "plate_trains.png"); plt.close(fig)

print("done in", round(time.time() - t0), "s:", ", ".join(sorted(p.name for p in OUT.glob("plate_*.png"))))
