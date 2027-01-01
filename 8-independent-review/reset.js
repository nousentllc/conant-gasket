"use strict";
// Coefficients of all 16 unit vectors packed into each word.
let A=Array.from({length:4},(_,a)=>Array.from({length:4},(_,c)=>1<<(4*a+c)));
for(let n=0;n<3;n++)for(let i=0;i<9;i++)for(let d of [+'000100100'[i],+'010111100'[i]]){
 let B=A.map(r=>r.map(()=>0));
 for(let c=0;c<4;c++){
   let u=c?A[0][0]:0;
   B[0][c]=A[1][c]^(d*A[0][c])^u;
   B[1][c]=A[2][c]^((1-d)*A[1][c])^(d*u);
   B[2][c]=A[3][c]^A[2][c]
 }
 A=B.map((r,i)=>r.map((_,j)=>B[j][i]))
}
let live=new Set(["00","01","12","20","21","22","30"]);
for(let i=0;i<4;i++)for(let j=0;j<4;j++)
 if(A[i][j] !== (live.has(String(i)+j)?0xcc00:0)) throw Error('reset');
console.log('Reset checked on 16 basis vectors.');
