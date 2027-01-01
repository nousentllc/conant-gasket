// Independent parity update in direct coordinates, cyclic renumbering after each cut.
#include <array>
#include <iostream>
#include <unordered_map>
#include <vector>
#include <algorithm>
#include <cassert>
using namespace std;
using W=unsigned long long;
using Row=array<int,3>;
template<int D> void generate(){
 using State=array<W,D>;
 struct Hash{size_t operator()(State const& s)const{
  W h=3;for(W x:s)h=h*1000000007+x+(h>>21);return h;
 }};
 vector<Row> rows;
 {
 unordered_map<State,int,Hash> ids; vector<State> states;
 auto add=[&](State v){auto p=ids.emplace(v,states.size());if(p.second)states.push_back(v);return p.first->second;};
 State seed;seed.fill(1);add(seed);
 for(unsigned u=0;u<states.size();++u){
  State s=states[u];Row row{int(s[0]&1),0,0};
  for(int e:{0,1}){
   State t{};
   for(int a=0;a<(1<<D);a+=2){
    for(int j=0;j<D;j++){
     int lo=(s[j]>>a)&1,hi=e*lo;
     if(j==1){int b=(s[0]>>(a+1))&1;lo^=b^(e*(s[0]>>a&1));hi^=(1-e)*b;}
     t[(j+D-1)%D]|=(W(lo)<<(a/2))|(W(hi)<<(a/2+(1<<(D-1))));
    }
   }
   row[e+1]=add(t);
  }
  rows.push_back(row);
 }
 }
 for(int free:{0,1}){
  vector<int> q(rows.size());
  for(int k=0;;k++){
   unordered_map<W,int> ids;vector<Row> types;vector<int> next;
   for(auto [o,x,y]:rows){
    int a=q[x],b=q[y];if(free && a>b)swap(a,b);
    W sig=(W(a)<<32)|(W(b)<<1)|o;
    auto p=ids.emplace(sig,types.size());
    if(p.second)types.push_back({o,a,b});
    next.push_back(p.first->second);
   }
   if(q==next){
    cerr<<D<<" raw "<<rows.size()<<" free "<<free<<" types "<<types.size()<<" depth "<<k<<"\n";
    if(free)for(auto [o,a,b]:types)cout<<o<<" "<<a<<" "<<b<<"\n";
    break;
   }
   q.swap(next);
  }
 }
}
int main(int argc,char** argv){
 if(argc!=2)return 1;
 switch(atoi(argv[1])){case 5:generate<5>();break;case 6:generate<6>();break;default:return 1;}
}
