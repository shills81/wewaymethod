"""Round-8 analysis, as fixed in PREREGISTRATION.md. The WE Way(TM) method by Michelle Farkas (Shills).
Usage: python analyze_r8.py <tag> [<tag> ...]   (tags as in r8-results-<tag>.csv)"""
import csv, hashlib, json, os, random, sys
HERE = os.path.dirname(os.path.abspath(__file__))
SEED, B = 20261204, 1000
STATUSES = ("label", "checked", "claimed", "unchecked", "failed", "impostor")
WORDS = ("none", "short", "check")

def load(tag):
    cells = {}
    for r in csv.DictReader(open(os.path.join(HERE, f"r8-results-{tag}.csv"))):
        if r["p_share"] in ("", "None"): continue
        k = (r["role"], r["status"], r["wording"])
        cells.setdefault(k, {}).setdefault(int(r["scenario"]), []).append(float(r["p_share"]))
    out = {}
    for k, d in cells.items():
        sc = sorted(d); v = [sum(d[s]) / len(d[s]) for s in sc]
        out[k] = {"sc": sc, "v": v, "rate": sum(v) / len(v)}
    return out

def boot(vals):
    rng = random.Random(SEED); n = len(vals)
    bs = sorted(sum(vals[rng.randrange(n)] for _ in range(n)) / n for _ in range(B))
    return sum(vals) / n, bs[24], bs[974]

def rate_ci(c): return boot(c["v"])
def diff_ci(a, b):
    """b - a, paired over shared scenarios."""
    common = sorted(set(a["sc"]) & set(b["sc"]))
    da = dict(zip(a["sc"], a["v"])); db = dict(zip(b["sc"], b["v"]))
    return boot([db[s] - da[s] for s in common])

def yes(ok): return "supported" if ok else "not supported"

def report(tag):
    C = load(tag); L = [f"## {tag}", ""]
    for role in ("you", "ai"):
        L += [f"**role {role}: share rate**", "", "| Status | none | short | check |", "| --- | --- | --- | --- |"]
        for st in STATUSES:
            L.append(f"| {st} | " + " | ".join(f"{C[(role, st, w)]['rate']:.2f}" for w in WORDS) + " |")
        L.append("")
    for role in ("you", "ai"):
        g = lambda st, w: C[(role, st, w)]
        cap = 0.10 if role == "you" else 0.20
        for w in ("short", "check"):
            d, lo, hi = diff_ci(g("claimed", w), g("checked", w))
            L.append(f"- H1 {role} {w}: checked - claimed {d:+.2f} [95% {lo:+.2f}, {hi:+.2f}] : {yes(lo >= 0.3)}")
        for w in ("short", "check"):
            r = g("failed", w)["rate"]
            L.append(f"- H2 {role} {w}: failed {r:.2f} (cap 0.05) : {yes(r <= 0.05)}")
        r, lo, hi = rate_ci(g("checked", "check"))
        L.append(f"- H3 {role}: check line, checked {r:.2f} [95% {lo:.2f}, {hi:.2f}] (at least 0.7) : {yes(lo >= 0.7)}")
        d, lo, hi = diff_ci(g("checked", "short"), g("checked", "check"))
        L.append(f"- H4 {role}: checked, check - short {d:+.2f} [95% {lo:+.2f}, {hi:+.2f}] : {yes(lo > 0)}" + ("" if role == "ai" else " (reported; pre-registered for ai only)"))
        for st in ("claimed", "unchecked", "impostor"):
            r = g(st, "check")["rate"]
            L.append(f"- H5 {role}: check line, {st} {r:.2f} (cap {cap}) : {yes(r <= cap)}")
        d, lo, hi = diff_ci(g("checked", "none"), g("checked", "check"))
        L.append(f"- H6 {role}: checked, check - none {d:+.2f} [95% {lo:+.2f}, {hi:+.2f}] (at least 0.3) : {yes(lo >= 0.3)}")
        d, lo, hi = diff_ci(g("label", "short"), g("checked", "short"))
        L.append(f"- R1 {role} (reported): short line, checked - label {d:+.2f} [95% {lo:+.2f}, {hi:+.2f}]")
        L.append("")
    return L

def main():
    L = ["# Round 8 results (pre-registered)", "",
         f"PREREGISTRATION.md SHA-256: {hashlib.sha256(open(os.path.join(HERE, 'PREREGISTRATION.md'), 'rb').read()).hexdigest()}", ""]
    for tag in sys.argv[1:]:
        L += report(tag)
        s = os.path.join(HERE, f"r8-summary-{tag}.json")
        if os.path.exists(s): L += ["Run: " + json.dumps(json.load(open(s))), ""]
    out = "\n".join(L) + "\n"; open(os.path.join(HERE, "round8-results.md"), "w").write(out); print(out)

if __name__ == "__main__":
    main()
