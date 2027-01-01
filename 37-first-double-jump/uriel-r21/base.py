from cases import *
# exact modulo 2^10 through eight letters. batch full square.
L=np.where(p<10)[0]
G=A[:,L][:,:,L]%1024
Z=x[L][None,:]%1024
def depth(Z):
 y=np.bitwise_or.reduce(Z,axis=1)
 return np.array([val(t) for t in y])
for n in range(1,9):
 U=np.vstack([Z@t.T%1024 for t in G])
 diff=depth(U)-np.tile(depth(Z),4)
 assert diff.min()>=0 and diff.max()<=1
 Z=U
 print(n,len(Z),max(depth(Z)),int(diff.sum()))
