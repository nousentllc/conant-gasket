#include <iostream>
#include <vector>
#include <array>
#include <string>
#include <random>
#include <algorithm>
#include <cstdint>
using namespace std;
struct T{int a,b;unsigned c;};
using State=array<uint32_t,100>;
struct Cell{State x;string w;};
int main(int argc,char**argv){
 int bits,N;cin>>bits>>N;if(bits<3||bits>25||N>100)return 2;
 int limit=stoi(argv[1]);unsigned mask=(1u<<bits)-1;
 State x{};for(int i=0;i<N;i++)cin>>x[i];
 vector<T> mat[4];for(auto&v:mat){int m;cin>>m;v.resize(m);for(auto&t:v)cin>>t.a>>t.b>>t.c;}
 auto val=[&](const State&s){unsigned z=1u<<bits;for(int i=0;i<N;i++)z|=s[i];return __builtin_ctz(z);};
 auto step=[&](const State&s,int d){State y{};for(auto t:mat[d])y[t.a]+=t.c*s[t.b];for(int i=0;i<N;i++)y[i]&=mask;return y;};
 mt19937 gen(18017);
 vector<Cell>A{{x,""}},B;
 for(int v=0;v<=bits-2;v++){
  B.clear();int trials=0;unsigned long long tests=0;
  // Each path starts at a recorded rise. Mix random digits with scheduled W.
  for(;trials<limit*15&&B.size()<limit;trials++){
   auto &root=A[gen()%A.size()];auto s=root.x;string w=root.w;
   if(val(s)!=v)return 3;
   int r=gen()%22+1;
   for(int i=0;i<r+8;i++){
    int d=(i<r?gen()%4:"00211302"[i-r]-'0');w+=char('0'+d);
    s=step(s,d);tests++;int u=val(s);
    if(u<v)return 4;
    if(u>v+1){cout<<"counterexample "<<v<<" -> "<<u<<" at "<<w<<endl;return 1;}
    if(u>v){B.push_back({s,w});break;}
   }
  }
  cout<<"v="<<v<<" trials="<<trials<<" edges="<<tests<<" rises="<<B.size();
  if(B.empty()){cout<<endl;break;}
  cout<<" example="<<B[0].w<<endl;swap(A,B);
 }
}
