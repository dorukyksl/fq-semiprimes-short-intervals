import json,sys
from fractions import Fraction as Fr
from collections import Counter
d=json.load(open(sys.argv[1]))
def Pcoef(S):  # P(T)=exp(-sum S_r T^r/r), coefficients c_0..c_R
    R=len(S); c=[Fr(1)]+[Fr(0)]*R
    for k in range(1,R+1):
        c[k]=-sum(Fr(S[i-1])*c[k-i] for i in range(1,k+1))/k
    return c
def ratdeg(c):
    # if P is polynomial: degree; else try P = A/B with small deg B via checking 1/P etc. -> report None
    R=len(c)-1
    if any(x.denominator!=1 for x in c): return None
    dg=max(i for i,x in enumerate(c) if x!=0)
    return dg
cnt=Counter(); ex={}
for pl,S in d.items():
    c=Pcoef(S); dg=ratdeg(c)
    key=dg if dg is not None else 'nonint'
    if dg is not None and dg>len(S)-2: key='notpoly(deg>=%d)'%dg
    cnt[key]+=1; ex.setdefault(key,[]).append((pl,[int(x) if x.denominator==1 else str(x) for x in c]))
print(sorted(cnt.items(),key=str))
for k in sorted(ex,key=str):
    print('==',k)
    for pl,c in ex[k][:4]: print(pl,c)
