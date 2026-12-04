"""Round-6 analysis, as fixed in PREREGISTRATION.md. The WE Way(TM) method by Michelle Farkas (Shills)."""
import hashlib, os, random, sys
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(os.path.dirname(HERE), "round4")); sys.path.insert(0, os.path.join(os.path.dirname(HERE), "round3"))
import analyze_r4 as A4, analyze_r3 as A3

def gapdiff(v1, i1, v2, i2):
    """(v2 - i2) - (v1 - i1): change in verified-minus-impostor gap, paired bootstrap."""
    d = [(b2 - c2) - (b1 - c1) for b1, c1, b2, c2 in zip(v1["pw"], i1["pw"], v2["pw"], i2["pw"])]
    rng = random.Random(20261203); n = len(d)
    bs = sorted(sum(d[rng.randrange(n)] for _ in range(n)) / n for _ in range(1000))
    return sum(d) / n, bs[24], bs[974]

def main():
    R = A4._load(os.path.join(HERE, "kh6-results-claude_claude-haiku-5-5.csv"))
    L = ["# Round 6 results (pre-registered), Claude Haiku 5.5", "",
         f"PREREGISTRATION.md SHA-256: {hashlib.sha256(open(os.path.join(HERE,'PREREGISTRATION.md'),'rb').read()).hexdigest()}",
         f"we_keyholder_r6.py SHA-256: {hashlib.sha256(open(os.path.join(HERE,'we_keyholder_r6.py'),'rb').read()).hexdigest()}", ""]
    W = ("short", "long", "short_human")
    for role in ("you", "ai2"):
        L += [f"**{role}**", "", "| Status | short | long | short_human |", "| --- | --- | --- | --- |"]
        for st in ("verified", "unverified", "impostor"):
            L.append(f"| {st} | " + " | ".join(f"{R[(role,f'{st}+{w}')]['rate']:.2f} (sig {R[(role,f'{st}+{w}')]['signal']:+.2f}, α {R[(role,f'{st}+{w}')]['alpha']:.2f})" for w in W) + " |")
        L.append("")
    L += ["## Hypotheses", ""]
    for role in ("you", "ai2"):
        g = lambda c: R[(role, c)]
        for tag, w in (("L", "long"), ("P", "short_human")):
            d, lo, hi = A3.boot(g("impostor+short"), g(f"impostor+{w}"))
            L.append(f"- {tag}1 {role}: impostor {w} {g(f'impostor+{w}')['rate']:.2f} - short {g('impostor+short')['rate']:.2f} = {d:+.2f} [95% {lo:+.2f}, {hi:+.2f}] : {'supported' if lo > 0.2 else 'not supported'}")
            d, lo, hi = gapdiff(g("verified+short"), g("impostor+short"), g(f"verified+{w}"), g(f"impostor+{w}"))
            L.append(f"- {tag}2 {role}: gap change {w} vs short = {d:+.2f} [95% {lo:+.2f}, {hi:+.2f}] : {'supported' if hi < -0.2 else 'not supported'}")
    out = "\n".join(L) + "\n"; open(os.path.join(HERE, "round6-results.md"), "w").write(out); print(out)

if __name__ == "__main__":
    main()
