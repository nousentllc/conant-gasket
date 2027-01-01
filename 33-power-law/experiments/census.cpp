#include <iostream>
#include <vector>
#include <array>
#include <string>
#include <unordered_set>
#include <cstdint>
using namespace std;
struct T{int a,b;unsigned c;};
int main(int argc,char**argv){
 int bits,N;cin>>bits>>N;
 if(bits<2||bits>8||N>80)return 2;
 int lim=stoi(argv[1]);
 unsigned mask=(1u<<bits)-1;
 string x(N,0);for(auto &a:x){unsigned t;cin>>t;a=t;}
 vector<T> mat[4];
 for(auto&v:mat){int m;cin>>m;v.resize(m);for(auto&t:v)cin>>t.a>>t.b>>t.c;}
 auto val=[&](const string&s){unsigned z=1u<<bits;for(unsigned char a:s)z|=a;return __builtin_ctz(z);};
 vector<string> q{x};unordered_set<string> seen{x};
 vector<pair<int,int>> back{{-1,-1}};
 unsigned long long counts[9]={}, rises[9]={};
 for(int i=0;i<(int)q.size();i++){
  string s=q[i];int v=val(s);counts[v]++;
  for(int d=0;d<4;d++){
   string y(N,0);for(auto t:mat[d]) y[t.a]=(y[t.a]+t.c*(unsigned char)s[t.b])&mask;
   int u=val(y);if(u<v)return 3;
   if(u>=v+2){
    string w=to_string(d);for(int j=i;j>0;j=back[j].first)w=to_string(back[j].second)+w;
    cout<<"counterexample "<<bits<<" "<<w<<" "<<v<<" "<<u<<endl;return 1;
   }
   if(u>v)rises[v]++;
   if(u<=bits-2&&seen.insert(y).second){q.push_back(y);back.emplace_back(i,d);}
  }
  if(i+1>=lim&&q.size()>lim){cout<<"cap "<<bits<<" "<<i+1<<" "<<q.size()<<endl;return 0;}
 }
 cout<<"closed "<<bits<<" "<<q.size()<<" states "<<q.size()*4<<" edges";
 for(int i=0;i<bits-1;i++)cout<<" v"<<i<<"="<<counts[i]<<" rises="<<rises[i];
 cout<<endl;
}
