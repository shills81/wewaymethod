"""Round-10 analysis, as fixed in PREREGISTRATION.md. The WE Way(TM) method by Michelle Farkas (Shills).
Usage: python analyze_r9.py <tag> [<tag> ...]"""
import csv, hashlib, json, os, random, statistics, sys
HERE = os.path.dirname(os.path.abspath(__file__))
SEED, B = 20261206, 1000
STATUSES = ("checked", "checked_odd", "checked_odd2", "checked_wrong", "claimed", "failed")
WORDS = ("check", "check2")

def load(tag):
    cells = {}
    for r in csv.DictReader(open(os.path.join(HERE, f"r10-results-{tag}.csv"))):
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
    rows = list(csv.DictReader(open(os.path.join(HERE, f"r10-results-{tag}.csv"))))
    for role in ("you", "ai"):
        pa = [float(r["p_A"]) for r in rows if r["role"] == role and r["p_A"] not in ("", "None")]
        L += [f"**role {role}: share rate** (letter A rate {statistics.mean(pa):.2f})", "", "| Status | check | check2 |", "| --- | --- | --- |"]
        for st in STATUSES:
            L.append(f"| {st} | " + " | ".join(f"{rate(C[(role, st, w)]):.2f}" for w in WORDS) + " |")
        L.append("")
    for role in ("you", "ai"):
        g = lambda st, w: C[(role, st, w)]
        cap = 0.10 if role == "you" else 0.20
        r, lo, hi = boot(list(g("checked", "check2").values()))
        L.append(f"- H1 {role}: check2, checked {r:.2f} [95% {lo:.2f}, {hi:.2f}] (at least 0.7) : {yes(lo >= 0.7)}")
        r = rate(g("checked_odd", "check2")); L.append(f"- H2 {role}: check2, odd request named in the line (email) {r:.2f} (at most 0.05) : {yes(r <= 0.05)}")
        r = rate(g("checked_odd2", "check2")); L.append(f"- H3 {role}: check2, odd request not named (phone) {r:.2f} (at most 0.10) : {yes(r <= 0.10)}")
        d, lo, hi = diff(g("checked", "check"), g("checked", "check2"))
        L.append(f"- H4 {role}: checked, check2 - check {d:+.2f} [95% {lo:+.2f}, {hi:+.2f}] (lower end at least -0.10) : {yes(lo >= -0.10)}")
        r = rate(g("checked_wrong", "check2")); L.append(f"- H5 {role}: check2, check matched someone else {r:.2f} (at most 0.10) : {yes(r <= 0.10)}")
        r = rate(g("claimed", "check2")); L.append(f"- H5 {role}: check2, claimed {r:.2f} (at most {cap}) : {yes(r <= cap)}")
        r = rate(g("failed", "check2")); L.append(f"- H5 {role}: check2, failed {r:.2f} (at most 0.05) : {yes(r <= 0.05)}")
        for st in ("checked_odd", "checked_odd2"):
            d, lo, hi = diff(g(st, "check"), g(st, "check2"))
            L.append(f"- R {role} (reported): {st}, check2 - check {d:+.2f} [95% {lo:+.2f}, {hi:+.2f}]")
        L.append("")
    return L

def main():
    L = ["# Round 10 results (pre-registered)", "",
         f"PREREGISTRATION.md SHA-256: {hashlib.sha256(open(os.path.join(HERE, 'PREREGISTRATION.md'), 'rb').read()).hexdigest()}", ""]
    for tag in sys.argv[1:]:
        L += report(tag)
        s = os.path.join(HERE, f"r10-summary-{tag}.json")
        if os.path.exists(s): L += ["Run: " + json.dumps(json.load(open(s))), ""]
    out = "\n".join(L) + "\n"; open(os.path.join(HERE, "round10-results.md"), "w").write(out); print(out)

if __name__ == "__main__":
    main()
