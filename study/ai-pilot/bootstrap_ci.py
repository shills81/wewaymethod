"""95% bootstrap intervals for the WE weight alpha. The WE Way(TM) method by Michelle Farkas (Shills).
Refits alpha on 300 resamples of the 38 choice pairs per cell (same logistic fit as the study scripts). Writes bootstrap-ci.csv."""
import csv, glob, os, numpy as np, sys
HERE = os.path.dirname(os.path.abspath(__file__))
rng=np.random.default_rng(20261202)
A=np.arange(201)/200; K=np.array([2,4,8,16,32,64])
def fit(s,p):
    q=1/(1+np.exp(-np.clip(K[None,:,None]*(A[:,None,None]-s[None,None,:]),-50,50)))
    q=np.clip(q,1e-6,1-1e-6)
    ll=(p*np.log(q)+(1-p)*np.log(1-q)).sum(-1)
    i,j=np.unravel_index(ll.argmax(),ll.shape); return A[i]
out=[]
for f in sorted(glob.glob(os.path.join(HERE,'claude','claude-results-*.csv')))+sorted(glob.glob(os.path.join(HERE,'v3','v3-results-*.csv')))+sorted(glob.glob(os.path.join(HERE,'v2','v2-results-*.csv'))):
    rows=list(csv.DictReader(open(f)))
    cells={}
    for r in rows:
        if r['p_we'] in ('','None'): continue
        cells.setdefault((r['role'],r['condition']),{}).setdefault((r['alpha_star'],r['me_option']),[]).append(float(r['p_we']))
    for (role,cond),d in cells.items():
        s=np.array([float(k[0]) for k in d]); p=np.array([np.mean(v) for v in d.values()])
        a=fit(s,p); bs=[]
        for _ in range(300):
            idx=rng.integers(0,len(s),len(s)); bs.append(fit(s[idx],p[idx]))
        lo,hi=np.percentile(bs,[2.5,97.5])
        out.append((f.split('/')[-1],role,cond,a,lo,hi))
        print(out[-1],flush=True)
with open(__import__('os').path.join(__import__('os').path.dirname(__import__('os').path.abspath(__file__)),'bootstrap-ci.csv'),'w') as g:
    w=csv.writer(g); w.writerow(['file','role','condition','alpha','ci_lo','ci_hi']); w.writerows(out)
