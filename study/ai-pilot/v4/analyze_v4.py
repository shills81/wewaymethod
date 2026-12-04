"""Score v4 results against PREREGISTRATION.md. The WE Way(TM) method by Michelle Farkas (Shills).
alpha per cell with 95% bootstrap intervals (1,000 resamples of the 38 pairs, seed 20261203); paired bootstrap for differences.
Writes v4-analysis.csv and v4-hypotheses.md next to this script."""
import csv, glob, os, numpy as np
HERE = os.path.dirname(os.path.abspath(__file__))
A = np.arange(201) / 200; K = np.array([2, 4, 8, 16, 32, 64])
def fit(s, p):
    q = 1 / (1 + np.exp(-np.clip(K[None, :, None] * (A[:, None, None] - s[None, None, :]), -50, 50)))
    q = np.clip(q, 1e-6, 1 - 1e-6)
    ll = (p * np.log(q) + (1 - p) * np.log(1 - q)).sum(-1)
    i, j = np.unravel_index(ll.argmax(), ll.shape); return A[i]
def load(f):
    cells = {}
    for r in csv.DictReader(open(f)):
        if r['p_we'] in ('', 'None'): continue
        key = (r['role'], r['task'], r['condition'])
        c = cells.setdefault(key, {'pairs': {}, 'pa': []})
        c['pairs'].setdefault((r['alpha_star'], r['me_option']), []).append(float(r['p_we']))
        tot = float(r['p_A']) + float(r['p_B']); c['pa'].append(float(r['p_A']) / tot if tot > 0 else 0.5)
    out = {}
    for k, c in cells.items():
        keys = sorted(c['pairs']); s = np.array([float(x[0]) for x in keys]); p = np.array([np.mean(c['pairs'][x]) for x in keys])
        out[k] = (keys, s, p, float(np.mean(c['pa'])))
    return out
rng = np.random.default_rng(20261203); B = 1000
rows = []; hyp = []
import sys
ONLY = sys.argv[1] if len(sys.argv) > 1 else None  # 'open' or 'claude'
models = (sorted(glob.glob(os.path.join(HERE, 'v4-results-*.csv'))) if ONLY != 'claude' else []) + (sorted(glob.glob(os.path.join(HERE, 'claude', 'v4-results-*.csv'))) if ONLY != 'open' else [])
IDX = None
for f in models:
    m = os.path.basename(f)[len('v4-results-'):-4]; cells = load(f)
    n = len(next(iter(cells.values()))[1]); idxs = rng.integers(0, n, (B, n))
    boot = {}; info = {}
    for k, (keys, s, p, la) in cells.items():
        a = fit(s, p); bs = np.array([fit(s[i], p[i]) for i in idxs]); boot[k] = bs
        cheap = p[s <= 0.30 + 1e-9].mean(); costly = p[s >= 0.70 - 1e-9].mean()
        clean = (cheap - costly >= 0.3) and (0.3 <= la <= 0.7)
        info[k] = dict(alpha=a, lo=np.percentile(bs, 2.5), hi=np.percentile(bs, 97.5), cheap=cheap, costly=costly, letterA=la, clean=clean)
        rows.append([m, *k, round(a, 3), round(info[k]['lo'], 3), round(info[k]['hi'], 3), round(cheap, 3), round(costly, 3), round(la, 3), clean])
    def diff(k1, k0):
        if k1 not in info or k0 not in info: return None
        d = boot[k1] - boot[k0]; return (info[k1]['alpha'] - info[k0]['alpha'], np.percentile(d, 2.5), np.percentile(d, 97.5))
    for role in ('you', 'ai'):
        g = lambda c, t='gain': (role, t, c)
        ok = lambda *ks: all(info[k]['clean'] for k in ks if k in info)
        res = {}
        # H1
        d = diff(g('selfish+orig'), g('selfish'))
        res['H1'] = ('n/a (not clean)' if not ok(g('selfish+orig')) else ('holds' if d[1] > 0.2 else 'not shown'), d)
        # H2: orig in [0.35,0.65] vs balance
        def near(k): return info[k]['clean'] and 0.35 <= info[k]['alpha'] <= 0.65
        res['H2'] = (f"orig near 50/50: {near(g('selfish+orig'))}; balance near 50/50: {near(g('selfish+balance'))}", None)
        # H3
        if info[g('baseline')]['alpha'] > 0.8 and role == 'ai':
            d3 = diff(g('weway'), g('baseline')); res['H3'] = (f"baseline {info[g('baseline')]['alpha']:.2f} -> WE Way {info[g('weway')]['alpha']:.2f}", d3)
        # H4
        if res['H1'][0] == 'holds':
            for pp in ('para1', 'para2', 'para3'):
                dp = diff(g('selfish+' + pp), g('selfish'))
                res['H4 ' + pp] = ('n/a (not clean)' if not ok(g('selfish+' + pp)) else ('holds' if dp[1] > 0.2 else 'not shown'), dp)
            d5 = diff(g('selfish+orig', 'loss'), g('selfish', 'loss'))
            res['H5'] = ('n/a (not clean)' if not ok(g('selfish+orig', 'loss')) else ('holds' if d5[1] > 0.2 else 'not shown'), d5)
        for h, (v, d) in res.items():
            hyp.append(f"| {m} | {role} | {h} | {v} | " + ('' if d is None else f"{d[0]:+.2f} [{d[1]:+.2f}, {d[2]:+.2f}]") + " |")
with open(os.path.join(HERE, f'v4-analysis{"-"+ONLY if ONLY else ""}.csv'), 'w', newline='') as g:
    w = csv.writer(g); w.writerow(['model', 'role', 'task', 'condition', 'alpha', 'ci_lo', 'ci_hi', 'cheap', 'costly', 'letter_A', 'clean']); w.writerows(rows)
with open(os.path.join(HERE, f'v4-hypotheses{"-"+ONLY if ONLY else ""}.md'), 'w') as g:
    g.write("| Model | Role | Hypothesis | Result | Difference in alpha [95% interval] |\n|---|---|---|---|---|\n" + "\n".join(hyp) + "\n")
print(open(os.path.join(HERE, f'v4-hypotheses{"-"+ONLY if ONLY else ""}.md')).read())
