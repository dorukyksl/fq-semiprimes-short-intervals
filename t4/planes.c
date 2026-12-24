// planes f0 + s f1 + t f2 in V_4 over F_{2^r}: S = sum_{s,t} mu(f). args: r F0 F1 F2 (binary strings, bit i = coef x^i) lo hi (s-range)
#include "gf.h"
#define N 4
static void pmm(const u32*a,const u32*b,const u32*f,u32*c){
  u32 t[7]={0};
  for(int i=0;i<4;i++) if(a[i]){u32 la=lg[a[i]]; for(int j=0;j<4;j++) if(b[j]) t[i+j]^=ex[la+lg[b[j]]];}
  for(int i=6;i>=4;i--) if(t[i]){ u32 lv=lg[t[i]]; for(int j=0;j<4;j++) if(f[j]) t[i-4+j]^=ex[lv+lg[f[j]]]; }
  for(int i=0;i<4;i++)c[i]=t[i];
}
static int rankm(u32 m[N][N],int n){ int rk=0; for(int c=0;c<n&&rk<n;c++){ int p=-1; for(int i=rk;i<n;i++) if(m[i][c]){p=i;break;} if(p<0)continue;
   if(p!=rk) for(int j=0;j<n;j++){u32 t=m[p][j];m[p][j]=m[rk][j];m[rk][j]=t;}
   u32 iv=inv(m[rk][c]); for(int i=rk+1;i<n;i++) if(m[i][c]){ u32 fac=mul(m[i][c],iv); for(int j=c;j<n;j++) m[i][j]^=mul(fac,m[rk][j]); } rk++; } return rk; }
static int nfac(const u32*f){ // squarefree monic quartic: number of irreducible factors = dim ker(Frob-1) on F[x]/f
  u32 h[N]={0,1,0,0};
  for(int i=0;i<R;i++){u32 c[N]; pmm(h,h,f,c); memcpy(h,c,sizeof h);}
  u32 A[N][N]; u32 col[N]={1,0,0,0};
  for(int i=0;i<4;i++){ for(int j=0;j<4;j++) A[j][i]=col[j]^(i==j); u32 c[N]; pmm(col,h,f,c); memcpy(col,c,sizeof col); }
  return 4-rankm(A,4); }
static inline u32 ev(const u32*f,u32 x){ u32 v=1; for(int i=3;i>=0;i--) v=mul(v,x)^f[i]; return v; }
int main(int argc,char**argv){
  int r=atoi(argv[1]); unsigned F0=strtoul(argv[2],0,2),F1=strtoul(argv[3],0,2),F2=strtoul(argv[4],0,2);
  gf_init(r); u32 lo=0,hi=Q; if(argc>6){lo=strtoul(argv[5],0,10);hi=strtoul(argv[6],0,10);} if(hi>Q)hi=Q;
  long long S=0;
  for(u32 s=lo;s<hi;s++) for(u32 t=0;t<Q;t++){
    u32 f[N]; for(int i=0;i<N;i++) f[i]=((F0>>i)&1)^(((F1>>i)&1)?s:0)^(((F2>>i)&1)?t:0);
    u32 a1=f[1],a3=f[3];
    if(a3==0&&a1==0) continue;
    if(a3){ u32 rho=gsqrt(mul(a1,inv(a3))); if(ev(f,rho)==0) continue; }
    S += (nfac(f)&1)?-1:1;
  }
  printf("%lld\n",S); return 0; }
