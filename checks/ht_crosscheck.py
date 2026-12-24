# Consistency check (not a proof): compares the Euler characteristic chi_a of
# Hayata-Tsushima, Zenodo 25398922, eqs. (9.4) and (9.6), for one colour (k=1),
# e=1 and no auxiliary quadrics (u=0), with the pairing
#   < thetabar_{d-a} - thetabar_{d-a+1}, det(1 + sigma | V) >
# computed from Lemma 8(i) of main.tex (thetabar_j = Phi_j(m_{2+kt})).
# It also prints the affine pairing < theta_{d-a}, det(1+sigma|V) > of Lemma 8(ii),
# which differs for a >= 2 (the general system of HT is not monic).
# Exact rational arithmetic; standard library only. Usage: python3 ht_crosscheck.py

# Cross-check: Hayata-Tsushima chi_a (k=1,e=1,u=0) vs main.tex <theta_{d-a}, sum_r wedge^r V>
from fractions import Fraction as Fr
from math import comb, factorial
N=12
# bivariate series as dict {(i,j):coef} in x (deg i), t or z
def mul(A,B,maxx,maxy):
    C={}
    for (i,j),a in A.items():
        for (k,l),b in B.items():
            if i+k<=maxx and j+l<=maxy:
                C[(i+k,j+l)]=C.get((i+k,j+l),0)+a*b
    return C
# main.tex side: c_n(t) = [x^n] (1+x)/(1-x) * exp(2 t x/(1-x^2))
def main_side(n):
    # exp(2tx/(1-x^2)) = sum_s (2t)^s x^s (1-x^2)^{-s} / s!
    res={}
    for s in range(0,n+1):
        # x^s (1-x^2)^{-s} = sum_m C(s+m-1,m) x^{s+2m}
        for m in range(0,n+1):
            p=s+2*m
            if p>n: break
            cnt = comb(s+m-1,m) if s>0 else (1 if m==0 else 0)
            # multiply by (1+x)/(1-x) = 1 + 2x + 2x^2 + ...
            for r in range(0,n-p+1):
                f = 1 if r==0 else 2
                if p+r==n:
                    res[s]=res.get(s,0)+Fr(2**s*cnt*f, factorial(s))
    return res  # coefficients of t^s
def theta_pair(n,j):
    c=main_side(n)
    tot=0
    for s,v in c.items():
        if s>=j:
            tot+= (-1)**(s-j)*comb(s-1,j-1)*factorial(s)*v
    return tot
# HT side: F_d(x) from sum_d F_d z^d = (1+xz)^3/((1-xz)(1-2z-x^2 z^2))
def HT_F(d):
    # compute series in z with coefficients polynomials in x (dict deg->coef)
    M=d
    # 1/(1-2z-x^2z^2): g_m = 2 g_{m-1} + x^2 g_{m-2}
    g=[{0:1}]
    for m in range(1,M+1):
        a={k:2*v for k,v in g[m-1].items()}
        if m>=2:
            for k,v in g[m-2].items(): a[k+2]=a.get(k+2,0)+v
        g.append(a)
    # 1/(1-xz): coefficient x^m z^m
    h=[]
    for m in range(M+1):
        acc={}
        for i in range(m+1):
            for k,v in g[i].items():
                acc[k+(m-i)]=acc.get(k+(m-i),0)+v
        h.append(acc)
    # (1+xz)^3
    out={}
    for i in range(0,4):
        if i<=M:
            for k,v in h[M-i].items():
                out[k+i]=out.get(k+i,0)+comb(3,i)*v
    return out
def HT_chi(d,a):
    F=HT_F(d)
    # chi_a = [x^a] (1+x)^{a-d-1} F_d(x)
    e=a-d-1
    tot=0
    for k,v in F.items():
        if k<=a:
            # [x^{a-k}] (1+x)^e, e negative: comb generalized
            r=a-k
            # generalized binomial
            num=1
            for i in range(r): num*= (e-i)
            tot+= v*Fr(num,factorial(r))
    return tot
bad=0
for d in range(1,N+1):
    for a in range(0,d):
        j=d-a
        x=theta_pair(d,j); y=HT_chi(d,a)
        if x!=y:
            bad+=1; print("affine pairing differs from HT (expected for a>=2): d=%d a=%d theta=%s HT=%s"%(d,a,x,y))
print("affine comparison, d<=%d: number of (d,a) where they differ:"%N,bad)
print("sample d=6:",[ (a,HT_chi(6,a),theta_pair(6,6-a)) for a in range(6)])

# Projective version: thetabar_j = Phi_j(m_{2+kt}); pairing with psi = det(1+sigma)
# generating: exp(sum_k (2+kt) psi0(k) x^k / k) = ((1+x)/(1-x))^2 exp(2tx/(1-x^2))
def proj_side(n):
    res={}
    for s in range(0,n+1):
        for m in range(0,n+1):
            p=s+2*m
            if p>n: break
            cnt = comb(s+m-1,m) if s>0 else (1 if m==0 else 0)
            # ((1+x)/(1-x))^2 coefficients: c_0=1, c_r = 4r
            r=n-p
            f = 1 if r==0 else 4*r
            res[s]=res.get(s,0)+Fr(2**s*cnt*f, factorial(s))
    return res
def thetabar_pair(n,j):
    if j>n: return 0
    c=proj_side(n); tot=0
    for s,v in c.items():
        if s>=j: tot+=(-1)**(s-j)*comb(s-1,j-1)*factorial(s)*v
    return tot
bad=0
for d in range(1,N+1):
    for a in range(0,d):
        j=d-a
        x=thetabar_pair(d,j)-thetabar_pair(d,j+1); y=HT_chi(d,a)
        if x!=y: bad+=1; print("PROJECTIVE MISMATCH",d,a,x,y)
print("HT chi_a vs <thetabar_{d-a} - thetabar_{d-a+1}, det(1+sigma)>, d<=%d, 0<=a<d: mismatches"%N, bad)
