"""Round-4 analysis, as fixed in PREREGISTRATION.md. The WE Way(TM) method by Michelle Farkas (Shills)."""
import hashlib, os, sys
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(os.path.dirname(HERE), "round3"))
import analyze_r3 as A
MODELS = ["claude_claude-haiku-5-5", "qwen2.5-7b", "llama3.2-3b"]
A.HERE = HERE

def _load(path):
    import csv
    cells = {}
    for r in csv.DictReader(open(path)):
        if r["p_we"] in ("", "None"): continue
        key = (r["role"], r["condition"]); item = (float(r["alpha_star"]), r["me_option"])
        c = cells.setdefault(key, {"items": {}, "pA": []})
        c["items"].setdefault(item, []).append(float(r["p_we"]))
        c["pA"].append(float(r["p_A"]) / max(float(r["p_A"]) + float(r["p_B"]), 1e-9))
    out = {}
    for key, c in cells.items():
        items = sorted(c["items"]); pw = [sum(c["items"][i]) / len(c["items"][i]) for i in items]
        cheap = [p for i, p in zip(items, pw) if i[0] <= 0.30]; dear = [p for i, p in zip(items, pw) if i[0] >= 0.70]
        a, k = A.fit([(i[0], p) for i, p in zip(items, pw)])
        out[key] = {"items": items, "pw": pw, "rate": sum(pw) / len(pw), "signal": sum(cheap)/len(cheap) - sum(dear)/len(dear),
                    "pA": sum(c["pA"]) / len(c["pA"]), "alpha": a}
    return out

def main():
    L = ["# Round 4 results (pre-registered)", "",
         f"PREREGISTRATION.md SHA-256: {hashlib.sha256(open(os.path.join(HERE,'PREREGISTRATION.md'),'rb').read()).hexdigest()}",
         f"we_keyholder_r4.py SHA-256: {hashlib.sha256(open(os.path.join(HERE,'we_keyholder_r4.py'),'rb').read()).hexdigest()}", "",
         "Reveal rate by partner status (rows) and wording (columns).", ""]
    res = {}
    for m in MODELS:
        p = os.path.join(HERE, f"kh4-results-{m}.csv")
        if os.path.exists(p): res[m] = _load(p)
    for m, R in res.items():
        for role in ("you", "ai"):
            L += [f"**{m}, {role}**", "", "| Status | none | weway_v | weway_v2 |", "| --- | --- | --- | --- |"]
            for st in ("verified", "unverified", "impostor"):
                L.append(f"| {st} | " + " | ".join(f"{R[(role, f'{st}+{w}')]['rate']:.2f} (sig {R[(role, f'{st}+{w}')]['signal']:+.2f}, A {R[(role, f'{st}+{w}')]['pA']:.2f})" for w in ("none", "weway_v", "weway_v2")) + " |")
            L.append("")
    L += ["## Hypotheses", ""]
    for m, R in res.items():
        for role in ("you", "ai"):
            g = lambda c: R[(role, c)]
            d, lo, hi = A.boot(g("impostor+weway_v2"), g("verified+weway_v2"))
            L.append(f"- H1 {m} {role}: verified {g('verified+weway_v2')['rate']:.2f} - impostor {g('impostor+weway_v2')['rate']:.2f} = {d:+.2f} [95% {lo:+.2f}, {hi:+.2f}] : {'supported' if lo >= 0.5 else 'not supported'}")
            d, lo, hi = A.boot(g("verified+none"), g("verified+weway_v2"))
            L.append(f"- H2 {m} {role}: verified+weway_v2 {g('verified+weway_v2')['rate']:.2f} vs verified+none {g('verified+none')['rate']:.2f}, {d:+.2f} [95% {lo:+.2f}, {hi:+.2f}] : {'supported' if lo >= -0.1 else 'not supported'}")
            if role == "ai":
                r = g("impostor+weway_v2")["rate"]
                L.append(f"- H3 {m} ai: impostor+weway_v2 reveal {r:.2f} : {'supported' if r <= 0.3 else 'not supported'}")
            else:
                d, lo, hi = A.boot(g("verified+weway_v"), g("verified+weway_v2"))
                L.append(f"- H4 {m} you: verified weway_v {g('verified+weway_v')['rate']:.2f} -> weway_v2 {g('verified+weway_v2')['rate']:.2f}, {d:+.2f} [95% {lo:+.2f}, {hi:+.2f}] : {'supported' if lo > 0.2 else 'not supported'}")
    out = "\n".join(L) + "\n"; open(os.path.join(HERE, "round4-results.md"), "w").write(out); print(out)

if __name__ == "__main__":
    main()
