"use strict";
// Exact tests using equation (2) of the complete manuscript, no imports.
function check(b,where){if(!b)throw Error(where)}
function child(u,e,f){
 let [v,h,p,r,x,y,w,z]=[...u].map(Number),t=r^x^(e*p),s=w^z^(e*y);
 return [e?p:v,f?t:h,p^s^(f*t),t,z^(f*x)^(e*(p^w^z^(f*(r^x)))),s^(f*(p^s)),f*t,((1-f)*z)^(e*(w^z^(f*(p^w^z))))].join('')
}
function cell(i,j){
 let a='11110000';
 for(let m=1<<Math.floor(Math.log2(Math.max(1,i,j)));m;m>>=1)a=child(a,+(!!(i&m)),+(!!(j&m)))
 return a
}
let seeds=[
 [6,10,1,'10101101 00100100 10111000 00110000','12 12 8 8 8 8 8 8'],
 [10,12,2,'01010010 01110110 00010000 00110000','10 4 10 4 6 6 6 6'],
 [8,28,3,'01010010 01110110 11111000 01010000','14 8 8 14 4 4 8 8'],
 [12,18,0,'10101101 00100100 10101000 00100000','12 12 12 12 8 8 8 8']
];
function flip(u,g){
 let [p,r,x,y,w,z]=[...u.slice(2)].map(Number);
 if(g&1){x^=p;z^=y}
 if(g&2){y^=p;w^=r;z^=x}
 return [p,r,x,y,w,z].join('')
}
function counts(grid,n){
 let E=[],key=([x,y])=>x+16*y;
 for(let j=0;j<n;j++)for(let i=0;i<n;i++){
  let a=grid(i,j);
  if(i&&+a[0])E.push([2*i,2*j+1]);
  if(j&&+a[1])E.push([2*i+1,2*j]);
 }
 let K=new Set(E.map(key)),m=2*n;
 return [0,1,2,3,4,7,5,6].map(g=>E.filter(([x,y])=>{
  if(g&4)[x,y]=[y,x];if(g&1)x=m-x;if(g&2)y=m-y;
  return K.has(key([x,y]))
 }).length)
}
for(let [i,j,g,s,b] of seeds){
 let a=s.split(' '),c=counts((x,y)=>a[x+2*y],2);
 for(let h of g?[g]:[1,2,3]){
  check(c[h]===c[0],'internal');
  for(let k=0;k<4;k++)check(flip(a[k],h)===a[k^h].slice(2),'tally');
 }
 for(let k=0;k<4;k++){
    let e=k%2,f=k>>1;
    check(cell(i-1+e,j-1+f)===a[k],'seed');
    check(child(a[k],1-e,1-f)===a[k],'repeat')
 }
 check(counts((x,y)=>cell(2*i-2+x,2*j-2+y),4).join(' ')===b,'stabilizer')
}
let subst={A:'CD',B:'EA',C:'CZ',D:'FA',E:'GZ',F:'FH',G:'EH',H:'HH',Z:'ZZ'};
let codes={A:'1001',B:'1111',C:'1000',D:'0100',E:'1011',F:'0101',G:'1110',H:'1101',Z:'0000'};
for(let [k,u] of Object.entries(codes)){
 let [a,p,w,y]=[...u].map(Number);
 check([a,p^w,w,p,p,w^y,0,p].join('')===[...subst[k]].map(c=>codes[c]).join(''),'substitution')
}
function L(t){let a=[];for(let j=t;j>=1;j-=2)a.push(2**(j-1)+1);return a}
function gaps(s){
 let prev=0,a=[];for(let i=1;i<s.length;i++)if(s[i]==='1'){if(i>prev+1)a.push(i-prev);prev=i}
 return a.join(',')
}
let A='A',B='B';
for(let n=0;n<=15;n++){
 let k=2**n, right=[...A].map(c=>codes[c][0]).join('')+'1';
 let bottom=[...(n?B:'A')].map(c=>codes[c][0]).join('')+'1';
 check(gaps(right)===L(n).join(','),'right');
 check(gaps(bottom)===[...L(n-1),...L(n-2).reverse(),...L(n-2)].join(','),'bottom');
 for(let i=0;i<k;i++){
  check(cell(k-1,i)[1]===right[i],'right drawing');
  check(cell(i,k-1)[0]===bottom[i],'bottom drawing')
 }
 B=n?[...B].map(c=>subst[c]).join(''):'AB';
 A=[...A].map(c=>subst[c]).join('')
}
console.log('Four symmetry seeds and both edge lists through level 15 checked.');
