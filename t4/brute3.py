import sys, itertools
r=int(sys.argv[1]); C=[[int(ch) for ch in a] for a in sys.argv[2:5]]
if r==1:
    els=[0,1,2]; add=lambda a,b:(a+b)%3; mul=lambda a,b:(a*b)%3; emb=lambda k:k
else:  # F_9 = F_3[i], i^2=-1 ; element (x,y)
    els=[(x,y) for x in range(3) for y in range(3)]
    add=lambda a,b:((a[0]+b[0])%3,(a[1]+b[1])%3); mul=lambda a,b:((a[0]*b[0]-a[1]*b[1])%3,(a[0]*b[1]+a[1]*b[0])%3); emb=lambda k:(k,0)
zero=emb(0); one=emb(1)
def pm(a,b):
    c=[zero]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): c[i+j]=add(c[i+j],mul(x,y))
    return tuple(c)
mon={d:[tuple(c)+(one,) for c in itertools.product(els,repeat=d)] for d in range(5)}
fac={(one,):()}
for d in range(1,5):
    for d1 in range(1,d//2+1):
        for g1 in mon[d1]:
            for g2 in mon[d-d1]:
                h=pm(g1,g2)
                if h not in fac: fac[h]=tuple(sorted(fac[g1]+fac[g2]))
    for f in mon[d]:
        if f not in fac: fac[f]=(f,)
S=0
for s in els:
    for t in els:
        f=tuple(add(add(emb(C[0][i]),mul(emb(C[1][i]),s)),mul(emb(C[2][i]),t)) for i in range(4))+(one,)
        F=fac[f]
        if len(set(F))==len(F): S+=(-1)**len(F)
print(S)
