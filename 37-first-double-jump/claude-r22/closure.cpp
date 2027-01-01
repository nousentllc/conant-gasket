// R22, second check, part 2 (Claude).  g++ -O3 -fwrapv -march=native -fopenmp -o closure closure.cpp && ./closure 5
// A "type" is a lattice: all normalized states (divided by 2^v) that one history allows, known modulo 2^J and modulo the divisibility
// table, with the parity vector fixed.  Start: every state the table allows, after one level of any kind (f: v unchanged, r: v up by 1)
// and then one level f.  Apply every digit as a rise, again and again; lose information only by adding 2^J Z^n, which is allowed
// (the set of states only gets larger).  If the list closes and no type contains a state with T_d y = 0 mod 4, then no state after
// (any level)(f)(r^k) can jump by 2 or more, for any k.  Types are compared by a 128-bit hash of their normal form.
// Forward closure, all run lengths at once.  See forward.py for the definitions; same normal form, same counts.
#include <bits/stdc++.h>
#include <omp.h>
using namespace std; typedef uint16_t u; const int C=96; 
struct Row{ alignas(32) u v[C+8]; };
typedef vector<Row> M;
int n56,J,n,nc; vector<int> P; vector<u> A[4]; vector<int> L0,c,pos; u MJ,MK;
u At[4][C][C]; // At[g][in][out] on c
static inline u inv(u a){u x=1;for(int i=0;i<5;i++)x*=2-a*x;return x;}
M canon(M G,int m,int w){ u mask=(1u<<m)-1; M out; vector<pair<int,int>> pv;
  for(auto&r:G)for(int j=0;j<w;j++)r.v[j]&=mask;
  for(int j=0;j<w;j++){ int t=-1;u s=0; for(int i=0;i<(int)G.size();i++){u x=G[i].v[j]; if(x){u l=x&-x; if(t<0||l<s){s=l;t=i;}}}
    if(t<0)continue; int ls=__builtin_ctz(s); Row U=G[t]; u iv=inv(U.v[j]>>ls); for(int k=0;k<C;k++)U.v[k]=(U.v[k]*iv)&mask;
    for(auto&r:G){u q=r.v[j]>>ls; if(q)for(int k=0;k<C;k++)r.v[k]=(r.v[k]-q*U.v[k])&mask;}
    u f=(1u<<m)>>ls; for(int k=0;k<C;k++)G[t].v[k]=(U.v[k]*f)&mask;
    out.push_back(U);pv.push_back({j,ls});
    size_t z=0;for(size_t i=0;i<G.size();i++){bool nz=false;for(int k=0;k<w;k++)nz|=G[i].v[k]!=0; if(nz){if(z!=i)G[z]=G[i];z++;}} G.resize(z); }
  for(size_t a=0;a<out.size();a++)for(size_t b=0;b<a;b++){u q=out[b].v[pv[a].first]>>pv[a].second; if(q)for(int k=0;k<C;k++)out[b].v[k]=(out[b].v[k]-q*out[a].v[k])&mask;}
  return out; }
Row zero(){Row r;memset(&r,0,sizeof r);return r;}
M lift(const M&Q){ M G; for(auto&q:Q){Row r=zero();for(int i=0;i<n;i++)r.v[pos[i]]=q.v[i];G.push_back(r);} for(int i=0;i<nc;i++){Row r=zero();r.v[i]=1u<<J;G.push_back(r);} return G;}
M mul(const M&G,int g){ M N(G.size()); for(size_t i=0;i<G.size();i++){Row r=zero(); for(int k=0;k<nc;k++){u x=G[i].v[k]; if(x)for(int o=0;o<C;o++)r.v[o]+=x*At[g][k][o];} for(int o=0;o<C;o++)r.v[o]&=MK; N[i]=r;} return N;}
void sub_even(M&G,M&N){ vector<char> us(G.size(),0); for(int j=0;j<nc;j++){int t=-1;for(size_t i=0;i<N.size();i++)if(!us[i]&&(N[i].v[j]&1)){t=i;break;} if(t<0)continue; us[t]=1;
    for(size_t i=0;i<N.size();i++)if((int)i!=t&&(N[i].v[j]&1))for(int k=0;k<C;k++){G[i].v[k]=(G[i].v[k]-G[t].v[k]);N[i].v[k]=(N[i].v[k]-N[t].v[k])&MK;}}
  for(size_t i=0;i<N.size();i++)if(us[i])for(int k=0;k<C;k++){G[i].v[k]*=2;N[i].v[k]=(N[i].v[k]*2)&MK;} }
void split(M B,vector<char>*ex0,vector<M>&res){ vector<char> ex; if(ex0)ex=*ex0; vector<int> used; vector<char> us(B.size(),0);
  for(int j=0;j<n;j++){int t=-1;for(size_t i=0;i<B.size();i++)if(!us[i]&&(B[i].v[j]&1)){t=i;break;} if(t<0)continue; us[t]=1;used.push_back(t);
    for(size_t i=0;i<B.size();i++)if((int)i!=t&&(B[i].v[j]&1)){for(int k=0;k<C;k++)B[i].v[k]=(B[i].v[k]-B[t].v[k])&MJ; if(ex0)ex[i]^=ex[t];}}
  int d=used.size(); vector<int> rest; for(size_t i=0;i<B.size();i++)if(!us[i])rest.push_back(i);
  for(int mk=1;mk<(1<<d);mk++){ Row y=zero(); int ey=0; for(int i=0;i<d;i++)if(mk>>i&1){for(int k=0;k<C;k++)y.v[k]=(y.v[k]+B[used[i]].v[k])&MJ; if(ex0)ey^=ex[used[i]];}
    M H; vector<char> e; H.push_back(y); e.push_back(ey); for(int i:used){Row r=B[i];for(int k=0;k<C;k++)r.v[k]=(2*r.v[k])&MJ;H.push_back(r);e.push_back(0);} for(int i:rest){H.push_back(B[i]);e.push_back(ex0?ex[i]:0);}
    if(ex0){ bool any=false;for(char x:e)any|=x; if(!any)continue; e[0]^=1; int t=-1; for(size_t i=0;i<H.size();i++)if(e[i]){ if(t<0)t=i; else for(int k=0;k<C;k++)H[i].v[k]=(H[i].v[k]-H[t].v[k])&MJ;} if(t>=0)for(int k=0;k<C;k++)H[t].v[k]=(2*H[t].v[k])&MJ; }
    M Q=canon(H,J,n); bool odd=false; for(auto&r:Q)for(int k=0;k<n;k++)odd|=r.v[k]&1; if(odd)res.push_back(Q); } }
void finish(M&G,M&N,int e,int jz,vector<M>&res){ if(e){sub_even(G,N);for(auto&r:N)for(int k=0;k<C;k++)r.v[k]>>=1;}
  M X;vector<char> fl; for(size_t i=0;i<N.size();i++){Row r=zero();bool nz=false;for(int k=0;k<n;k++){r.v[k]=N[i].v[pos[k]]&MJ;nz|=r.v[k]!=0;} char f=jz<0?0:(G[i].v[pos[jz]]&1); if(nz||f){X.push_back(r);fl.push_back(f);}}
  split(X,jz<0?nullptr:&fl,res); }
void step(const M&Q,int g,int e,vector<M>&res){ int jz=-1; for(int k=0;k<n&&jz<0;k++)for(auto&r:Q)if(r.v[k]&1){jz=k;break;} M G=lift(Q),N=mul(G,g); finish(G,N,e,jz,res); }
bool jump(const M&Q,int g){ M G=lift(Q),N=mul(G,g); sub_even(G,N);for(auto&r:N)for(int k=0;k<C;k++)r.v[k]>>=1; sub_even(G,N); for(auto&r:G)for(int k=0;k<n;k++)if(r.v[pos[k]]&1)return true; return false; }
typedef pair<uint64_t,uint64_t> K2;
K2 key(const M&Q){ uint64_t a=1469598103934665603ull^Q.size(),b=0x9E3779B97F4A7C15ull+Q.size(); for(auto&r:Q)for(int k=0;k<n;k++){a=(a^r.v[k])*1099511628211ull; a^=a>>29; b=(b+r.v[k]+1)*0xD6E8FEB86659FD93ull; b^=b>>32;} return {a,b}; }
struct HK{size_t operator()(const K2&k)const{return k.first^k.second*3;}};
struct T{M Q;string w;};
int main(int ac,char**av){ J=atoi(av[1]); double lim=ac>2?atof(av[2]):1e9; ifstream f("operator.txt"); if(!f){puts("run table.py first");return 1;} f>>n56; P.resize(n56); for(int&x:P)f>>x; for(int g=0;g<4;g++){A[g].resize(n56*n56); for(u&y:A[g]){int x;f>>x;y=x;}}
  for(int i=0;i<n56;i++){if(P[i]<J)L0.push_back(i); if(P[i]<J+1)c.push_back(i);} n=L0.size();nc=c.size(); for(int i:L0)pos.push_back(find(c.begin(),c.end(),i)-c.begin()); MJ=(1u<<J)-1;MK=(1u<<(J+1))-1;
  memset(At,0,sizeof At); for(int g=0;g<4;g++)for(int i=0;i<nc;i++)for(int o=0;o<nc;o++)At[g][i][o]=A[g][c[o]*n56+c[i]]; if(nc>C||!f)abort();
  double t0=omp_get_wtime(); auto el=[&]{return omp_get_wtime()-t0;};
  unordered_set<K2,HK> seen; vector<T> S,lay;
  for(int a=0;a<4;a++)for(int e=0;e<2;e++){ M G; for(int i=0;i<nc;i++){Row r=zero();r.v[i]=1u<<P[c[i]];G.push_back(r);} M N=mul(G,a); vector<M> res; finish(G,N,e,-1,res); for(auto&q:res)if(seen.insert(key(q)).second)S.push_back({q,string(1,'0'+a)+(e?"r":"f")}); }
  printf("J %d columns %d types after one step %zu\n",J,n,S.size());fflush(stdout); seen.clear();
  auto expand=[&](vector<T>&in,int e){ vector<T> out;
    #pragma omp parallel for schedule(dynamic,16)
    for(size_t i=0;i<in.size();i++)for(int g=0;g<4;g++){ if(el()>lim)continue; vector<M> res; step(in[i].Q,g,e,res);
      if(res.size()){
      #pragma omp critical
      for(auto&q:res)if(seen.insert(key(q)).second)out.push_back({q,in[i].w+char('0'+g)+(e?"r":"f")}); } }
    return out; };
  lay=expand(S,0); S.clear(); printf("types after (any step), flat %zu\n",lay.size());fflush(stdout); long tot=0,jt=0; int k=0;
  while(lay.size()&&el()<lim){ long x=0; vector<string> ex; 
    #pragma omp parallel for schedule(dynamic,16)
    for(size_t i=0;i<lay.size();i++)for(int d=0;d<4;d++)if(jump(lay[i].Q,d)){
      #pragma omp critical
      {x++; if(ex.size()<4)ex.push_back(lay[i].w+char('0'+d)+"X");} }
    tot+=lay.size();jt+=x; printf("rises %d new types %zu | allow a jump: %ld ",k,lay.size(),x); for(auto&s:ex)printf(" %s",s.c_str()); printf("\n");fflush(stdout);
    vector<T> nx=expand(lay,1); lay.swap(nx); k++; }
  printf("%s types %ld jumps %ld\n",lay.empty()&&el()<lim?"CLOSED":"not closed",tot,jt); }
