import sys, itertools
IRR={1:0b11,2:0b111,3:0b1011}
def run(r,F0,F1,F2):
    q=1<<r; ir=IRR[r]
    def mul(a,b):
        p=0
        while b:
            if b&1: p^=a
            a<<=1
            if a&q: a^=ir
            b>>=1
        return p
    def pm(a,b):
        c=[0]*(len(a)+len(b)-1)
        for i,x in enumerate(a):
            for j,y in enumerate(b): c[i+j]^=mul(x,y)
        return tuple(c)
    mon={d:[tuple(c)+(1,) for c in itertools.product(range(q),repeat=d)] for d in range(5)}
    fac={(1,):()}
    for d in range(1,5):
        for d1 in range(1,d//2+1):
            for g1 in mon[d1]:
                for g2 in mon[d-d1]:
                    h=pm(g1,g2)
                    if h not in fac: fac[h]=tuple(sorted(fac[g1]+fac[g2]))
        for f in mon[d]:
            if f not in fac: fac[f]=(f,)
    S=0
    for s in range(q):
        for t in range(q):
            f=tuple(((F0>>i)&1)^(s if (F1>>i)&1 else 0)^(t if (F2>>i)&1 else 0) for i in range(4))+(1,)
            F=fac[f]
            if len(set(F))==len(F): S+=(-1)**len(F)
    return S
r=int(sys.argv[1]); print(run(r,int(sys.argv[2],2),int(sys.argv[3],2),int(sys.argv[4],2)))
