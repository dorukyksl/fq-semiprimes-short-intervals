import itertools, subprocess, sys, json
from concurrent.futures import ThreadPoolExecutor
RMAX=int(sys.argv[1])
V=[v for v in itertools.product(range(3),repeat=4)]
def add(a,b): return tuple((x+y)%3 for x,y in zip(a,b))
def sc(k,a): return tuple((k*x)%3 for x in a)
subs={}
for a in V:
    for b in V:
        sp=frozenset(add(sc(i,a),sc(j,b)) for i in range(3) for j in range(3))
        if len(sp)==9: subs.setdefault(sp,(a,b))
planes=[]
for sp,(a,b) in sorted(subs.items(),key=lambda kv:sorted(kv[0])):
    seen=set()
    for f0 in V:
        c=frozenset(add(f0,x) for x in sp)
        if c in seen: continue
        seen.add(c); planes.append((min(c),a,b))
S=lambda v:''.join(map(str,v))
jobs=[(p,r) for p in planes for r in range(1,RMAX+1)]
def run(j):
    p,r=j
    return j,int(subprocess.check_output(['./planes3',str(r),S(p[0]),S(p[1]),S(p[2])]))
res={}
with ThreadPoolExecutor(12) as ex:
    for j,v in ex.map(run,sorted(jobs,key=lambda j:-j[1])): res.setdefault(j[0],{})[j[1]]=v
out={' '.join(map(S,p)):[res[p][r] for r in range(1,RMAX+1)] for p in planes}
json.dump(out,open('S3_r%d.json'%RMAX,'w'),indent=0)
print(len(planes),'planes done')
