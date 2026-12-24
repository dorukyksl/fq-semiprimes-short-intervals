#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
typedef uint32_t u32;
static int R; static u32 Q; static u32 *ex,*lg;
static void gf_init(int r){
  R=r;Q=1u<<r; ex=malloc(sizeof(u32)*2*Q); lg=malloc(sizeof(u32)*Q);
  if(r==1){ex[0]=1;ex[1]=1;lg[1]=0;return;}
  for(u32 poly=1;poly<Q;poly+=2){ // x^r + poly
    u32 a=1; u32 i=0; int ok=1;
    for(i=0;i<Q-1;i++){ ex[i]=a; a<<=1; if(a&Q) a^=(Q|poly); if(a==1 && i<Q-2){ok=0;break;} }
    if(ok && a==1){ for(i=0;i<Q-1;i++){lg[ex[i]]=i; ex[i+Q-1]=ex[i];} return; }
  }
  fprintf(stderr,"no prim poly\n"); exit(1);
}
static inline u32 mul(u32 a,u32 b){ return (a&&b)? ex[lg[a]+lg[b]]:0; }
static inline u32 inv(u32 a){ return ex[(Q-1-lg[a])%(Q-1)]; }
static inline u32 gsqrt(u32 a){ if(!a) return 0; if(R==1) return a; u32 l=lg[a]; return (l&1)? ex[(l+Q-1)/2]: ex[l/2]; }
