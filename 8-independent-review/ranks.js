"use strict";
// Determinants on the first b-by-b block, then binary minors from digits.
function det(M){
 if(!M.length)return 1;
 return M[0].reduce((a,x,j)=>a+(j%2?-x:x)*det(M.slice(1).map(r=>r.filter((_,i)=>i!==j))),0)
}
const r4=[[0,0],[1,0],[0,1],[1,1]],r6=[[0,1],[0,2],[1,1],[1,2],[2,1],[2,2]];
function row([i,j]){
 let v=1,h=j?1+i:1,p=1+j*(1+i),r=1+i,x=i+j*i*(i+1)/2,y=j+(1+i)*j*(j-1)/2,
     yq=j-(i*(i+1)/2)*(j*(j-1)/2);
 return [v,h,p,r-x,y,yq]
}
let d4=det(r4.map(([i,j])=>[1,j?1+i:1,1+j*(1+i),1+i]));
let d6=det(r6.map(row));
function child([v,h,p,r,x,y,w,z],e,f){
 let t=(r+x+e*p)%2,s=(w+z+e*y)%2,u=e*(e-1)/2,g=f*(f-1)/2;
 let X=(e*(p+w+z)+u*y+z+f*(e*(r+x)+u*p+x))%2;
 let Y=(f*(p+s)+g*t+s)%2, W=f*t%2;
 let Z=(f*(e*(p+w+z)+u*y+z)+g*(e*(r+x)+u*p+x)+(e*(w+z)+u*y+z))%2;
 return [e?p:v,f?t:h,(p+s+f*t)%2,t,X,Y,W,Z]
}
function cell(i,j,b){
 let s=[1,1,1,1,0,0,0,0];
 if(i>=b||j>=b)s=child(s,Math.floor(i/b),Math.floor(j/b));
 return child(s,i%b,j%b)
}
let values=[d4,d6];
for(let b of [2,6]){
 let rows=[...r4,[2,1],[0,2],[2,2],b===2?[3,2]:[2,b]];
 values.push(det(rows.map(([i,j])=>cell(i,j,b))));
}
if(values.join(',')!=='-1,-1,1,-1')throw Error('minors');
for(let i=0;i<3;i++)for(let j=0;j<3;j++){
 let [v,h,p,r,x,y,w,z]=cell(i,j,2);if((v+h+z)%2)throw Error('width');
}
console.log("Determinants",values);
