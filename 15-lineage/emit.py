"""Generate equal-mass Lean histograms and one-step integer certificates."""
from lab import model,step
from contextlib import redirect_stdout

def emit(label,vec,t):
    xs=sorted(a*8**(17-t) for a in vec if a)
    data=[(x,(x**512).bit_length()-1) for x in xs]
    b=sum(x*j for x,j in data)
    print(f'def {label}{t} : Data := {data}')
    print(f'theorem cert_{label}{t} : cert {label}{t} {b} = true := by decide +kernel')
    return b

def generate():
    E,S,[z]=model(1)
    assert S.count(S[z])==1
    V=[[1]+[0]*(len(E)-1)]
    for _ in range(101): V.append(step(E,V[-1]))
    def group(v):
        a=[0]*(max(S)+1)
        for x,j in zip(v,S): a[j]+=x
        return a
    for name,tag,vec,sink,peak in [('Ordered','ordered',V,z,6),
          ('Unordered','free',list(map(group,V)),S[z],3)]:
        with open(name+'.lean','w') as f, redirect_stdout(f):
            print('import Histogram\nnamespace Lineage.Histogram\nset_option maxRecDepth 8192\nset_option maxHeartbeats 8000000')
            b=[emit(tag,vec[t],t) for t in range(18)]
            for j in range(17):
                x,y=(j+1,j) if j<peak else (j,j+1)
                assert b[x]+8**17 < b[y]
                print(f'theorem {tag}_step{j} : Entropy.higher (counts {tag}{x}) (counts {tag}{y}) :=\n  order cert_{tag}{x} cert_{tag}{y} (by decide)')
            p=[(x,y) for i,(x,y) in enumerate(zip(vec[17],vec[18])) if i!=sink]
            print(f'def {tag}Tail : Data := {p}')
            print(f'theorem {tag}_seed : tailOK {vec[17][sink]} {tag}Tail = true := by decide +kernel')
            print('end Lineage.Histogram')
    with open('Rates.lean','w') as f, redirect_stdout(f):
        print('import Histogram\nnamespace Lineage.Histogram\nset_option maxRecDepth 8192\nset_option maxHeartbeats 8000000')
        for k in [17,100]:
            p=[(x,y) for i,(x,y) in enumerate(zip(V[k],V[k+1])) if i!=z]
            q=10**11
            r=min(y*q//x for x,y in p)
            u=max((y*q+x-1)//x for x,y in p)
            assert 7*q<r<u<8*q
            print(f'def data{k} : Data := {p}')
            print(f'theorem rate{k} : bounds {r} {q} {u} data{k} = true := by decide +kernel')
        print('end Lineage.Histogram')
if __name__=='__main__': generate()
