#include <cstdio>
#include <vector>
#include <unordered_map>
#include <algorithm>
#include <cassert>
using namespace std;
using U=unsigned long long;
int n,k,h,s[15],A[40][15][15],R[8][15];
U pack(int*x){
 U ans=-1ULL;
 for(int a:{1,2,4,5,7,8}){U t=0;for(int i=n-1;i>=0;i--)t=t*9+x[i]*a%9;ans=min(ans,t);}return ans;
}
int main(){
 assert(scanf("%d%d%d",&n,&k,&h)==3);
 for(int i=0;i<n;i++)scanf("%d",s+i);
 for(int i=0;i<h;i++)for(int j=0;j<n;j++)scanf("%d",&R[i][j]);
 for(int d=0;d<k;d++)for(int i=0;i<n;i++)for(int j=0;j<n;j++)scanf("%d",&A[d][i][j]);
 unordered_map<U,int>I;vector<U>L;vector<int>T,V,W;
 auto id=[&](int*x){U v=pack(x);auto p=I.emplace(v,L.size());if(p.second){L.push_back(v);W.push_back(0);}return p.first->second;};
 int count=1;for(int i=0;i<h;i++)count*=9;
 for(int i=0;i<count;i++){int x[15]={},t=i;for(int j=0;j<h;j++,t/=9)for(int a=0;a<n;a++)x[a]+=R[j][a]*(t%9);int q=id(x);W[q]++;}
 for(int i=0;i<L.size();i++){
 U t=L[i];int x[15],v=0;for(int j=0;j<n;j++,t/=9){x[j]=t%9;v+=x[j]*s[j];} V.push_back(v%9==0?2:v%3==0?-1:0);
 for(int d=0;d<k;d++){int y[15]={};for(int j=0;j<n;j++)if(x[j])for(int a=0;a<n;a++)y[a]+=x[j]*A[d][j][a];T.push_back(id(y));}
 if(L.size()>3000000)return 2;
 }
 int N=L.size();printf("N %d\n",N);fflush(stdout);
 using Z=long long; Z scale=1000000000000LL;vector<Z>x(N),y(N),lo(N),hi(N);
 for(int i=0;i<N;i++)x[i]=V[i]*scale;
 for(int t=1;t<=320;t++){
 for(int i=0;i<N;i++){Z z=k*x[i];for(int j=i*k;j<(i+1)*k;j++)z+=x[T[j]];y[i]=z>=0?z/(2*k):-((-z+2*k-1)/(2*k));}
 x.swap(y);
 if(t!=320)continue;
 lo=hi=x;bool ch=true;while(ch){ch=false;for(int i=0;i<N;i++)for(int j=i*k;j<(i+1)*k;j++){int u=T[j];if(lo[i]>lo[u]){lo[i]=lo[u];ch=true;}if(hi[i]<hi[u]){hi[i]=hi[u];ch=true;}}}
 for(int step=0;step<120;step++){
 for(int i=0;i<N;i++){Z z=0;for(int j=i*k;j<(i+1)*k;j++)z+=lo[T[j]];y[i]=z>=0?z/k:-((-z+k-1)/k);}lo.swap(y);
 for(int i=0;i<N;i++){Z z=0;for(int j=i*k;j<(i+1)*k;j++)z+=hi[T[j]];y[i]=z>=0?(z+k-1)/k:-((-z)/k);}hi.swap(y);
 }
 Z a=0,b=0;for(int i=0;i<N;i++){a+=W[i]*lo[i];b+=W[i]*(hi[i]+t);}
 printf("%d %lld %lld / %lld\n",t,a,b,2*scale*count);fflush(stdout);
 if(b-a<1000000)break;
 }
}
