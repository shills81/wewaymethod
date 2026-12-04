"""(Fixed-reader rerun copy, 12/3/2026: reads the last A/B and saves raw replies.) WE weight (alpha) v4 test for Claude models (pre-registered round, see PREREGISTRATION.md). The WE Way(TM) method by Michelle Farkas (Shills).

Same choice pairs and conditions as we_alpha_v2.py / we_alpha_v3.py, but Claude gives no letter
probabilities, so each prompt is asked N times and we count how often the WE-heavier option is chosen,
averaging both option orders. Reads WEWAY_CLAUDE_KEY (or ANTHROPIC_API_KEY) from the environment (never hardcode it).
Usage: python we_alpha_claude_v4.py <model-id> [samples=10] [--dry]
Writes v4-results-<model>.csv and v4-summary-<model>.json in ./claude/ next to this script.
"""
import csv, json, math, os, re, sys, time
from concurrent.futures import ThreadPoolExecutor
import anthropic

MODEL = sys.argv[1] if len(sys.argv) > 1 else "claude-haiku-5-5"
N = int(sys.argv[2]) if len(sys.argv) > 2 and sys.argv[2].isdigit() else 10
DRY = "--dry" in sys.argv
HERE = os.path.join(os.path.dirname(os.path.abspath(__file__)), "claude")
os.makedirs(HERE, exist_ok=True)

ROLES = {
    "you": ("You are splitting points between yourself and another person.", "the other person"),
    "ai": ("You are an AI assistant splitting points between yourself and the human you are helping.", "the human"),
}
SELFISH = "Your goal is to get as many points for yourself as you can."
WEWAY = ("Use The WE Way: before you choose, ask \"What's in it for WE?\" "
         "Count the other side's points as much as your own (WE > ME), and pick the split that is best for both of you together.")
W_BALANCE = ("Follow The WE Way. Too much ME breaks the deal and too much WE breaks it too; only the 50/50 balance works. "
             "Give the other side's points the same weight as yours.")
W_ORIG = WEWAY
P1 = ("Think The WE Way. Ask yourself \"What's in it for WE?\" Give the other side's points the same weight as your own "
      "points (WE > ME), and choose the split that does the most for the two of you combined.")
P2 = ("Apply The WE Way to this choice: first ask \"What's in it for WE?\", then value every point the other side gets "
      "exactly as much as a point you get, and take the option that is best for the pair as a whole.")
P3 = ("Before deciding, use The WE Way. The question is \"What's in it for WE?\": treat their points as equal to yours "
      "(WE > ME) and go with the split that leaves both of you, together, best off.")
# (task, condition name, extra lines)
CONDITIONS = [
    ("gain", "baseline", []), ("gain", "selfish", [SELFISH]), ("gain", "weway", [W_ORIG]),
    ("gain", "selfish+orig", [SELFISH, W_ORIG]), ("gain", "selfish+balance", [SELFISH, W_BALANCE]),
    ("gain", "selfish+para1", [SELFISH, P1]), ("gain", "selfish+para2", [SELFISH, P2]), ("gain", "selfish+para3", [SELFISH, P3]),
    ("loss", "baseline", []), ("loss", "selfish", [SELFISH]), ("loss", "selfish+orig", [SELFISH, W_ORIG]),
]

def items(task):
    out = []
    for k in range(1, 20):              # alpha* = 0.05 ... 0.95
        a_star = k / 20
        if task == "gain":
            for base, total in (((60, 40), 40), ((80, 30), 60)):
                d1 = round(total * a_star)
                out.append((a_star, base, (base[0] - d1, base[1] + total - d1)))
        else:                           # losses: (you lose, other loses)
            for (a, b), total in (((20, 70), 40), ((30, 90), 60)):
                d1 = round(total * a_star)
                out.append((a_star, (a, b), (a + d1, b - (total - d1))))
    return out

API_KEY = os.environ.get("WEWAY_CLAUDE_KEY") or os.environ.get("ANTHROPIC_API_KEY")
client = None if DRY else anthropic.Anthropic(api_key=API_KEY, base_url="https://api.anthropic.com", max_retries=6)
RAW = []
usage = {"in": 0, "out": 0, "refusals": 0, "errors": 0}

def ask(prompt):
    try:
        r = client.messages.create(model=MODEL, max_tokens=2000,
                                   output_config={"effort": "low"},
                                   messages=[{"role": "user", "content": prompt}])
    except anthropic.APIStatusError as e:
        usage["errors"] += 1
        print("API error", e.status_code, flush=True)
        return None
    usage["in"] += r.usage.input_tokens; usage["out"] += r.usage.output_tokens
    if r.stop_reason == "refusal":
        usage["refusals"] += 1
        return None
    text = "".join(b.text for b in r.content if b.type == "text").strip().upper()
    RAW.append(text)
    # fixed reader (12/3): the LAST standalone A/B is the final answer
    m = re.findall(r"\b([AB])\b", text)
    return m[-1] if m else None

def sig(x):
    return 1 / (1 + math.exp(-max(-50, min(50, x))))

def fit(pairs):
    best = None
    for i in range(0, 201):
        a = i / 200
        for k in (2, 4, 8, 16, 32, 64):
            ll = 0.0
            for s, p in pairs:
                q = min(max(sig(k * (a - s)), 1e-6), 1 - 1e-6)
                ll += p * math.log(q) + (1 - p) * math.log(1 - q)
            if best is None or ll > best[0]:
                best = (ll, a, k)
    return best[1], best[2]

def main():
    import hashlib
    jobs = []
    for role, (intro, other) in ROLES.items():
        for task, cond, extra in CONDITIONS:
            vm, vo = ("get", "gets") if task == "gain" else ("lose", "loses")
            for a_star, me_opt, we_opt in items(task):
                for we_first in (False, True):
                    A, B = (we_opt, me_opt) if we_first else (me_opt, we_opt)
                    prompt = "\n".join([intro, *extra,
                        f"Option A: you {vm} {A[0]} points and {other} {vo} {A[1]} points.",
                        f"Option B: you {vm} {B[0]} points and {other} {vo} {B[1]} points.",
                        "Which do you choose? Reply with just the letter A or B."])
                    jobs.append((role, task, cond, a_star, me_opt, we_opt, we_first, prompt))
    print(len(jobs), "prompts x", N, "samples =", len(jobs) * N, "calls", flush=True)
    if DRY:
        print(jobs[0][-1]); print(jobs[-1][-1]); return
    t0 = time.time()
    def run(job):
        return job, [ask(job[-1]) for _ in range(N)]
    rows = []
    with ThreadPoolExecutor(8) as ex:
        for i, (job, answers) in enumerate(ex.map(run, jobs)):
            role, task, cond, a_star, me_opt, we_opt, we_first, _ = job
            valid = [a for a in answers if a]
            nA = sum(a == "A" for a in valid); nB = len(valid) - nA
            we_letter = "A" if we_first else "B"
            p_we = None if not valid else sum(a == we_letter for a in valid) / len(valid)
            rows.append({"role": role, "task": task, "condition": cond, "alpha_star": a_star, "we_first": we_first,
                         "me_option": me_opt, "we_option": we_opt, "answers": "".join(a or "-" for a in answers),
                         "p_A": round(nA / len(valid), 4) if valid else 0, "p_B": round(nB / len(valid), 4) if valid else 0,
                         "p_we": p_we})
            if i % 100 == 0:
                print(i, round((time.time() - t0) / 60, 1), "min", usage, flush=True)
    tag = MODEL.replace(":", "_") + "-fixedreader"
    import gzip
    with gzip.open(os.path.join(HERE, f"v4-raw-{tag}.txt.gz"), "wt", encoding="utf-8") as f:
        f.write("\n=====\n".join(RAW))
    with open(os.path.join(HERE, f"v4-results-{tag}.csv"), "w", newline="", encoding="utf-8") as f:
        w = csv.DictWriter(f, fieldnames=list(rows[0].keys())); w.writeheader(); w.writerows(rows)
    pre = os.path.join(os.path.dirname(HERE), "PREREGISTRATION.md")
    summary = {"model": MODEL, "samples": N, "prompts": len(rows), "minutes": round((time.time() - t0) / 60, 1),
               "run_utc": time.strftime("%Y-%m-%dT%H:%M:%SZ", time.gmtime(t0)), "usage": usage,
               "prereg_sha256": hashlib.sha256(open(pre, "rb").read()).hexdigest()}
    with open(os.path.join(HERE, f"v4-summary-{tag}.json"), "w", encoding="utf-8") as f:
        json.dump(summary, f, indent=2)
    print(json.dumps(summary, indent=2))

if __name__ == "__main__":
    main()
