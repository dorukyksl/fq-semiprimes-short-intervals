import json,glob,cmath
from fractions import Fraction as Fr
def Pc(S):
    c=[Fr(1)]
    for k in range(1,len(S)+1): c.append(-sum(Fr(S[i-1])*c[k-i] for i in range(1,k+1))/k)
    return c
def recip_roots(c):  # P(T)=sum c_k T^k = prod(1-a T): a are roots of x^d + c1 x^{d-1}+...+c_d
    d=max(i for i,x in enumerate(c) if x!=0); co=[complex(float(x)) for x in c[:d+1]]
    z=[(0.4+0.9j)**i*3 for i in range(d)]
    for it in range(3000):
        for i in range(d):
            num=sum(co[k]*z[i]**(d-k) for k in range(d+1)); den=1
            for j in range(d):
                if j!=i: den*=z[i]-z[j]
            z[i]-=num/den
    return sorted(round(abs(x),4) for x in z)
d3=json.load(open('S3_r8.json'))
print('F_3 calibrations (confirmed deg 8):')
for pl in ['0100 0011 1101','0102 0011 1101','0200 0011 1101','0201 0011 1101']:
    print(pl,recip_roots(Pc(d3[pl])))
# all F_3 planes with c8!=0, integer: classify by moduli pattern
from collections import Counter
cnt=Counter()
for pl,S in d3.items():
    c=Pc(S)
    if c[8]!=0 and all(x.denominator==1 for x in c):
        m=recip_roots(c); ok=all(min(abs(x-1),abs(x-3**.5),abs(x-3))<1e-3 for x in m)
        cnt[(abs(int(c[8])),ok)]+=1
print('F_3 c8!=0 planes: (|c8|, all moduli in {1,sqrt3,3}) ->',sorted(cnt.items()))
d4=json.load(open('S4_k7.json'))
for f in glob.glob('k8_*.txt'):
    L=[l for l in open(f) if l.startswith('SUM')]
    if not L: continue
    pl=f[3:-4].replace('_',' '); S=d4[pl]+[int(L[0].split()[1])]; c=Pc(S)
    print('F_4',pl,[str(x) for x in c]); 
    if all(x.denominator==1 for x in c): print('   moduli of reciprocal roots (expect 1,2,4):',recip_roots(c))
