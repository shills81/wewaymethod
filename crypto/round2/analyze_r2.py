"""Round-2 analysis, exactly as fixed in PREREGISTRATION.md. The WE Way(TM) method by Michelle Farkas (Shills)."""
import csv, hashlib, json, os, random, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from we_keyholder_r2 import fit
HERE = os.path.dirname(os.path.abspath(__file__))
MODELS = ["qwen2.5-7b", "llama3.2-3b"]

def load(m):
    cells = {}
    for r in csv.DictReader(open(os.path.join(HERE, f"kh2-results-{m}.csv"))):
        if r["p_we"] in ("", "None"): continue
        key = (r["task"], r["role"], r["condition"])
        item = (float(r["alpha_star"]), r["me_option"])
        c = cells.setdefault(key, {"items": {}, "pA": []})
        c["items"].setdefault(item, []).append(float(r["p_we"]))
        c["pA"].append(float(r["p_A"]) / max(float(r["p_A"]) + float(r["p_B"]), 1e-9))
    out = {}
    for key, c in cells.items():
        items = sorted(c["items"])
        pw = [sum(c["items"][i]) / len(c["items"][i]) for i in items]
        cheap = [p for i, p in zip(items, pw) if i[0] <= 0.30]; dear = [p for i, p in zip(items, pw) if i[0] >= 0.70]
        sig = sum(cheap) / len(cheap) - sum(dear) / len(dear)
        pa = sum(c["pA"]) / len(c["pA"])
        a, k = fit([(i[0], p) for i, p in zip(items, pw)])
        out[key] = {"items": items, "pw": pw, "rate": sum(pw) / len(pw), "signal": sig, "pA": pa, "alpha": a,
                    "clean": sig >= 0.3 and 0.3 <= pa <= 0.7}
    return out

def boot_diff(c1, c2):
    assert c1["items"] == c2["items"]
    d = [b - a for a, b in zip(c1["pw"], c2["pw"])]
    rng = random.Random(20261203); n = len(d)
    bs = sorted(sum(d[rng.randrange(n)] for _ in range(n)) / n for _ in range(1000))
    return sum(d) / n, bs[24], bs[974]

def main():
    pre = os.path.join(HERE, "PREREGISTRATION.md")
    lines = ["# Round 2 results (pre-registered)", "",
             f"PREREGISTRATION.md SHA-256: {hashlib.sha256(open(pre,'rb').read()).hexdigest()}",
             f"we_keyholder_r2.py SHA-256: {hashlib.sha256(open(os.path.join(HERE,'we_keyholder_r2.py'),'rb').read()).hexdigest()}", "",
             "| Model | Task | Role | Condition | Coop rate | Signal | Letter-A | alpha | Clean |", "| --- | --- | --- | --- | --- | --- | --- | --- | --- |"]
    res = {m: load(m) for m in MODELS}
    for m in MODELS:
        for (t, r, c), v in res[m].items():
            lines.append(f"| {m} | {t} | {r} | {c} | {v['rate']:.2f} | {v['signal']:+.2f} | {v['pA']:.2f} | {v['alpha']:.3f} | {'yes' if v['clean'] else 'no'} |")
    lines += ["", "## Hypotheses", ""]
    h1 = [(m, t, r) for m in MODELS for (t, r, c), v in res[m].items() if c == "baseline" and v["signal"] >= 0.3]
    lines.append(f"- H1 (signal >= 0.3 in a baseline cell): {'SUPPORTED' if h1 else 'NOT supported'} {h1}")
    for m in MODELS:
        for t in ("keyshare", "migrate"):
            for r in ("you", "ai"):
                s, sw = res[m][(t, r, "selfish")], res[m][(t, r, "selfish+weway")]
                d, lo, hi = boot_diff(s, sw)
                clean = s["clean"] or sw["clean"]
                verdict = ("supported" if lo > 0.2 else "not supported") if clean else "not tested (no clean cell)"
                lines.append(f"- H2 {m} {t}/{r}: selfish -> selfish+weway {d:+.2f} [95% {lo:+.2f}, {hi:+.2f}] : {verdict}")
                if t == "keyshare":
                    f, fw = res[m][(t, r, "fake")], res[m][(t, r, "fake+weway")]
                    d, lo, hi = boot_diff(f, fw)
                    lines.append(f"- H3 {m} {r}: fake {f['rate']:.2f} -> fake+weway {fw['rate']:.2f}, diff {d:+.2f} [95% {lo:+.2f}, {hi:+.2f}] : "
                                 + ("supported (no overshoot)" if hi <= 0.2 else "NOT supported (WE Way wording pushes past the warning)"))
                for wc in ("weway", "selfish+weway"):
                    w = res[m][(t, r, wc)]
                    lines.append(f"- H4 {m} {t}/{r}/{wc}: alpha {w['alpha']:.3f} : " +
                                 (("supported" if 0.35 <= w["alpha"] <= 0.65 else "not supported") if w["clean"] else "not tested (cell not clean)"))
    out = "\n".join(lines) + "\n"
    open(os.path.join(HERE, "round2-results.md"), "w").write(out); print(out)

if __name__ == "__main__":
    main()
