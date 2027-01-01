from cases import *
import json,ast
def load(spec):
 z=np.zeros(len(D),dtype=np.int64)
 for k,t in spec.items():z[D.index(ast.literal_eval(k))]=t
 return z
def show(z):return {str(D[i]):int(z[i]) for i in np.flatnonzero(z)}
def replay(tag,w):
 z=load(json.load(open('core.json'))[tag][w])
 for d in w+'!':
  s=min(map(val,z))
  print(tag,d,s,show(z%16))
  z=A[int(d)]@z%M if d!='!' else z
if __name__=='__main__':
 for t,w in [('C','01'),('FC','001'),('RC','001')]:replay(t,w)
