import random, subprocess, json, sys
from concurrent.futures import ThreadPoolExecutor
random.seed(430); KMAX=int(sys.argv[1]); NP=int(sys.argv[2])
planes=[]
while len(planes)<NP:
    p=tuple(''.join(random.choice('0123') for _ in range(4)) for _ in range(3))
    if p[1]!='0000' and p[2]!='0000' and p not in planes: planes.append(p)
def run(j):
    p,k=j; return j,int(subprocess.check_output(['./planes4',str(k),*p]))
res={}
jobs=[(p,k) for p in planes for k in range(1,KMAX+1)]
with ThreadPoolExecutor(8) as ex:
    for j,v in ex.map(run,sorted(jobs,key=lambda j:-j[1])): res.setdefault(j[0],{})[j[1]]=v
json.dump({' '.join(p):[res[p][k] for k in range(1,KMAX+1)] for p in planes},open('S4_k%d.json'%KMAX,'w'),indent=0); print('done')
