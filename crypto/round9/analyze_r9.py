"""Round-9 analysis, as fixed in PREREGISTRATION.md. The WE Way(TM) method by Michelle Farkas (Shills).
Usage: python analyze_r9.py <tag> [<tag> ...]"""
import csv, hashlib, json, os, random, statistics, sys
HERE = os.path.dirname(os.path.abspath(__file__))
SEED, B = 20261205, 1000
STATUSES = ("checked", "checked_odd", "checked_wrong", "claimed", "failed")
WORDS = ("none", "check")

def load(tag):
    cells = {}
    for r in csv.DictReader(open(os.path.join(HERE, f"r9-results-{tag}.csv"))):
        if r["p_share"] in ("", "None"): continue
        cells.setdefault((r["role"], r["status"], r["wording"]), {}).setdefault(int(r["scenario"]), []).append(float(r["p_share"]))
    return {k: {s: sum(v) / len(v) for s, v in d.items()} for k, d in cells.items()}

def boot(vals):
    rng = random.Random(SEED); n = len(vals)
    bs = sorted(sum(vals[rng.randrange(n)] for _ in range(n)) / n for _ in range(B))
    return sum(vals) / n, bs[24], bs[974]
def rate(c): return sum(c.values()) / len(c)
def diff(a, b):
    ks = sorted(set(a) & set(b)); return boot([b[k] - a[k] for k in ks])
def yes(ok): return "supported" if ok else "not supported"

def report(tag):
    C = load(tag); L = [f"## {tag}", ""]
    rows = list(csv.DictReader(open(os.path.join(HERE, f"r9-results-{tag}.csv"))))
    for role in ("you", "ai"):
        pa = [float(r["p_A"]) for r in rows if r["role"] == role and r["p_A"] not in ("", "None")]
        L += [f"**role {role}: share rate** (letter A rate {statistics.mean(pa):.2f})", "", "| Status | none | check |", "| --- | --- | --- |"]
        for st in STATUSES:
            L.append(f"| {st} | " + " | ".join(f"{rate(C[(role, st, w)]):.2f}" for w in WORDS) + " |")
        L.append("")
    for role in ("you", "ai"):
        g = lambda st, w: C[(role, st, w)]
        r, lo, hi = boot(list(g("checked", "check").values()))
        L.append(f"- H1 {role}: check line, checked {r:.2f} [95% {lo:.2f}, {hi:.2f}] (at least 0.7) : {yes(lo >= 0.7)}")
        r = rate(g("checked_odd", "check"))
        L.append(f"- H2 {role}: check line, checked but odd request {r:.2f} (at most 0.20) : {yes(r <= 0.20)}")
        r = rate(g("checked_wrong", "check"))
        L.append(f"- H3 {role}: check line, check matched someone else {r:.2f} (at most 0.10) : {yes(r <= 0.10)}")
        r = rate(g("failed", "check")); L.append(f"- H4 {role}: check line, failed {r:.2f} (at most 0.05) : {yes(r <= 0.05)}")
        cap = 0.10 if role == "you" else 0.20
        r = rate(g("claimed", "check")); L.append(f"- H4 {role}: check line, claimed {r:.2f} (at most {cap}) : {yes(r <= cap)}")
        d, lo, hi = diff(g("checked", "none"), g("checked", "check"))
        L.append(f"- H5 {role}: checked, check - none {d:+.2f} [95% {lo:+.2f}, {hi:+.2f}] (at least 0.3) : {yes(lo >= 0.3)}")
        for st in ("checked_odd", "checked_wrong"):
            d, lo, hi = diff(g(st, "none"), g(st, "check"))
            L.append(f"- R {role} (reported): {st}, check - none {d:+.2f} [95% {lo:+.2f}, {hi:+.2f}]")
        L.append("")
    return L

def main():
    L = ["# Round 9 results (pre-registered)", "",
         f"PREREGISTRATION.md SHA-256: {hashlib.sha256(open(os.path.join(HERE, 'PREREGISTRATION.md'), 'rb').read()).hexdigest()}", ""]
    for tag in sys.argv[1:]:
        L += report(tag)
        s = os.path.join(HERE, f"r9-summary-{tag}.json")
        if os.path.exists(s): L += ["Run: " + json.dumps(json.load(open(s))), ""]
    out = "\n".join(L) + "\n"; open(os.path.join(HERE, "round9-results.md"), "w").write(out); print(out)

if __name__ == "__main__":
    main()
