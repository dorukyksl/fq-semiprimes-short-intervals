// planes f0 + s f1 + t f2 in V_4 with coefficients in F_4, summed over F_{4^k} = F_{2^{2k}}.
// args: k F0 F1 F2 (4 chars each, char i = coef of x^i, digits 0,1,2=w,3=w^2) [lo hi]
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
static int nfac(const u32*f){
  u32 h[N]={0,1,0,0};
  for(int i=0;i<R;i++){u32 c[N]; pmm(h,h,f,c); memcpy(h,c,sizeof h);}
  u32 A[N][N]; u32 col[N]={1,0,0,0};
  for(int i=0;i<4;i++){ for(int j=0;j<4;j++) A[j][i]=col[j]^(i==j); u32 c[N]; pmm(col,h,f,c); memcpy(col,c,sizeof col); }
  return 4-rankm(A,4); }
static inline u32 ev(const u32*f,u32 x){ u32 v=1; for(int i=3;i>=0;i--) v=mul(v,x)^f[i]; return v; }
int main(int argc,char**argv){
  int k=atoi(argv[1]); gf_init(2*k);
  u32 w=ex[(Q-1)/3]; u32 F4[4]={0,1,w,mul(w,w)};
  u32 c[3][4]; for(int a=0;a<3;a++) for(int i=0;i<4;i++) c[a][i]=F4[argv[2+a][i]-'0'];
  u32 lo=0,hi=Q; if(argc>6){lo=strtoul(argv[5],0,10);hi=strtoul(argv[6],0,10);} if(hi>Q)hi=Q;
  long long S=0;
  for(u32 s=lo;s<hi;s++){ u32 fs[4]; for(int i=0;i<4;i++) fs[i]=c[0][i]^mul(c[1][i],s);
   for(u32 t=0;t<Q;t++){
    u32 f[N]; for(int i=0;i<N;i++) f[i]=fs[i]^mul(c[2][i],t);
    u32 a1=f[1],a3=f[3];
    if(a3==0&&a1==0) continue;
    if(a3){ u32 rho=gsqrt(mul(a1,inv(a3))); if(ev(f,rho)==0) continue; }
    S += (nfac(f)&1)?-1:1;
   } }
  printf("%lld\n",S); return 0; }
