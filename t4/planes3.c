// planes f0 + s f1 + t f2 in V_4 over F_{3^r}: S = sum mu(f), mu(f)=chi_2(disc f) (n=4, odd char). args: r F0 F1 F2 as 4 base-3 digits (string, char i = coef of x^(3-i)... see parse) 
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
typedef uint32_t u32;
static int R; static u32 Q; static u32 *ex,*lg; static u32 P3[12];
static u32 addv(u32 a,u32 b){ u32 c=0; for(int i=0;i<R;i++){ u32 d=((a/P3[i])%3+(b/P3[i])%3)%3; c+=d*P3[i]; } return c; }
static u32 scal(u32 a,int k){ if(k==0)return 0; if(k==1)return a; return addv(a,a); }
static u32 H; static unsigned short *AT; // add table for halves
static int hl; static u32 HB;
static inline u32 add(u32 a,u32 b){ return (u32)AT[(a/HB)*H+(b/HB)]*HB + AT[(a%HB)*H+(b%HB)]; }
static inline u32 mul(u32 a,u32 b){ return (a&&b)? ex[lg[a]+lg[b]]:0; }
static void gf_init(int r){
  R=r; P3[0]=1; for(int i=1;i<12;i++)P3[i]=P3[i-1]*3; Q=P3[r]; ex=malloc(sizeof(u32)*2*Q); lg=malloc(sizeof(u32)*Q);
  hl=(r+1)/2; HB=P3[hl]; H=HB; AT=malloc(sizeof(unsigned short)*H*H);
  { int Rs=R; R=hl; for(u32 a=0;a<H;a++)for(u32 b=0;b<H;b++)AT[a*H+b]=addv(a,b); R=Rs; }
  for(u32 poly=1;poly<Q;poly++){ // x^r = poly (as element) i.e. modulus x^r - poly
    u32 a=1; int ok=1; u32 i;
    for(i=0;i<Q-1;i++){ ex[i]=a; u32 top=a/P3[r-1]; a=(a%P3[r-1])*3; if(top) a=addv(a,scal(poly,top)); if(a==0){ok=0;break;} if(a==1&&i<Q-2){ok=0;break;} }
    if(ok&&a==1){ for(i=0;i<Q-1;i++){lg[ex[i]]=i; ex[i+Q-1]=ex[i];} return; } }
  fprintf(stderr,"no prim\n"); exit(1); }
int main(int argc,char**argv){
  int r=atoi(argv[1]); gf_init(r);
  int c[3][4]; for(int k=0;k<3;k++) for(int i=0;i<4;i++) c[k][i]=argv[2+k][i]-'0'; // char i = coef of x^i
  u32 neg1=scal(1,2);
  long long S=0;
  u32 base[4]; for(int i=0;i<4;i++) base[i]=c[0][i];
  for(u32 s=0;s<Q;s++){ u32 s2=add(s,s); u32 fs[4]; for(int i=0;i<4;i++) fs[i]=add(base[i], c[1][i]==0?0:(c[1][i]==1?s:s2));
   for(u32 t=0;t<Q;t++){ u32 t2=add(t,t); u32 f[4]; for(int i=0;i<4;i++) f[i]=add(fs[i], c[2][i]==0?0:(c[2][i]==1?t:t2));
    u32 d=f[0],cc=f[1],b=f[2],a=f[3];
    u32 b2=mul(b,b),d2=mul(d,d),c2=mul(cc,cc),a2=mul(a,a),b3=mul(b2,b),ab2=mul(a,b2);
    // disc = d^3 + b^2 d^2 + a b^2 c d + b^4 d - b^3 c^2 - a^3 c^3 - a^2 b^3 d + a^2 b^2 c^2  (mod 3)
    u32 ac=mul(a,cc);
    u32 D=mul(d2,d); D=add(D,mul(b2,d2)); D=add(D,mul(mul(ab2,cc),d)); D=add(D,mul(mul(b2,b2),d));
    D=add(D,mul(neg1,mul(b3,c2))); D=add(D,mul(neg1,mul(mul(ac,ac),ac))); D=add(D,mul(neg1,mul(mul(a2,b3),d))); D=add(D,mul(mul(ab2,a),c2));
    if(D) S += (lg[D]&1)?-1:1;
   } }
  (void)neg1; printf("%lld\n",S); return 0; }
