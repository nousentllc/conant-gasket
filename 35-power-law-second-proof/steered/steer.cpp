// Hostile search for a rise of 2 or more in one level on the blank page, steered towards the danger classes. Exact modulo 2^bits.
#include <bits/stdc++.h>
using namespace std; typedef uint64_t u;
struct T{int a,b;u c;}; typedef array<u,324> S;
int bits,N,n; vector<T> mat[4]; u mask;
static int val(const S&s){u z=1ULL<<bits;for(int i=0;i<n;i++)z|=s[i];return __builtin_ctzll(z);}
static void step(const S&s,int d,S&y){y.fill(0);for(auto&t:mat[d])y[t.a]+=t.c*s[t.b];for(int i=0;i<n;i++)y[i]&=mask;}
int main(int c,char**v){ifstream f(v[1]);int seed=atoi(v[2]);double secs=atof(v[3]);f>>bits>>N>>n;mask=(1ULL<<bits)-1;S x{};for(int i=0;i<n;i++)f>>x[i];
 for(auto&m:mat){int k;f>>k;m.resize(k);for(auto&t:m)f>>t.a>>t.b>>t.c;}
 mt19937_64 g(seed);auto t0=chrono::steady_clock::now();auto el=[&]{return chrono::duration<double>(chrono::steady_clock::now()-t0).count();};
 auto weight=[&](const S&s,int q,bool&danger){int w=0;danger=true;for(int i=0;i<n;i++)if(s[i]>>q&1){w++;int a=i/N,b=i%N;if(!((a==0||a==1)&&(b==1||b==2)))danger=false;}if(!w)danger=false;return w;};
 u tests=0,dang=0;map<int,u>riseat;set<vector<int>>cls;int round=0;int top=bits-4;array<u,4>h32{};
 while(el()<secs){vector<pair<S,string>>A{{x,""}},B;round++;
  for(int q=0;q<top&&el()<secs;q++){B.clear();
   for(int tr=0;tr<4000&&B.size()<300;tr++){auto r=A[g()%A.size()];S s=r.first;
    for(int i=0;i<40;i++){S y[4];int w[4];int best=-1;bool up=false;
     for(int d=0;d<4;d++){step(s,d,y[d]);tests++;int z=val(y[d]);if(z>q+1&&z<bits-1){printf("COUNTEREXAMPLE v=%d -> %d at %s%d\n",q,z,r.second.c_str(),d);return 1;}
      if(z>q){riseat[z]++;if(B.size()<300)B.push_back({y[d],r.second+char('0'+d)});up=true;w[d]=9999;continue;}
      bool dg;w[d]=weight(y[d],q,dg);if(dg){dang++;h32[(y[d][3*N+2]>>q)&3]++;vector<int>k;for(int j=0;j<36;j++){int a=j/6,b=j%6;k.push_back((y[d][a*N+b]>>q)&3);}if(cls.size()<2000000)cls.insert(k);}}
     vector<int>o;for(int d=0;d<4;d++)if(w[d]<9999)o.push_back(d);if(o.empty())break;
     int p=o[g()%o.size()];if(g()%10<6)for(int d:o)if(w[d]<w[p])p=d;
     s=y[p];r.second+=char('0'+p);if(up&&g()%2)break;}}
   if(B.empty())break;A.swap(B);}
 }
 printf("seed %d rounds %d children tested %llu danger states met %llu distinct mod 4 %zu, (3,2) mod 4 there: %llu %llu %llu %llu\nrises by v:",seed,round,(unsigned long long)tests,(unsigned long long)dang,cls.size(),(unsigned long long)h32[0],(unsigned long long)h32[1],(unsigned long long)h32[2],(unsigned long long)h32[3]);
 for(auto&k:riseat)printf(" %d:%llu",k.first,(unsigned long long)k.second);puts("\nno rise of 2 or more");}
