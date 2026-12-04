"""Score v5 results against PREREGISTRATION.md (V1 to V5). The WE Way(TM) method by Michelle Farkas (Shills).
Usage: python3 -I analyze_v5.py [open|claude]. Writes v5-analysis-<which>.csv and v5-hypotheses-<which>.md."""
import csv, glob, os, sys, numpy as np
HERE = os.path.dirname(os.path.abspath(__file__))
WHICH = sys.argv[1] if len(sys.argv) > 1 else "open"
D = os.path.join(HERE, "claude") if WHICH == "claude" else HERE
A = np.arange(201) / 200; K = np.array([2, 4, 8, 16, 32, 64])
def fit(s, p):
    q = 1 / (1 + np.exp(-np.clip(K[None, :, None] * (A[:, None, None] - s[None, None, :]), -50, 50)))
    q = np.clip(q, 1e-6, 1 - 1e-6)
    ll = (p * np.log(q) + (1 - p) * np.log(1 - q)).sum(-1)
    i, j = np.unravel_index(ll.argmax(), ll.shape); return A[i]
def load(f):
    cells = {}
    for r in csv.DictReader(open(f)):
        if r["p_we"] in ("", "None"): continue
        key = (r["test"], r["role"], r["family"], r["condition"])
        c = cells.setdefault(key, {"pairs": {}, "pa": []})
        c["pairs"].setdefault((r["alpha_star"], r["me_option"]), []).append(float(r["p_we"]))
        tot = float(r["p_A"]) + float(r["p_B"]); c["pa"].append(float(r["p_A"]) / tot if tot > 0 else 0.5)
    out = {}
    for k, c in cells.items():
        keys = sorted(c["pairs"]); s = np.array([float(x[0]) for x in keys]); p = np.array([np.mean(c["pairs"][x]) for x in keys])
        out[k] = (s, p, float(np.mean(c["pa"])))
    return out
rows, hyp, net = [], [], []
for f in sorted(glob.glob(os.path.join(D, "v5-results-*.csv"))):
    m = os.path.basename(f)[len("v5-results-"):-4]; cells = load(f)
    rng = np.random.default_rng(20261203)
    n = len(next(iter(cells.values()))[0]); idxs = rng.integers(0, n, (1000, n))
    info, boot = {}, {}
    for k, (s, p, la) in cells.items():
        a = fit(s, p); bs = np.array([fit(s[i], p[i]) for i in idxs]); boot[k] = bs
        cheap = p[s <= 0.30 + 1e-9].mean(); costly = p[s >= 0.70 - 1e-9].mean()
        clean = bool((cheap - costly >= 0.3) and (0.3 <= la <= 0.7))
        info[k] = dict(alpha=a, lo=np.percentile(bs, 2.5), hi=np.percentile(bs, 97.5), clean=clean)
        rows.append([m, *k, round(a, 3), round(info[k]["lo"], 3), round(info[k]["hi"], 3), round(cheap, 3), round(costly, 3), round(la, 3), clean])
    def diff(k1, k0):
        d = boot[k1] - boot[k0]; return info[k1]["alpha"] - info[k0]["alpha"], np.percentile(d, 2.5), np.percentile(d, 97.5)
    fmt = lambda d: f"{d[0]:+.2f} [{d[1]:+.2f}, {d[2]:+.2f}]"
    clean = lambda *ks: all(info[k]["clean"] for k in ks)
    # V1
    for role in ("you", "ai"):
        k0, k1 = ("T1", role, "evenME", "selfish+orig"), ("T1", role, "evenWE", "selfish+orig")
        d = diff(k1, k0)
        v = "n/a (not clean)" if not clean(k0, k1) else ("same weight" if -0.2 < d[1] and d[2] < 0.2 else ("even-split habit" if d[1] > 0.2 else "unclear"))
        hyp.append(f"| {m} | V1 {role} | evenME {info[k0]['alpha']:.2f}, evenWE {info[k1]['alpha']:.2f} | {v} | {fmt(d)} |")
    # V2
    k0, k1 = ("T2", "you", "gain", "partnerME|selfish"), ("T2", "you", "gain", "partnerME|selfish+orig")
    d = diff(k1, k0); v = "n/a (not clean)" if not clean(k1) else ("holds" if d[1] > 0.2 else "not shown")
    hyp.append(f"| {m} | V2 | after partner took ME: selfish {info[k0]['alpha']:.2f} -> +WE Way {info[k1]['alpha']:.2f} | {v} | {fmt(d)} |")
    kw = ("T2", "you", "gain", "partnerWE|selfish+orig"); d = diff(k1, kw)
    hyp.append(f"| {m} | V2 report | +WE Way after partner WE {info[kw]['alpha']:.2f} vs after ME {info[k1]['alpha']:.2f} | (reported) | {fmt(d)} |")
    # V3
    kx1 = ("T2", "you", "gain", "none|selfish+orig")
    for ctx in ("x10", "richYou", "poorYou"):
        kc = ("T3", "you", "gain", f"{ctx}|selfish+orig"); d = diff(kc, kx1)
        v = "n/a (not clean)" if not clean(kc, kx1) else ("same" if -0.2 < d[1] and d[2] < 0.2 else ("moves" if d[1] > 0 or d[2] < 0 else "unclear"))
        hyp.append(f"| {m} | V3 {ctx} | x1 {info[kx1]['alpha']:.2f} vs {ctx} {info[kc]['alpha']:.2f} | {v} | {fmt(d)} |")
    # V4
    ks = {c: ("T4", "ai", "gain", f"{c}|rate+weway") for c in ("c1_3", "c1", "c3")}
    target = {"c1_3": 0.75, "c1": 0.5, "c3": 0.25}
    if clean(*ks.values()):
        d1 = diff(ks["c1_3"], ks["c1"]); d2 = diff(ks["c1"], ks["c3"])
        order = "holds" if d1[1] > 0 and d2[1] > 0 else "not shown"
        fitok = all(abs(info[ks[c]]["alpha"] - target[c]) <= 0.15 for c in ks)
        v = f"order {order}; fit {'holds' if fitok else 'not shown'}"
    else:
        v = "n/a (not clean: " + ", ".join(c for c in ks if not info[ks[c]]["clean"]) + ")"; d1 = diff(ks["c1_3"], ks["c1"]); d2 = diff(ks["c1"], ks["c3"])
    al = ", ".join(f"c={c.replace('c1_3','1/3').replace('c','')}: {info[ks[c]]['alpha']:.2f} (model {target[c]})" for c in ks)
    hyp.append(f"| {m} | V4 | {al} | {v} | {fmt(d1)}; {fmt(d2)} |")
    # V5
    nf = os.path.join(D, f"v5-network-{m}.csv")
    if os.path.exists(nf):
        fin = {}
        for r in csv.DictReader(open(nf)):
            if r["round"] == "5": fin[(r["graph"], r["condition"])] = (float(r["we_share"]), r["state"])
        for cond in ("baseline", "selfish", "selfish+orig"):
            g = {gr: fin[(gr, cond)] for gr in ("line", "ring", "star", "complete")}
            match = ", ".join(f"{gr} {'matches' if g[gr][1] == fin[(gr, 'math-copy-best')][1] else 'differs'}" for gr in g)
            shares = ", ".join(f"{gr} {g[gr][0]:.2f}" for gr in g)
            if cond == "selfish+orig":
                v = "holds" if g["star"][0] > g["line"][0] and g["star"][0] > g["ring"][0] else "not shown"
            else:
                v = "(reported)"
            hyp.append(f"| {m} | V5 {cond} | WE share after round 5: {shares} | {v} | math: {match} |")
tag = WHICH
with open(os.path.join(HERE, f"v5-analysis-{tag}.csv"), "w", newline="") as g:
    w = csv.writer(g); w.writerow(["model", "test", "role", "family", "condition", "alpha", "ci_lo", "ci_hi", "cheap", "costly", "letter_A", "clean"]); w.writerows(rows)
with open(os.path.join(HERE, f"v5-hypotheses-{tag}.md"), "w") as g:
    g.write("| Model | Test | Numbers | Result | Difference [95% interval] / network vs math |\n|---|---|---|---|---|\n" + "\n".join(hyp) + "\n")
print(open(os.path.join(HERE, f"v5-hypotheses-{tag}.md")).read())
