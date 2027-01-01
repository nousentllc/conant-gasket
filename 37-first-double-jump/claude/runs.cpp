
#include <iostream>
#include <fstream>
#include <vector>
#include <array>
#include <random>
#include <string>
#include <map>
using namespace std; using U=uint32_t; using S=array<U,100>;
struct T{int a,b;U c;}; struct N{S x;int v;string w;};
int main(int c,char**v_){ long long src=stoll(v_[1]); int walk=stoi(v_[2]); size_t cap=stoul(v_[3]); mt19937_64 g(stoull(v_[4]));
 int n,bits;cin>>bits>>n;S x{};for(int i=0;i<n;i++)cin>>x[i];vector<T> m[4];for(auto&q:m){int r;cin>>r;q.resize(r);for(auto&t:q)cin>>t.a>>t.b>>t.c;}
 auto step=[&](const S&s,int d){S y{};for(auto&t:m[d])y[t.a]+=t.c*s[t.b];return y;};
 auto val=[&](const S&s){U z=0;for(U a:s)z|=a;return z?__builtin_ctz(z):32;};
 vector<N> cur; long long rises=0,steps=0;
 // sources: states just after a rise, met on random walks from the blank page
 for(long long k=0;k<src;k++){S s=x;int v=0;string w;for(int i=0;i<walk;i++){int d=g()%4;S t=step(s,d);int u=val(t);steps++;w+=char(48+d);if(u>v){rises++;if(u>v+1){cout<<"JUMP "<<w<<endl;return 1;}if(u<=12&&cur.size()<cap)cur.push_back({t,u,w});}s=t;v=u;if(v>12)break;}}
 cout<<"sources "<<cur.size()<<" rises per step "<<double(rises)/steps<<endl;
 for(int run=1;run<=18&&cur.size();run++){ vector<N> nx; long long pin=0,kids=0; map<int,long long> AB; string ex;
  size_t seen=0;
  for(auto&q:cur){const S&s=q.x;int v=q.v; if(v>28)continue;
   unsigned long long o=0;for(int i=0;i<64;i++)o|=(unsigned long long)((s[i]>>v)&1)<<i; bool big=false;for(int i=64;i<n;i++)big|=(s[i]>>v)&1;
   if(!big&&(o==2||o==1026)){pin++;int E=o==1026;auto b=[&](int i){return int((s[i]>>(v+1))&1);};
     for(int F=0;F<2;F++){int A=b(11-1)^(E*b(1))^E^b(11)^(E*b(2))^1^(F*(b(9)^(E*b(0))));int B=b(31)^(F*b(30));AB[A*2+B]++;}}
   for(int d=0;d<4;d++){S t=step(s,d);int u=val(t);if(u>v+1){cout<<"JUMP "<<v<<" "<<u<<" "<<q.w<<d<<endl;return 1;}if(u==v+1){kids++;seen++;
      if(nx.size()<cap)nx.push_back({t,u,q.w+char(48+d)});else{size_t j=g()%seen;if(j<cap)nx[j]={t,u,q.w+char(48+d)};}}}}
  cout<<"after "<<run<<" rises: states "<<cur.size()<<" pinch "<<pin<<" AB(00,01,10,11) "<<AB[0]<<" "<<AB[1]<<" "<<AB[2]<<" "<<AB[3]<<" | rising children per state "<<double(kids)/cur.size()<<endl; cur.swap(nx);}
}