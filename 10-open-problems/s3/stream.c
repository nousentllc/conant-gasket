/* S3 binary gasket, strict right-products. C99, streaming space O(2^depth). */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <assert.h>
typedef uint8_t U;
typedef uint64_t count_t;
enum { MAX=24 };
static U mul[6][6];
static U *H[MAX], *V[MAX], *P[MAX], *T[MAX], *A[MAX], *R[MAX];
static count_t counts[MAX][MAX];
static int firstx[MAX][MAX], firsty[MAX][MAX];
static int top;
static void row(int n, int y) {
    int m=1<<n;
    U *h=H[n], *v=V[n], *p=P[n], *a=A[n];
    U r=0;
    if(n==top) {
        count_t nc=0;
        for(int x=0;x<m;x++){
            U t=p[x]=mul[p[x]][h[x]];
            U l=mul[r][v[x]];
            r=mul[l][t];
            a[x]=!(t|l); nc+=a[x];
        }
        counts[n][1]+=nc;
        return;
    }
    U *vn=V[n+1], *hn=H[n+1], *t1=T[n], *tmp=R[n];
    for(int x=0;x<m;x++) {
        U t=p[x]=mul[p[x]][h[x]];
        U l=mul[r][v[x]];
        r=mul[l][t];
        hn[2*x]=hn[2*x+1]=h[x];
        vn[2*x]=v[x];vn[2*x+1]=t;
        t1[2*x]=l;t1[2*x+1]=r;
        a[x]=!(t|l);
    }
    row(n+1,2*y);
    U *a2=A[n+1];
    for(int x=0;x<m;x++) tmp[x]=a2[x*2]<a2[x*2+1]? a2[x*2]:a2[x*2+1];
    H[n+1]=t1;
    row(n+1,2*y+1);
    H[n+1]=hn;
    for(int x=0;x<m;x++) if(a[x]) {
        U u=a2[x*2]<a2[x*2+1]?a2[x*2]:a2[x*2+1];
        U k=a[x]=1+(u<tmp[x]?u:tmp[x]);
        if(top>=16 && k>=3)printf("quiet: %d %d %d %d\n",n,x,y,k);
        if(counts[n][k]++==0){firstx[n][k]=x;firsty[n][k]=y;}
    }
}
static void run(int h,int v) {
    for(int i=0;i<=top;i++) {
        int n=1<<i;
        H[i]=calloc(n,1);V[i]=calloc(n,1);P[i]=calloc(n,1);
        A[i]=calloc(n,1);R[i]=calloc(n,1);T[i]=calloc(2*n,1);
        assert(H[i] && V[i] && P[i] && A[i] && R[i] && T[i]);
        for(int j=0;j<MAX;j++)counts[i][j]=0;
    }
    H[0][0]=h;V[0][0]=v;
    row(0,0);
    printf("Frame h=%d v=%d, coordinate labels (translation+3*sign_bit)\n",h,v);
    printf("depth n, #blank for >=1, >=2, ... completed full levels (omit trailing zeros)\n");
    for(int i=0;i<=top;i++){
        for(int j=top-i;j>=1;j--)counts[i][j]+=counts[i][j+1];
        printf("%2d", i);
        for(int j=1;j<=top-i+1 && counts[i][j];j++)printf(" %llu",(unsigned long long)counts[i][j]);
        if(i<=top-2 && counts[i][3]>counts[i][4])printf("  first age3+ (%d,%d)", firstx[i][3],firsty[i][3]);
        printf("\n");
        free(H[i]);free(V[i]);free(P[i]);free(A[i]);free(R[i]);free(T[i]);
    }
    fflush(stdout);
}
int main(int argc, char **argv){
    top=argc>1?atoi(argv[1]):15;
    if(top<2||top>=MAX-1) return 2;
    for(int a=0;a<6;a++)for(int b=0;b<6;b++){
        int c=(a%3+(a<3?b%3:3-b%3))%3;
        mul[a][b]=c+3*((a/3)^(b/3));
    }
    run(1,4);run(4,1);run(4,3);
    return 0;
}
