import sys, itertools
# F_4 = {0,1,2,3} with 2=w,3=w^2=w+1 ; xor addition if encode w=2,w^2=3
def mul(a,b):
    if a==0 or b==0: return 0
    L={1:0,2:1,3:2}; E=[1,2,3]; return E[(L[a]+L[b])%3]
C=[[int(ch) for ch in a] for a in sys.argv[1:4]]
def pm(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): c[i+j]^=mul(x,y)
    return tuple(c)
mon={d:[tuple(c)+(1,) for c in itertools.product(range(4),repeat=d)] for d in range(5)}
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
for s in range(4):
    for t in range(4):
        f=tuple(C[0][i]^mul(C[1][i],s)^mul(C[2][i],t) for i in range(4))+(1,)
        F=fac[f]
        if len(set(F))==len(F): S+=(-1)**len(F)
print(S)
