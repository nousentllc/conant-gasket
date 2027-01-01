/* Direct survey of G_n from McIlroy's recurrences (1),(3),(5),(6); knows nothing of parity states or block types.
   One byte per grid point: bit0 = v, bit1 = h.  Facet = rectangle whose lower left cell has v=h=1. */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
typedef unsigned char u8; typedef long long ll;
static u8 *G; static ll S; 
#define g(i,j) G[(ll)(i)*S+(j)]
int main(int c,char**a){ int n=atoi(a[1]); ll N=1LL<<n; S=N+1; G=malloc(S*S); if(!G){puts("no memory");return 1;}
 for(ll i=0;i<=N;i++) for(ll j=0;j<=N;j++){ int v,h; if(!i&&!j){g(0,0)=3;continue;}
   v = i%2==0 ? g(i/2,j/2)&1 : ((j>=2? g(i,j-2)&1:0) ^ (g(i/2,j/2)>>1&1));
   h = j%2==0 ? g(i/2,j/2)>>1&1 : ((i>=1? g(i-1,j)>>1&1:0) ^ v);
   g(i,j)=v|h<<1; }
 static ll cnt[70000]; static int W[4096],H[4096]; int k=0; ll tot=0,area=0;
 for(ll i=0;i<N;i++) for(ll j=0;j<N;j++) if(g(i,j)==3){ ll w=1,t=1; while(!(g(i+w,j)&1)) w++; while(!(g(i,j+t)>>1&1)) t++;
   /* full check that it is a closed empty rectangle */
   for(ll x=0;x<w;x++) for(ll y=0;y<t;y++){ if(x&&(g(i+x,j+y)&1)){puts("NOT EMPTY");return 2;} if(y&&(g(i+x,j+y)>>1&1)){puts("NOT EMPTY");return 2;} }
   for(ll y=0;y<t;y++) if(!(g(i,j+y)&1)||!(g(i+w,j+y)&1)){puts("OPEN SIDE");return 2;}
   for(ll x=0;x<w;x++) if(!(g(i+x,j)>>1&1)||!(g(i+x,j+t)>>1&1)){puts("OPEN SIDE");return 2;}
   int q; for(q=0;q<k;q++) if(W[q]==w&&H[q]==t) break; if(q==k){W[k]=w;H[k]=t;k++;} cnt[q]++; tot++; area+=w*t; }
 printf("# n %d facets %lld area_ok %d shapes %d\n",n,tot,area==N*N,k); for(int q=0;q<k;q++) printf("%d %d %lld\n",W[q],H[q],cnt[q]); return 0; }
