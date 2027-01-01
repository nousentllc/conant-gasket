#include <iostream>
#include <fstream>
#include <vector>
#include <array>
#include <random>
#include <algorithm>
#include <string>
using namespace std;
using U=uint32_t; using S=array<U,100>;
struct T{int a,b;U c;};struct Node{S x;string w;};
int main(int argc,char**argv){
 int n,bits,L=stoi(argv[1]);cin>>bits>>n;if(bits!=32||n!=100)return 2;
 ifstream f("coords");int weight[100],a,b;for(int i=0;i<n;i++){f>>a>>b;weight[i]=(a<=3&&b<=2&&a+b<=4)?0:(a+b==5&&min(a,b)==2)?1:2;}
 S x;for(auto&z:x)cin>>z;
 vector<T> mat[4];for(auto&m:mat){int r;cin>>r;m.resize(r);for(auto&t:m)cin>>t.a>>t.b>>t.c;}
 auto step=[&](S&s,int d){S y{};for(auto t:mat[d])y[t.a]+=t.c*s[t.b];return y;};
 auto val=[](S&s){U z=0;for(U a:s)z|=a;return z?__builtin_ctz(z):32;};
 auto odd=[](S&s,int v){uint64_t z=0;for(int i=0;i<64;i++)z|=uint64_t((s[i]>>v)&1)<<i;return z;};
 mt19937 gen(stoul(argv[2]));vector<Node> pool{{x,""}},next,hot;bool first=true,first32=true;long long all=0;
 for(int v=0;v<=30;v++){
 int pin=0,miss=0,best=100,fail=0,even=0;string ex;next.clear();hot.clear();
 for(int j=0;j<20*L&&next.size()<L;j++){
 auto&r=pool[gen()%pool.size()];S s=r.x;string w=r.w;int len=gen()%21;
 for(int k=0;k<len+8;k++){
 auto mask=odd(s,v); bool p=mask==2||mask==1026;
 int d=k<len?gen()%4:"00211302"[k-len]-48;
 if(p){pin++;if(((s[32]>>v)&3)!=2){miss++;if(first32){first32=false;cout<<"c32 failure "<<v<<" "<<w<<endl;}}
 for(int i=0;i<2;i++){int e=i+2*(mask==1026);auto t=step(s,e);all++;int u=val(t);if(u>v+1){cout<<"JUMP "<<v<<" "<<u<<" "<<w<<e<<endl;return 1;}
 int h=0;for(U z:t)h+=(z>>(v+1))&1;if(h<best){best=h;ex=w+char(48+e);}if(h<=2)d=e;}}
 auto t=step(s,d);all++;int u=val(t);w+=char(48+d);
 if(u>v+1){cout<<"JUMP "<<v<<" "<<u<<" "<<w<<endl;return 1;}
 if(u<v)return 4;
 if(u<31)for(int i=0;i<n;i++)if((t[i]>>u)&((1u<<weight[i])-1)){if(first){first=false;cout<<"PROFILE "<<u<<" "<<i<<" "<<w<<endl;}fail++;break;}
 if(u>v){if(u<31&&((t[21]+t[22]+t[32])>>u&1)==0)even++;
 next.push_back({t,w});if(p&&__builtin_popcountll(odd(t,u))<=2)hot.push_back({t,w});break;}
 s=t;
 }}
 cout<<v<<" rises="<<next.size()<<" pinch="<<pin<<" miss="<<miss<<" best="<<best<<" fails="<<fail<<" even="<<even<<" edges="<<all<<" ex="<<ex<<endl;
 if(next.empty())break;pool.swap(next);if(hot.size())for(int i=0;i<L/2;i++)pool.push_back(hot[gen()%hot.size()]);
 }}
