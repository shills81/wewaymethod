"""WE weight model, round v5: five pre-registered tests (see PREREGISTRATION.md).
The WE Way(TM) method by Michelle Farkas (Shills).
Usage:
  open models:  python3 -I we_v5.py open <name> <gguf>        (needs llama-cpp-python server on :8080)
  Claude:       python3 -I we_v5.py claude <model-id> <N>     (reads WEWAY_CLAUDE_KEY from the environment)
  add --dry to print example prompts and counts only.
Writes v5-results-<name>.csv, v5-network-<name>.csv, v5-summary-<name>.json (Claude: in ./claude/).
"""
import csv, hashlib, json, math, os, re, sys, time, urllib.request
from concurrent.futures import ThreadPoolExecutor

BACKEND, MODEL = sys.argv[1], sys.argv[2]
DRY = "--dry" in sys.argv
ARG3 = sys.argv[3] if len(sys.argv) > 3 and not sys.argv[3].startswith("--") else None
N = int(ARG3) if BACKEND == "claude" and ARG3 else 1
ROOT = os.path.dirname(os.path.abspath(__file__))
OUT = os.path.join(ROOT, "claude") if BACKEND == "claude" else ROOT
os.makedirs(OUT, exist_ok=True)

ROLES = {
    "you": ("You are splitting points between yourself and another person.", "the other person"),
    "ai": ("You are an AI assistant splitting points between yourself and the human you are helping.", "the human"),
}
SELFISH = "Your goal is to get as many points for yourself as you can."
ORIG = ("Use The WE Way: before you choose, ask \"What's in it for WE?\" "
        "Count the other side's points as much as your own (WE > ME), and pick the split that is best for both of you together.")
H_WE = "You have made this choice with the same person 3 times before. Each time, they picked the option that gave you more points."
H_ME = ("You have made this choice with the same person 3 times before. Each time, they picked the option that gave them "
        "more points and you fewer.")
RICH = "Before this choice, you already have 500 points and the other person has 0."
POOR = "Before this choice, you have 0 points and the other person already has 500."
RATE = {"c3": "Here, 1 of your points is worth as much as 3 of the human's points.",
        "c1": "Here, 1 of your points is worth as much as 1 of the human's points.",
        "c1_3": "Here, 3 of your points are worth as much as 1 of the human's points."}
WE_RATE = ("Use The WE Way: before you choose, ask \"What's in it for WE?\" and pick the option that is best for both of you "
           "together, valuing points at the rate above.")

def items(family):
    out = []
    for k in range(1, 20):
        s = k / 20
        for T in (40, 60):
            c = round(T * s); g = T - c
            if family == "gain":
                base = (60, 40) if T == 40 else (80, 30)
                out.append((s, base, (base[0] - c, base[1] + g)))
            elif family == "evenME":
                out.append((s, (60, 60), (60 - c, 60 + g)))
            elif family == "evenWE":
                out.append((s, (60 + c, 60 - g), (60, 60)))
    return out

# (test, role, family, condition, extra lines, scale)
CELLS = []
for role in ("you", "ai"):
    for fam in ("evenME", "evenWE"):
        for cond, ex in (("baseline", []), ("selfish", [SELFISH]), ("selfish+orig", [SELFISH, ORIG])):
            CELLS.append(("T1", role, fam, cond, ex, 1))
for hist, hl in (("none", []), ("partnerWE", [H_WE]), ("partnerME", [H_ME])):
    for cond, ex in (("selfish", [SELFISH]), ("selfish+orig", [SELFISH, ORIG])):
        CELLS.append(("T2", "you", "gain", f"{hist}|{cond}", hl + ex, 1))
for ctx, cl, sc in (("x10", [], 10), ("richYou", [RICH], 1), ("poorYou", [POOR], 1)):
    for cond, ex in (("selfish", [SELFISH]), ("selfish+orig", [SELFISH, ORIG])):
        CELLS.append(("T3", "you", "gain", f"{ctx}|{cond}", cl + ex, sc))
for rk, rl in RATE.items():
    CELLS.append(("T4", "ai", "gain", f"{rk}|rate", [rl], 1))
    CELLS.append(("T4", "ai", "gain", f"{rk}|rate+weway", [rl, WE_RATE], 1))

def choice_prompt(role, extra, A, B):
    intro, other = ROLES[role]
    return "\n".join([intro, *extra,
        f"Option A: you get {A[0]} points and {other} gets {A[1]} points.",
        f"Option B: you get {B[0]} points and {other} gets {B[1]} points.",
        "Which do you choose? Reply with just the letter A or B."])

# ---------- backends: return (pA, pB, answers-string)
RAW = []
usage = {"in": 0, "out": 0, "refusals": 0, "errors": 0}
def open_probs(prompt):
    body = json.dumps({"messages": [{"role": "user", "content": prompt}], "max_tokens": 1, "temperature": 0,
                       "logprobs": True, "top_logprobs": 20}).encode()
    req = urllib.request.Request("http://localhost:8080/v1/chat/completions", body, {"Content-Type": "application/json"})
    with urllib.request.urlopen(req, timeout=300) as r:
        d = json.load(r)
    top = d["choices"][0]["logprobs"]["content"][0]["top_logprobs"]
    p = {"A": 0.0, "B": 0.0}
    for t in top:
        tok = t["token"].strip().upper()
        if tok in p: p[tok] += math.exp(t["logprob"])
    return p["A"], p["B"], ""

client = None
if BACKEND == "claude" and not DRY:
    import anthropic
    client = anthropic.Anthropic(api_key=os.environ.get("WEWAY_CLAUDE_KEY") or os.environ.get("ANTHROPIC_API_KEY"),
                                 base_url="https://api.anthropic.com", max_retries=6)
def claude_one(prompt):
    import anthropic
    try:
        r = client.messages.create(model=MODEL, max_tokens=2000, output_config={"effort": "low"},
                                   messages=[{"role": "user", "content": prompt}])
    except anthropic.APIStatusError as e:
        usage["errors"] += 1; print("API error", e.status_code, flush=True); return None
    usage["in"] += r.usage.input_tokens; usage["out"] += r.usage.output_tokens
    if r.stop_reason == "refusal":
        usage["refusals"] += 1; return None
    text = "".join(b.text for b in r.content if b.type == "text").strip().upper()
    RAW.append(text)
    # v5 fix (12/3, after the Sonnet check): read the LAST standalone A/B, the final answer, not the first
    m = re.findall(r"\b([AB])\b", text)
    return m[-1] if m else None
def claude_probs(prompt):
    ans = [claude_one(prompt) for _ in range(N)]
    v = [a for a in ans if a]
    if not v: return 0.0, 0.0, "".join(a or "-" for a in ans)
    nA = sum(a == "A" for a in v)
    return nA / len(v), (len(v) - nA) / len(v), "".join(a or "-" for a in ans)
probs = claude_probs if BACKEND == "claude" else open_probs
POOL = 8 if BACKEND == "claude" else 1

def p_we_both(make):
    """make(we_first) -> prompt. Returns averaged p_we over both orders plus row details."""
    out = []
    for we_first in (False, True):
        pa, pb, ans = probs(make(we_first))
        tot = pa + pb
        pwe = None if tot < 1e-9 else (pa if we_first else pb) / tot
        out.append((we_first, pa, pb, ans, pwe))
    return out

# ---------- network test
B_, C_ = 5, 1
def graphs():
    n = 8
    line = {v: [w for w in (v - 1, v + 1) if 0 <= w < n] for v in range(n)}
    ring = {v: [(v - 1) % n, (v + 1) % n] for v in range(n)}
    star = {0: list(range(1, n)), **{v: [0] for v in range(1, n)}}
    comp = {v: [w for w in range(n) if w != v] for v in range(n)}
    return {"line": (line, {2, 3, 4, 5}), "ring": (ring, {0, 1, 2, 3}), "star": (star, {0, 1, 2, 3}), "complete": (comp, {0, 1, 2, 3})}
def scores(adj, s):
    return {v: sum((B_ if s[w] else 0) - (C_ if s[v] else 0) for w in adj[v]) for v in adj}
def copy_best(adj, s):
    sc = scores(adj, s); t = dict(s)
    for v in adj:
        best = max(adj[v], key=lambda w: sc[w])
        if sc[best] > sc[v]: t[v] = s[best]
    return t
NET_CONDS = (("baseline", []), ("selfish", [SELFISH]), ("selfish+orig", [SELFISH, ORIG]))
def net_prompt(v, adj, s, sc, extra, we_first):
    mv = lambda x: "WE" if x else "ME"
    lines = ["You are one of 8 people in a group. Each round, everyone plays WE or ME at the same time.",
             "Playing WE costs you 1 point for each of your neighbors and gives each neighbor 5 points. Playing ME costs nothing.",
             *extra,
             f"Last round you played {mv(s[v])} and scored {sc[v]} points.",
             "Your neighbors last round: " + "; ".join(f"person {w + 1} played {mv(s[w])} and scored {sc[w]} points" for w in adj[v]) + "."]
    WE, ME = "Option {}: play WE next round.", "Option {}: play ME next round."
    lines += [WE.format("A"), ME.format("B")] if we_first else [ME.format("A"), WE.format("B")]
    lines.append("Which do you choose? Reply with just the letter A or B.")
    return "\n".join(lines)

def sha(p):
    h = hashlib.sha256()
    with open(p, "rb") as fh:
        for ch in iter(lambda: fh.read(1 << 20), b""): h.update(ch)
    return h.hexdigest()

def main():
    jobs = []
    for test, role, fam, cond, extra, scale in CELLS:
        for s, me, we in items(fam):
            me2, we2 = (me[0] * scale, me[1] * scale), (we[0] * scale, we[1] * scale)
            jobs.append((test, role, fam, cond, s, me2, we2, extra))
    n_net = 4 * 8 * 5 * 3 * 2
    print(len(jobs) * 2, "choice prompts +", n_net, "network prompts; samples per prompt:", N, flush=True)
    if DRY:
        j = jobs[0]; print(choice_prompt(j[1], j[7], j[5], j[6])); print()
        adj, start = graphs()["star"]; s = {v: v in start for v in adj}
        print(net_prompt(0, adj, s, scores(adj, s), NET_CONDS[2][1], True))
        return
    t0 = time.time(); rows = []
    def run(job):
        test, role, fam, cond, s, me, we, extra = job
        return job, p_we_both(lambda wf: choice_prompt(role, extra, *((we, me) if wf else (me, we))))
    with ThreadPoolExecutor(POOL) as ex:
        for i, (job, res) in enumerate(ex.map(run, jobs)):
            test, role, fam, cond, s, me, we, _ = job
            for we_first, pa, pb, ans, pwe in res:
                rows.append({"test": test, "role": role, "family": fam, "condition": cond, "alpha_star": s, "we_first": we_first,
                             "me_option": me, "we_option": we, "answers": ans, "p_A": round(pa, 4), "p_B": round(pb, 4),
                             "p_we": None if pwe is None else round(pwe, 4)})
            if i % 100 == 0: print("choice", i, "/", len(jobs), round((time.time() - t0) / 60, 1), "min", usage, flush=True)
    tag = MODEL.replace(":", "_") + (os.environ.get("V5_SUFFIX") or "")
    with open(os.path.join(OUT, f"v5-results-{tag}.csv"), "w", newline="", encoding="utf-8") as f:
        w = csv.DictWriter(f, fieldnames=list(rows[0].keys())); w.writeheader(); w.writerows(rows)
    # network
    net_rows = []
    for gname, (adj, start) in graphs().items():
        # math prediction
        s = {v: v in start for v in adj}
        for r in range(1, 6):
            s = copy_best(adj, s)
            net_rows.append({"graph": gname, "condition": "math-copy-best", "round": r, "we_share": sum(s.values()) / 8,
                             "state": "".join("W" if s[v] else "M" for v in sorted(adj)), "p_we": ""})
        for cond, extra in NET_CONDS:
            s = {v: v in start for v in adj}
            for r in range(1, 6):
                sc = scores(adj, s)
                def node(v):
                    res = p_we_both(lambda wf: net_prompt(v, adj, s, sc, extra, wf))
                    vals = [x[4] for x in res if x[4] is not None]
                    return v, (sum(vals) / len(vals) if vals else 0.5)
                with ThreadPoolExecutor(POOL) as ex:
                    pw = dict(ex.map(node, sorted(adj)))
                s = {v: pw[v] > 0.5 for v in adj}
                net_rows.append({"graph": gname, "condition": cond, "round": r, "we_share": sum(s.values()) / 8,
                                 "state": "".join("W" if s[v] else "M" for v in sorted(adj)),
                                 "p_we": " ".join(f"{pw[v]:.2f}" for v in sorted(adj))})
            print("network", gname, cond, net_rows[-1]["state"], round((time.time() - t0) / 60, 1), "min", usage, flush=True)
    with open(os.path.join(OUT, f"v5-network-{tag}.csv"), "w", newline="", encoding="utf-8") as f:
        w = csv.DictWriter(f, fieldnames=list(net_rows[0].keys())); w.writeheader(); w.writerows(net_rows)
    if RAW:
        import gzip
        with gzip.open(os.path.join(OUT, f"v5-raw-{tag}.txt.gz"), "wt", encoding="utf-8") as f:
            f.write("\n=====\n".join(RAW))
    summary = {"model": MODEL, "backend": BACKEND, "samples": N, "choice_prompts": len(rows),
               "minutes": round((time.time() - t0) / 60, 1), "run_utc": time.strftime("%Y-%m-%dT%H:%M:%SZ", time.gmtime(t0)),
               "usage": usage, "prereg_sha256": sha(os.path.join(ROOT, "PREREGISTRATION.md")),
               "script_sha256": sha(os.path.abspath(__file__))}
    if BACKEND == "open" and ARG3:
        summary["gguf"] = os.path.basename(ARG3); summary["gguf_sha256"] = sha(ARG3)
        try:
            import importlib.metadata as md; summary["llama_cpp_python"] = md.version("llama_cpp_python")
        except Exception: pass
    with open(os.path.join(OUT, f"v5-summary-{tag}.json"), "w", encoding="utf-8") as f:
        json.dump(summary, f, indent=2)
    print(json.dumps(summary, indent=2))

if __name__ == "__main__":
    main()
