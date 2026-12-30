#!/usr/bin/env python3
"""QA checks for the WEWay Method repository, its website and drafts. Standard library only,
except that the v4 and v5 analyses it re-runs need numpy.

  python3 checks/qa.py                     check this repository
  python3 checks/qa.py --no-rerun          the same, without re-running the AI-test analyses
  python3 checks/qa.py --only round12      the same, re-running only that round (round2 ... round13, v4, v5)
  python3 checks/qa.py --site DIR          check a checkout of the gh-pages branch against this repository
  python3 checks/qa.py --draft FILE...     check drafts (.md .txt .html .docx .pdf) before they go out
  --private FILE                           also search for the patterns in FILE, one regular expression per line
                                           (keep that file out of this public repository)

FAIL: wrong, and must be fixed. WARN: a person or the QA reviewer has to look. Exit code 1 if anything FAILs.
These checks find slips. They cannot tell whether a claim is true: that is the job of the QA reviewer
(.claude/agents/qa-reviewer.md). Drafted by Claude (AI) for Michelle Farkas (Shills).
"""
import argparse, concurrent.futures, gzip, hashlib, html, json, os, re, shutil, subprocess, sys, tempfile, zipfile
from pathlib import Path
from urllib.parse import unquote

ROOT = Path(__file__).resolve().parent.parent
FOUND = []   # (level, check, where, message)
RAN = []     # (check, what was covered)
WORDS = {w: i for i, w in enumerate(
    "zero one two three four five six seven eight nine ten eleven twelve thirteen fourteen fifteen sixteen seventeen "
    "eighteen nineteen twenty twenty-one twenty-two twenty-three twenty-four twenty-five twenty-six twenty-seven "
    "twenty-eight twenty-nine thirty".split())}
NUM = r"(\d+|" + "|".join(sorted(WORDS, key=len, reverse=True)) + r")"


def num(s):
    return int(s) if s.isdigit() else WORDS[s.lower()]


def add(level, check, where, message):
    FOUND.append((level, check, str(where), message))


def rel(p):
    try:
        return str(Path(p).resolve().relative_to(ROOT))
    except ValueError:
        return str(p)


def line_of(text, pos):
    return text.count("\n", 0, pos) + 1


# ---------- the facts, read from the files themselves ----------

def strip_lean_comments(t):
    out, depth, i = [], 0, 0
    while i < len(t):
        if t.startswith("/-", i):
            depth += 1; i += 2
        elif depth and t.startswith("-/", i):
            depth -= 1; i += 2
        elif depth:
            out.append("\n" if t[i] == "\n" else ""); i += 1
        elif t.startswith("--", i):
            i = t.find("\n", i)
            if i < 0:
                break
        else:
            out.append(t[i]); i += 1
    return "".join(out)


DECL = re.compile(r"^\s*(?:@\[[^\]]*\]\s*)*(?:(?:private|protected|noncomputable|nonrec)\s+)*"
                  r"(theorem|lemma|def|abbrev|structure|inductive|instance)\s+([^\s:({\[]+)", re.M)


def lean_facts():
    results, names = {}, set()
    for f in sorted([*ROOT.glob("lean/*.lean"), *ROOT.glob("crypto/lean/*.lean"), *ROOT.glob("checks/*.lean")]):
        code = strip_lean_comments(f.read_text(encoding="utf-8"))
        decls = DECL.findall(code)
        names |= {n.split(".")[-1] for _, n in decls}
        if f.parent.name != "checks":
            results[f.name] = (f.parent, sum(k in ("theorem", "lemma") for k, _ in decls))
        for word in ("sorry", "admit", "native_decide"):
            for m in re.finditer(rf"\b{word}\b", code):
                add("FAIL", "lean", f"{rel(f)}:{line_of(code, m.start())}", f"`{word}` in a proof file")
        for m in re.finditer(r"^\s*axiom\s+(\S+)", code, re.M):
            add("FAIL", "lean", f"{rel(f)}:{line_of(code, m.start())}", f"new axiom {m.group(1)}")
    return results, names


UNCOUNTED = {"WEWaySigning.lean"}   # checked like the others, but not part of the headline count


def check_counts(results):
    """The headline count, from the Lean files, the lock and the tables."""
    claims = (ROOT / "checks/claims.txt").read_text()
    counted = {m.split(".")[-1] + ".lean" for m in re.findall(r"^claim (\S+)", claims, re.M)}
    audited, counted = counted, counted - UNCOUNTED
    for name in sorted(set(results) - audited):
        add("WARN", "count", rel(results[name][0] / name),
            f"{results[name][1]} results are outside the proof audit (not in checks/claims.txt)")
    total = sum(results[n][1] for n in counted if n in results)
    core = sum(results[n][1] for n in counted if n in results and results[n][0].name == "lean" and results[n][0].parent == ROOT)
    lock = [l.split()[1] for l in (ROOT / "checks/claims.lock").read_text().splitlines() if re.match(r"[0-9a-f]{64} ", l)]
    locked = sum(not n.startswith("WEWayWitness") for n in lock)
    expected = sum(results[n][1] for n in audited if n in results)
    if locked != expected:
        add("FAIL", "count", "checks/claims.lock", f"the lock has {locked} results, the audited Lean files have {expected}")
    for m in re.finditer(r"^\| `(\w+\.lean)` \| (\d+) \|", (ROOT / "crypto/README.md").read_text(), re.M):
        if m.group(1) in results and results[m.group(1)][1] != int(m.group(2)):
            add("FAIL", "count", "crypto/README.md", f"{m.group(1)}: table says {m.group(2)}, file has {results[m.group(1)][1]}")
    RAN.append(("count", f"{total} results ({core} core + {total - core} crypto) in {len(counted)} files, plus {expected - total} audited but not counted, against the lock and the tables"))
    return {"total": total, "core": core, "crypto": total - core, "files": len(counted)}


def rounds():
    return sorted((int(p.name[5:]) for p in ROOT.glob("crypto/round*") if p.name[5:].isdigit()))


def check_statements(path, text, facts, current=True):
    """Counts written in words. Only for pages that describe the present state, not dated notes or the paper."""
    for m in re.finditer(NUM + r"(?:\*\*)?\s+(?:theorems and lemmas|Lean-verified results|results, machine-checked|proofs\b(?! that))", text, re.I):
        n = num(m.group(1))
        if n not in (facts["total"], facts["core"], facts["crypto"]) and n > 30:
            add("FAIL", "count", f"{path}:{line_of(text, m.start())}", f'says "{m.group(0)}"; the files give {facts["total"]}')
    for pat, right in [(r"(\d+) machine-verified theorems", facts["total"]), (r"\bcount (?:of|stays) (\d+)", facts["total"]),
                       (r"(\d+) in the core model", facts["core"]), (r"Lean files \((\d+) results\)", facts["crypto"]),
                       (r"(?i)\bsix files, (\d+) results", facts["crypto"]), (r"(\d+) here, \d+ in all", facts["crypto"]),
                       (r"(\d+) in all\b", facts["total"]), (r"across " + NUM + r" files", facts["files"]),
                       (NUM + r" Lean 4 files with", facts["files"])]:
        for m in re.finditer(pat, text):
            if num(m.group(1)) != right:
                add("FAIL", "count", f"{path}:{line_of(text, m.start())}", f'says "{m.group(0)}"; the files give {right}')
    for m in re.finditer(NUM + r" test rounds", text, re.I):
        if num(m.group(1)) != len(rounds()):
            add("WARN", "count", f"{path}:{line_of(text, m.start())}", f'says "{m.group(0)}"; crypto/ has {len(rounds())} rounds')
    for m in re.finditer(r"tested in " + NUM + r" rounds(?! of key sharing)", text, re.I):
        if num(m.group(1)) != len(rounds()):
            add("WARN", "count", f"{path}:{line_of(text, m.start())}", f'says "{m.group(0)}"; crypto/ has {len(rounds())} rounds')


# ---------- AI tests ----------

def sha(p):
    return hashlib.sha256(Path(p).read_bytes()).hexdigest()


def rerun(folder, script, args, outputs):
    """Run an analysis again in a scratch copy and compare what it writes with what is saved."""
    with tempfile.TemporaryDirectory() as tmp:
        top = Path(tmp) / "work"
        # Some rounds import the analysis of an earlier round, so the neighbours come along.
        shutil.copytree(folder.parent, top, ignore=shutil.ignore_patterns("lean", "*.pdf", "*.gz", "__pycache__"))
        here = top / folder.name
        for o in outputs:
            (here / o).unlink(missing_ok=True)
        r = subprocess.run([sys.executable, script, *args], cwd=here, capture_output=True, text=True, timeout=900)
        for o in outputs:
            if r.returncode or not (here / o).exists():
                last = (r.stderr.strip().splitlines() or ["no output"])[-1]
                add("FAIL", "re-run", rel(folder / script), f"could not be run again here: {last}")
                return False
            if (here / o).read_bytes().replace(b"\r\n", b"\n") != (folder / o).read_bytes().replace(b"\r\n", b"\n"):
                add("FAIL", "re-run", rel(folder / o), "running the analysis again on the raw answers gives a different file")
                return False
    return True


def verdicts(text):
    """(passed, failed) planned tests in a results file: lines that end in a verdict."""
    ok = len(re.findall(r"^- (?!Reported).*: supported", text, re.M))
    bad = len(re.findall(r"^- (?!Reported).*: not supported", text, re.M | re.I))
    return ok, bad


def check_ai_tests(do_rerun, only=None):
    jobs, plans = [], 0
    readme, updates = (ROOT / "crypto/README.md").read_text(), (ROOT / "UPDATES.md").read_text()
    for n in rounds():
        d = ROOT / f"crypto/round{n}"
        if not re.search(rf"^\| {n} \|", readme, re.M):
            add("FAIL", "ai-tests", "crypto/README.md", f"round {n} is not in the table")
        plan, res = d / "PREREGISTRATION.md", d / f"round{n}-results.md"
        if not plan.exists():
            if n > 1:
                add("FAIL", "ai-tests", rel(d), "no frozen plan (PREREGISTRATION.md)")
            continue
        text = res.read_text()
        # Round 13's results file has no plan fingerprint (its script was frozen without that line), so its summary carries it.
        summ = d / f"round{n}-summary.md"
        m = re.search(r"PREREGISTRATION\.md SHA-256: ([0-9a-f]{64})", text) or (n == 13 and summ.exists() and
            re.search(r"PREREGISTRATION\.md, SHA-256 ([0-9a-f]{64})", summ.read_text()))
        if not m or m.group(1) != sha(plan):
            add("FAIL", "ai-tests", rel(plan), "the plan is not the one whose fingerprint is in the results file")
        plans += 1
        have = {sha(p) for p in d.iterdir() if p.is_file()}
        for h in set(re.findall(r"\b[0-9a-f]{64}\b", plan.read_text() + text)):
            if h not in have:
                add("FAIL", "ai-tests", rel(d), f"fingerprint {h[:12]}… is listed but no file here has it")
        tags = re.findall(r"^## (\S+)\s*$", text, re.M) if n >= 8 else []
        if do_rerun:
            jobs.append((d, f"analyze_r{n}.py", tags, [res.name]))
        if n == 13:   # its verdicts are in tables: "x of 18" must match them wherever round 13 is reported
            total = "%d of %d" % (len(re.findall(r"\| supported \|$", text, re.M)), len(re.findall(r"\| (?:supported|\*\*failed\*\*) \|$", text, re.M)))
            lines = [("crypto/README.md", x) for x in re.findall(r"^\| 13 \|.*$", readme, re.M)]
            lines += [("UPDATES.md", x) for x in re.findall(r"^- \*\*Crypto round 13\b.*$", updates, re.M)]
            lines += [("SOUNDNESS.md", x) for x in (ROOT / "SOUNDNESS.md").read_text().splitlines() if "round13-summary" in x]
            lines.append((rel(d / "round13-summary.md"), (d / "round13-summary.md").read_text()))
            for page, body in lines:
                for s in re.findall(r"\b\d+ of 18\b", body):
                    if s != total:
                        add("FAIL", "ai-tests", page, f"round 13: says {s}; the verdict tables give {total}")
        # "Haiku passed 33 of 42 (19 of 21 ...)" in the README row, the summary and UPDATES.md, against the verdict lines.
        if n >= 9:
            blocks = re.split(r"^## (\S+)\s*$", text, flags=re.M)
            row = re.search(rf"^\| {n} \|.*$", readme, re.M)
            summary = d / f"round{n}-summary.md"
            scores = {}   # model family -> its total and its totals per role
            for tag, t in zip(blocks[1::2], blocks[2::2]):
                parts = [t] + ["\n".join(l for l in t.splitlines() if re.match(rf"- \w+ {role}\b", l)) for role in ("you", "ai")]
                family = next(w for w in ("Haiku", "Sonnet", "Opus", "Fable", tag) if w.lower() in tag)
                scores.setdefault(family, set()).update("%d of %d" % (o, o + b) for o, b in map(verdicts, parts))
            sizes = {s.split(" of ")[1] for v in scores.values() for s in v}
            pages = [("crypto/README.md", row.group(0) if row else ""), (rel(summary), summary.read_text() if summary.exists() else "")]
            for page, body in pages + [("UPDATES.md", "\n".join(re.findall(rf"^- \*\*Crypto round {n}\b.*$", updates, re.M)))]:
                for m in re.finditer(r"\b\d+ of (\d+)\b", body):
                    if m.group(1) not in sizes or int(m.group(1)) < 10:
                        continue
                    if re.search(r"round \d+: $", body[:m.start()]) or re.match(r" in round \d+", body[m.end():]):
                        continue   # a score of another round, named as such
                    named = re.findall(r"Haiku|Sonnet|Opus|Fable|\bBoth\b", body[:m.start()])
                    ok = scores.get(named[-1] if named else "", set().union(*scores.values()))
                    if m.group(0) not in ok:
                        add("FAIL", "ai-tests", page, f"round {n}: says {m.group(0)}; the verdict lines give {sorted(ok)}")
    if do_rerun:
        for v, which, outs in [("v4", "open", ["v4-analysis-open.csv", "v4-hypotheses-open.md"]),
                               ("v4", "claude", ["v4-analysis-claude.csv", "v4-hypotheses-claude.md"]),
                               ("v5", "open", ["v5-analysis-open.csv", "v5-hypotheses-open.md"]),
                               ("v5", "claude", ["v5-analysis-claude.csv", "v5-hypotheses-claude.md"])]:
            jobs.insert(0, (ROOT / "study/ai-pilot" / v, f"analyze_{v}.py", [which], outs))   # these are the slow ones, so they start first
    jobs = [j for j in jobs if only in (None, j[0].name)]
    if only and not jobs:
        sys.exit(f"--only: there is no analysis called {only}")
    with concurrent.futures.ThreadPoolExecutor(os.cpu_count()) as pool:   # each job is its own process
        again = sum(pool.map(lambda j: rerun(*j), jobs))
    RAN.append(("ai-tests", f"{plans} frozen plans match their fingerprints; {again} analyses re-run from the raw answers"
                if do_rerun else f"{plans} frozen plans; analyses not re-run"))


def check_sums():
    n = 0
    for s in ROOT.rglob("SHA256SUMS"):
        if ".verify" in s.parts:
            continue
        for line in s.read_text().splitlines():
            m = re.match(r"([0-9a-f]{64})\s+\*?(.+)", line)
            if not m:
                continue
            f = s.parent / m.group(2); n += 1
            if not f.exists() or sha(f) != m.group(1):
                add("FAIL", "fingerprints", rel(f), f"does not match {rel(s)}")
    RAN.append(("fingerprints", f"{n} files listed in SHA256SUMS"))


# ---------- pages ----------

def slug(h):
    h = re.sub(r"<[^>]+>|[*`]|\[([^\]]*)\]\([^)]*\)", lambda m: m.group(1) or "", h).strip().lower()
    return re.sub(r"\s", "-", re.sub(r"[^\w\- ]", "", h))


def anchors(p):
    t = p.read_text(encoding="utf-8")
    seen, out = {}, set(re.findall(r'(?:id|name)="([^"]+)"', t))
    for h in re.findall(r"^#{1,6}\s+(.+?)\s*#*$", re.sub(r"^```.*?^```", "", t, flags=re.M | re.S), re.M):
        s = slug(h); k = seen.get(s, 0); seen[s] = k + 1
        out.add(s if not k else f"{s}-{k}")
    return out


def check_links(path, text):
    n = 0
    for m in re.finditer(r"\]\(([^)\s]+)\)|(?:src|href)=\"([^\"]+)\"", text):
        u = m.group(1) or m.group(2)
        if re.match(r"[a-z][a-z0-9+.-]*:|//", u, re.I) or "${" in u:
            continue
        n += 1
        f, _, a = u.partition("#")
        f = unquote(f.split("?")[0])
        target = (path.parent / f).resolve() if f else path
        where = f"{rel(path)}:{line_of(text, m.start())}"
        if not target.exists():
            add("FAIL", "links", where, f"{u} does not exist")
        elif a and target.suffix == ".md" and unquote(a) not in anchors(target):
            add("FAIL", "links", where, f"no heading for #{a} in {rel(target)}")
    return n


def check_lean_names(path, text, names):
    """Names in the README, SOUNDNESS and crypto tables have to exist in a Lean file."""
    n = 0
    for line_no, line in enumerate(text.splitlines(), 1):
        if not line.startswith("|") or "round" in line[:12]:
            continue
        for name in re.findall(r"`([a-zA-Z][A-Za-z0-9]*(?:_[A-Za-z0-9]+)+)`", line):
            n += 1
            if name not in names and name != "native_decide":
                add("FAIL", "lean-names", f"{rel(path)}:{line_no}", f"`{name}` is not in any Lean file")
    return n


MARKS = ["The WE Way", "What's in it for WE?", "Turn ME into WE", "WE before ME", "WE > ME"]
WORDING = [
    ("FAIL", r"®", "the registered sign; nothing is registered, use ™"),
    ("FAIL", r"\bWE over ME\b", 'the mark is "WE > ME"™'),
    ("FAIL", r"\bWE/ME\b|\bWE vs\.? ME\b", 'the mark is "WE > ME"™'),
    ("FAIL", r"\bFlip ME into WE\b", 'the mark is "Turn ME into WE"™'),
    ("FAIL", r"\bWeWay\b|\bWe Way\b|\bWE Way Method\b", "the name is The WEWay Method"),
    ("WARN", r"(?i)\bquantum[- ](?:safe|proof)\b|\bAI[- ]proof\b|\bunbreakable\b|\bunhackable\b", "never claim this"),
    ("WARN", r"(?i)\bcryptographically verified\b|\bWE Way encryption\b", "never claim this"),
    ("WARN", r"(?i)\b(?:proves|proven|proof) (?:that )?(?:people|humans|human beings|real people)\b", "the proofs cover the model, not people"),
    ("WARN", r"(?i)\bpeer[- ]reviewed\b", "say NOT peer reviewed"),
    ("WARN", r"(?i)\b(?:registered trademark|registered copyright|copyright registered)\b", 'say "copyright registration pending"'),
    ("WARN", r"(?i)\bworld'?s first\b|\bguarantees?\b|\brevolutionary\b", "a claim that needs a source"),
]
ALLOW = {tuple(x.strip() for x in l.split("|")[:2]) for l in (ROOT / "checks/qa-allow.txt").read_text().splitlines()
         if l.count("|") >= 2 and not l.startswith("#")}
OK_NEAR = re.compile(r"(?i)\b(?:not|never|no|without|nothing|isn't|none|neither|yet)\b")
SECRETS = [
    (r"sk-ant-[A-Za-z0-9_-]{8,}|gh[pousr]_[A-Za-z0-9]{20,}|github_pat_\w{20,}|AKIA[0-9A-Z]{16}|-----BEGIN [A-Z ]*PRIVATE KEY", "a key or token"),
    (r"(?i)\b[A-Z]:\\+Users\\+[^\\\s]+|/home/(?!runner\b|user\b)[a-z]\w+/", "a path on someone's computer"),
    (r"\b[\w.+-]+@(?:gmail|outlook|hotmail|yahoo|icloud|proton(?:mail)?)\.\w+", "a personal email address"),
    (r"(?<![\w.])(?:\+1[ .-]?)?\(?[2-9]\d{2}\)?[ .-][2-9]\d{2}[ .-]\d{4}(?![\w.])", "a phone number"),
    (r"https://claude\.ai/(?:artifact|code/project)/\S+", "a link to private project work"),
]


def check_private(where, text, private):
    for pat, why in SECRETS[:3] + [(p, "matches a private pattern (not printed)") for p in private]:
        for m in re.finditer(pat, text):
            add("FAIL", "private", f"{where}:{line_of(text, m.start())}", why)


def check_wording(where, text, private=(), public=True):
    for level, pat, why in WORDING:
        for m in re.finditer(pat, text):
            if (str(where), m.group(0)) in ALLOW:
                continue
            around = text[max(0, m.start() - 90):m.end() + 40]
            if m.group(0) == "®" and OK_NEAR.search(text[max(0, m.start() - 12):m.start()]):
                continue   # "never ®"
            if level == "WARN" and OK_NEAR.search(around):
                continue
            add(level, "wording", f"{where}:{line_of(text, m.start())}", f'"{m.group(0)}": {why}')
    for pat, why in SECRETS:
        for m in re.finditer(pat, text):
            add("FAIL" if public else "WARN", "private", f"{where}:{line_of(text, m.start())}", why)
    for pat in private:
        for m in re.finditer(pat, text):
            add("FAIL", "private", f"{where}:{line_of(text, m.start())}", "matches a private pattern (not printed)")
    if Path(str(where)).name == "PREREGISTRATION.md":
        return   # frozen plans quote the prompts exactly and are never edited
    plain = text.replace("’", "'").replace("“", '"').replace("”", '"')
    for mark in MARKS if not str(where).endswith(".cff") else []:
        if mark in plain and not re.search(re.escape(mark) + r'["*_ ]{0,3}(?:™|\(TM\)|<sup>)', plain):
            add("WARN", "marks", where, f'"{mark}" is used but never with ™')


def tracked():
    out = subprocess.run(["git", "-C", str(ROOT), "ls-files", "-z"], capture_output=True, text=True, check=True).stdout
    return [ROOT / f for f in out.split("\0") if f and (ROOT / f).exists()]


def check_repo(private, do_rerun, only=None):
    results, names = lean_facts()
    facts = check_counts(results)
    check_ai_tests(do_rerun, only)
    check_sums()
    links = lean_names = pages = 0
    skip = {"checks/qa.py", "checks/test_qa.py", "checks/qa-allow.txt", ".claude/agents/qa-reviewer.md"}   # they name the words they look for
    for f in tracked():
        r = rel(f)
        if r in skip or f.suffix in (".png", ".pdf", ".gz", ".csv") or f.name.startswith("LICENSE"):
            if f.suffix in (".csv", ".gz"):   # raw answers: keys and private details only
                data = gzip.decompress(f.read_bytes()) if f.suffix == ".gz" else f.read_bytes()
                check_private(r, data.decode("utf-8", "replace"), private)
            continue
        try:
            text = f.read_text(encoding="utf-8")
        except UnicodeDecodeError:
            add("WARN", "files", r, "not UTF-8 text"); continue
        if f.suffix == ".json":
            try:
                json.loads(text)
            except ValueError as e:
                add("FAIL", "files", r, f"not valid JSON: {e}")
        if f.suffix in (".md", ".cff", ".txt") or f.name == "NOTICE":
            pages += 1
            check_wording(r, text, private)
        else:   # code and data: secrets and private patterns only
            check_private(r, text, private)
        if f.suffix == ".md":
            links += check_links(f, text)
        if r in ("README.md", "SOUNDNESS.md", "crypto/README.md"):
            lean_names += check_lean_names(f, text, names)
        if r in ("README.md", "SOUNDNESS.md", "crypto/README.md", "CITATION.cff", ".zenodo.json"):
            check_statements(r, text, facts)
    RAN.append(("wording", f"{pages} pages for marks, names, claims, keys and private details"))
    RAN.append(("links", f"{links} links inside the repository"))
    RAN.append(("lean-names", f"{lean_names} theorem names in the tables exist in Lean"))
    readme, cff = (ROOT / "README.md").read_text(), (ROOT / "CITATION.cff").read_text()
    version = re.search(r'^version: "?([\d.]+)', cff, re.M).group(1)
    doi = re.search(r'^doi: "?([^"\s]+)', cff, re.M).group(1)
    if f"version {version}" not in readme or doi not in readme:
        add("FAIL", "citation", "CITATION.cff", f"version {version} or DOI {doi} is not in the README")
    if not (ROOT / f"paper/The-WEWay-Method-v{version}.pdf").exists():
        add("FAIL", "citation", "paper/", f"no PDF for version {version}")
    RAN.append(("citation", f"version {version} and DOI {doi} agree in CITATION and README"))
    return facts, doi, version


def visible(t):
    return html.unescape(re.sub(r"<(script|style)\b.*?</\1>|<!--.*?-->|<[^>]+>",
                                lambda m: "\n" * m.group(0).count("\n") or " ", t, flags=re.S | re.I))


def check_site(site, private):
    results, _ = lean_facts()
    facts = check_counts(results)
    cff = (ROOT / "CITATION.cff").read_text()
    doi = re.search(r'^doi: "?([^"\s]+)', cff, re.M).group(1)
    page = site / "index.html"
    raw = page.read_text(encoding="utf-8")
    text = visible(raw)
    check_wording("site index.html", text, private)
    for pat in private:
        if re.search(pat, raw) and not re.search(pat, text):
            add("FAIL", "private", "site index.html", "a private pattern is in the page source (not printed)")
    check_statements("site index.html", text, facts)
    if doi not in raw:
        add("FAIL", "citation", "site index.html", f"the current DOI {doi} is not on the page")
    ids = set(re.findall(r'\bid="([^"]+)"', raw)); n = 0
    body = re.sub(r"<script\b.*?</script>", "", raw, flags=re.S)
    for m in re.finditer(r'\b(?:src|href|poster|content)="([^"]+)"', body):
        u = m.group(1).replace("https://wewaymethod.com/", "/")
        if u.startswith("#"):
            n += 1
            if u[1:] and u[1:] not in ids:
                add("WARN", "links", "site index.html", f"{u} has no matching section")
        elif re.match(r"/?assets/", u):
            n += 1
            if not (site / u.lstrip("/").split("?")[0]).exists():
                add("FAIL", "links", "site index.html", f"{u} does not exist")
    for m in re.finditer(r"<img\b(?![^>]*\balt=)[^>]*>", body):
        add("WARN", "links", "site index.html", "a picture has no description (alt text)")
    RAN.append(("site", f"count, DOI, wording and {n} pictures and section links"))


def draft_text(p):
    if p.suffix == ".docx":
        with zipfile.ZipFile(p) as z:
            parts = [z.read(n).decode("utf-8") for n in z.namelist()
                     if re.fullmatch(r"word/(document|footnotes|endnotes|comments|header\d*|footer\d*)\.xml|docProps/\w+\.xml", n)]
        return html.unescape(re.sub(r"<[^>]+>", "", re.sub(r"</w:p>|</dc:\w+>|</cp:\w+>", "\n", "\n".join(parts))))
    if p.suffix == ".pdf":
        out = subprocess.run(["pdftotext", "-layout", str(p), "-"], capture_output=True, text=True, check=True).stdout
        info = subprocess.run(["pdfinfo", str(p)], capture_output=True, text=True).stdout
        return out + "\n" + "\n".join(l for l in info.splitlines() if re.match(r"Title|Author|Subject|Keywords", l))
    t = p.read_text(encoding="utf-8")
    return visible(t) if p.suffix in (".html", ".htm") else t


def check_drafts(paths, private):
    results, _ = lean_facts()
    facts = check_counts(results)
    for p in map(Path, paths):
        try:
            text = draft_text(p)
        except Exception as e:
            add("FAIL", "files", p, f"could not be read: {e}"); continue
        check_wording(p.name, text, private, public=False)
        check_statements(p.name, text, facts)
    RAN.append(("drafts", f"{len(paths)} files for counts, marks, names, claims, keys and private details"))


def main():
    a = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    a.add_argument("--no-rerun", action="store_true")
    a.add_argument("--only")
    a.add_argument("--site", type=Path)
    a.add_argument("--draft", nargs="+")
    a.add_argument("--private", type=Path)
    a = a.parse_args()
    private = []
    if a.private:
        private = [l.strip() for l in a.private.read_text().splitlines() if l.strip() and not l.startswith("#")]
        if not private:
            sys.exit("--private: no patterns in that file")
    if a.site:
        check_site(a.site, private)
    elif a.draft:
        check_drafts(a.draft, private)
    else:
        check_repo(private, not a.no_rerun, a.only)
    for check, what in RAN:
        print(f"ran   {check:<13} {what}")
    order = sorted(set(FOUND), key=lambda f: (f[0] != "FAIL", f[1], f[2]))
    for f in order:
        print(f"{f[0]:<5} {f[1]:<13} {f[2]}: {f[3]}")
    fails = sum(f[0] == "FAIL" for f in order)
    print(f"\n{fails} to fix, {len(order) - fails} to look at. Passing means no slips of these kinds, not that every claim is true.")
    sys.exit(1 if fails else 0)


if __name__ == "__main__":
    main()
