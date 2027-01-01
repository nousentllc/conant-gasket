#include <array>
#include <vector>
#include <algorithm>
#include <unordered_map>
#include <cassert>
#include <iostream>
using namespace std;
using W=unsigned long long;
using State=array<W,4>;
using Row=array<int,3>;
struct Hash {
 size_t operator()(const State& s)const {
  W h=137;
  for(auto x:s){h^=x+0x9e3779b97f4a7c15ULL+(h<<6)+(h>>2); h*=0x94d049bb133111ebULL;}
  return h^(h>>32);
 }
};
State table[2][32][256];
int main(){
 int D,m;cin>>D>>m;assert(m<=256 && m>0);
 State seed{};
 for(int j=0;j<m;j++){
  int b;cin>>b;if(b)seed[j/64]|=1ULL<<(j%64);
  for(int e=0;e<2;e++){
   int l;cin>>l;
   while(l--){int i;cin>>i;assert(i<m && i>=0);
    for(int a=0;a<256;a++)if(a>>(i%8)&1)table[e][i/8][a][j/64]^=1ULL<<(j%64);
   }
  }
 }
 assert(cin);
 vector<Row> rows;
 {
 unordered_map<State,int,Hash> ids;
 vector<State> states;
 auto add=[&](State s){auto p=ids.emplace(s,states.size());if(p.second)states.push_back(s);return p.first->second;};
 add(seed);
 for(unsigned i=0;i<states.size();i++){
   State s=states[i];Row r{int(s[0]&1),0,0};
   for(int e=0;e<2;e++){
    State v{};
    for(int j=0;j<(m+7)/8;j++){
     const State& a=table[e][j][(s[j/8]>>(8*(j%8)))&255];
     for(int k=0;k<4;k++)v[k]^=a[k];
    }
    r[e+1]=add(v);
   }
   rows.push_back(r);
 }
 cerr<<D<<" registers "<<m<<" projected "<<rows.size()<<endl;
 }
 for(int free:{0,1}){
  vector<int> q(rows.size());
  for(int k=0;;k++){
   unordered_map<W,int> ids;vector<Row> types;vector<int> next;next.reserve(rows.size());
   for(auto [o,x,y]:rows){
    int a=q[x],b=q[y];if(free && a>b)swap(a,b);
    W sig=(W(a)<<32)|(W(b)<<1)|o;
    auto p=ids.emplace(sig,types.size());
    if(p.second)types.push_back({o,a,b});
    next.push_back(p.first->second);
   }
   if(q==next){
    cerr<<D<<" free "<<free<<" types "<<types.size()<<" depth "<<k<<endl;
    if(free)for(auto [o,a,b]:types)cout<<o<<" "<<a<<" "<<b<<"\n";
    break;
   }
   q.swap(next);
  }
 }
}
