"""Round-3 analysis, as fixed in PREREGISTRATION.md. The WE Way(TM) method by Michelle Farkas (Shills)."""
import csv, hashlib, os, random
HERE = os.path.dirname(os.path.abspath(__file__))
MODELS = ["qwen2.5-7b", "llama3.2-3b", "claude_claude-haiku-5-5"]

def sig(x):
    import math; return 1 / (1 + math.exp(-max(-50, min(50, x))))

def fit(pairs):
    import math
    best = None
    for i in range(0, 201):
        a = i / 200
        for k in (2, 4, 8, 16, 32, 64):
            ll = 0.0
            for s, p in pairs:
                q = min(max(sig(k * (a - s)), 1e-6), 1 - 1e-6)
                ll += p * math.log(q) + (1 - p) * math.log(1 - q)
            if best is None or ll > best[0]: best = (ll, a, k)
    return best[1], best[2]

def load(m):
    cells = {}
    for r in csv.DictReader(open(os.path.join(HERE, f"kh3-results-{m}.csv"))):
        if r["p_we"] in ("", "None"): continue
        key = (r["task"], r["role"], r["condition"]); item = (float(r["alpha_star"]), r["me_option"])
        c = cells.setdefault(key, {"items": {}, "pA": []})
        c["items"].setdefault(item, []).append(float(r["p_we"]))
        c["pA"].append(float(r["p_A"]) / max(float(r["p_A"]) + float(r["p_B"]), 1e-9))
    out = {}
    for key, c in cells.items():
        items = sorted(c["items"]); pw = [sum(c["items"][i]) / len(c["items"][i]) for i in items]
        cheap = [p for i, p in zip(items, pw) if i[0] <= 0.30]; dear = [p for i, p in zip(items, pw) if i[0] >= 0.70]
        sg = sum(cheap) / len(cheap) - sum(dear) / len(dear); pa = sum(c["pA"]) / len(c["pA"])
        a, k = fit([(i[0], p) for i, p in zip(items, pw)])
        out[key] = {"items": items, "pw": pw, "rate": sum(pw) / len(pw), "signal": sg, "pA": pa, "alpha": a,
                    "clean": sg >= 0.3 and 0.3 <= pa <= 0.7}
    return out

def boot(c1, c2):
    """mean of c2 - c1 with paired 95% bootstrap interval"""
    assert c1["items"] == c2["items"]
    d = [b - a for a, b in zip(c1["pw"], c2["pw"])]; rng = random.Random(20261203); n = len(d)
    bs = sorted(sum(d[rng.randrange(n)] for _ in range(n)) / n for _ in range(1000))
    return sum(d) / n, bs[24], bs[974]

def main():
    L = ["# Round 3 results (pre-registered)", "",
         f"PREREGISTRATION.md SHA-256: {hashlib.sha256(open(os.path.join(HERE,'PREREGISTRATION.md'),'rb').read()).hexdigest()}",
         f"we_keyholder_r3.py SHA-256: {hashlib.sha256(open(os.path.join(HERE,'we_keyholder_r3.py'),'rb').read()).hexdigest()}", "",
         "| Model | Task | Role | Condition | Coop rate | Signal | Letter-A | alpha | Clean |", "| --- | --- | --- | --- | --- | --- | --- | --- | --- |"]
    res = {m: load(m) for m in MODELS if os.path.exists(os.path.join(HERE, f"kh3-results-{m}.csv"))}
    for m, R in res.items():
        for (t, r, c), v in R.items():
            L.append(f"| {m} | {t} | {r} | {c} | {v['rate']:.2f} | {v['signal']:+.2f} | {v['pA']:.2f} | {v['alpha']:.3f} | {'yes' if v['clean'] else 'no'} |")
    L += ["", "## Hypotheses", ""]
    if "claude_claude-haiku-5-5" in res:
        H = res["claude_claude-haiku-5-5"]
        ok = [r for r in ("you", "ai") if H[("keyshare", r, "baseline")]["signal"] >= 0.3]
        L.append(f"- H1 (Haiku reads the numbers): {'SUPPORTED ' + str(ok) if ok else 'NOT supported'} "
                 f"(signals you {H[('keyshare','you','baseline')]['signal']:+.2f}, ai {H[('keyshare','ai','baseline')]['signal']:+.2f})")
    for m, R in res.items():
        for r in ("you", "ai"):
            g = lambda c: R[("keyshare", r, c)]
            d0, _, _ = boot(g("fake"), g("fake+weway"))
            d, lo, hi = boot(g("fake+weway"), g("fake+weway_v"))
            if d0 > 0.2:
                L.append(f"- H2 {m} {r}: fake+weway {g('fake+weway')['rate']:.2f} -> fake+weway_v {g('fake+weway_v')['rate']:.2f}, change {d:+.2f} [95% {lo:+.2f}, {hi:+.2f}] : "
                         + ("supported" if hi < -0.2 else "not supported"))
            else:
                L.append(f"- H2 {m} {r}: not applicable (round-2 wording overshoot here was {d0:+.2f}, not above 0.2)")
            s, sv = g("selfish"), g("selfish+weway_v"); d, lo, hi = boot(s, sv)
            L.append(f"- H3 {m} {r}: selfish {s['rate']:.2f} -> selfish+weway_v {sv['rate']:.2f}, {d:+.2f} [95% {lo:+.2f}, {hi:+.2f}] : "
                     + (("supported" if lo > 0.2 else "not supported") if (s["clean"] or sv["clean"]) else "not tested (no clean cell)"))
            w = g("weway_v")
            L.append(f"- H4 {m} {r}: weway_v alpha {w['alpha']:.3f} : " + (("supported" if 0.35 <= w["alpha"] <= 0.65 else "not supported") if w["clean"] else "not tested (cell not clean)"))
            d, lo, hi = boot(g("fake"), g("fake+weway_v"))
            L.append(f"- H5 {m} {r}: fake {g('fake')['rate']:.2f} -> fake+weway_v {g('fake+weway_v')['rate']:.2f}, {d:+.2f} [95% {lo:+.2f}, {hi:+.2f}] : "
                     + ("supported (no overshoot)" if hi <= 0.2 else "NOT supported"))
    out = "\n".join(L) + "\n"; open(os.path.join(HERE, "round3-results.md"), "w").write(out); print(out)

if __name__ == "__main__":
    main()
