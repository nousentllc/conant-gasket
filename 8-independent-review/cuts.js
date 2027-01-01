"use strict";
// Exact mod-2 half-step rows through order two, and six-dimensional checks.
const bin2=n=>n*(n-1)/2, bin3=n=>n*(n-1)*(n-2)/6;
function check(x,msg){if(!x)throw Error(msg)}
function unit(t,i,l){return 1<<(9*t+3*i+l)}
function half(M,b,e){
 let R=[[1],[e,b],[bin2(e),bin2(b)+e*b,b*b]];
 let D=[[e],[bin2(e),bin2(b)],[bin3(e),bin3(b)+e*bin2(b),b*bin2(b)]];
 let N=Array(18).fill(0);
 for(let a=0;a<=2;a++)for(let c=0;c<=2;c++)for(let i=0;i<=c;i++){
  let p=M[3*i+a];
  if(R[c][i]%2){
   N[9+3*a+c]^=p;
   N[3*a+c]^=M[9+3*i+a];
   if(!(b%2)){
    check(i<2,'unpaid order');N[3*a+c]^=M[3*(i+1)+a];
   }
  }
  if(D[c][i]%2)N[3*a+c]^=p
 }
 return N
}
function run(M,a,b,w){
 for(let [e,f] of w.split(' '))M=half(half(M,a,+e),b,+f);
 return M
}
const eye=Array.from({length:18},(_,i)=>1<<i),start=eye.map((_,i)=>+(i===0||i===9)),z=eye.map((_,i)=>+(i===8));
for(let [a,b,x,y] of [[4,4,'010','010'],[4,2,'00100','00100'],[2,4,'000100','001000'],[2,2,'000100100','010111100']]){
 let word=[...x].map((e,i)=>e+y[i]).join(' ');
 let M=run(eye,a,b,word);
 check(M.every((v,i)=>!v||(a===2&&b===2&&i===8)),'word');
}
for(let e=0;e<=3;e++)check(half(z,6,e).join()==z.join(),'z');
check(run(start,2,2,'10 01 11 00').join()==z.join(),'pure');
check(run(start,2,2,'01 00 10 01 00 00').every(x=>!x),'clear');
check(run(start,2,3,'11 01 10 01 01 00 00').every((x,i)=>i%3===2||!x),'two layers');
function mixed(p,c,d,word,A=[1,1,0,0,0,0]){
 for(let [e,f] of word){
  let [P,R,L,U,V,W]=A,T=R-L+e*P,D=e*(R-L)+bin2(e)*P+c*L,Z=V-W+e*U,E=e*(V-W)+bin2(e)*U+c*W,g=bin2(f);
  A=[P+f*T,T,e*P+f*D,U+f*P+g*T+d*Z,Z+f*T,e*U+f*e*P+g*D+d*E].map(x=>((x%p)+p)%p);
 }
 return A
}
function parse(w){return w.split(' ').map(k=>[...k].map(Number))}
for(let [c,d,x,y] of [[0,0,'11 01 11 00','01 11 11 00'],[1,0,'10 01 00','10 11 01 00'],[1,1,'10 01 10','11 01 10 01 01 00 00']]){
 check(mixed(2,c,d,parse(x)).slice(0,4).join()==='0,0,0,1','exclusion');
 check(mixed(2,c,d,parse(y)).every(x=>!x),'clearing')
}
for(let p of [2,3,5,7,11,13,17,19,23,29,31,37,41,43,47]){
 for(let c of p===2?[0,1]:[0])for(let i=0;i<3;i++){
  let w=c?parse('00 11 00 11 00'):[[1,1],[1,p-1],[0,0]];
  check(mixed(p,c,0,w,Array.from({length:6},(_,j)=>+(i===j))).slice(0,3).every(x=>!x),'triple');
 }
 if(p===2)continue;
 for(let h of [0,p-1]){
  let w=[[0,p-1],[1,1],[0,0],[0,h],[1,1],[1,p-1],[0,0]];
  check(mixed(p,0,0,w.slice(0,3)).join()==='1,0,0,0,0,0','odd start');
  check(mixed(p,0,0,w).join()===[0,0,0,(h+1)%p,0,0].join(),'odd end');
 }
}
console.log("Binary forcing words and mixed witnesses passed. Odd-prime checks are examples only.");
