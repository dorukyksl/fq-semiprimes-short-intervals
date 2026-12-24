import itertools, subprocess, sys, json
from concurrent.futures import ThreadPoolExecutor
RMAX=int(sys.argv[1])
vecs=range(1,16); subs=set()
for a in vecs:
    for b in vecs:
        if a!=b: subs.add(frozenset({a,b,a^b}))
planes=[]
for W in sorted(subs,key=sorted):
    w=sorted(W); span={0}|set(W); seen=set()
    for f0 in range(16):
        c=frozenset(f0^x for x in span)
        if c in seen: continue
        seen.add(c); planes.append((min(c),w[0],w[1]))
def b(x): return format(x,'04b')
jobs=[(p,r) for p in planes for r in range(1,RMAX+1)]
def run(j):
    p,r=j
    return j,int(subprocess.check_output(['./planes',str(r),b(p[0]),b(p[1]),b(p[2])]))
res={}
with ThreadPoolExecutor(12) as ex:
    for j,v in ex.map(run,sorted(jobs,key=lambda j:-j[1])): res.setdefault(j[0],{})[j[1]]=v
out={' '.join(map(b,p)):[res[p][r] for r in range(1,RMAX+1)] for p in planes}
json.dump(out,open('S_r%d.json'%RMAX,'w'),indent=0)
print(len(planes),'planes done')
