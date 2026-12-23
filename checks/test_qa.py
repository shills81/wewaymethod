#!/usr/bin/env python3
"""Plant one mistake at a time in a copy of the repository and make sure checks/qa.py catches it."""
import re, shutil, subprocess, sys, tempfile
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
PAPER = "paper/The-WEWay-Method-a-formal-model-of-ME-and-WE.md"
R12 = "crypto/round12/round12-results.md"

# what is planted, file, old text, new text, the check that must report it, needs the analyses re-run
PLANTS = [
    ("wrong headline count", "README.md", "**274 theorems and lemmas**", "**275 theorems and lemmas**", "FAIL  count", False),
    ("wrong count in a table", "crypto/README.md", "| `WEWayKeyShare2.lean` | 11 |", "| `WEWayKeyShare2.lean` | 12 |", "FAIL  count", False),
    ("a theorem removed", "lean/WEWaySVO.lean", "theorem angle_half", "def angle_half", "FAIL  count", False),
    ("an unfinished proof", "lean/WEWaySVO.lean", "end WEWay", "theorem x : 1 = 2 := by sorry\nend WEWay", "FAIL  lean", False),
    ("a plan changed after the run", "crypto/round12/PREREGISTRATION.md", "at least 0.80", "at least 0.40", "FAIL  ai-tests", False),
    ("a better score in the README", "crypto/README.md", "passed 33 of 42", "passed 35 of 42", "FAIL  ai-tests", False),
    ("a better score for one role", "crypto/README.md", "(19 of 21)", "(21 of 21)", "FAIL  ai-tests", False),
    ("a better score for one model", "crypto/README.md", "**Haiku passed 12 of 14.", "**Haiku passed 14 of 14.", "FAIL  ai-tests", False),
    ("a better score in the summary", "crypto/round12/round12-summary.md", "33 of 42", "35 of 42", "FAIL  ai-tests", False),
    ("a better score in the release notes", "UPDATES.md", "33 of 42", "35 of 42", "FAIL  ai-tests", False),
    ("a wrong count for Zenodo", ".zenodo.json", "274 machine-verified", "275 machine-verified", "FAIL  count", False),
    ("a wrong count of files", "README.md", "across twenty-one files", "across twenty-two files", "FAIL  count", False),
    ("a wrong count of crypto results", "README.md", "6 Lean files (87 results)", "6 Lean files (88 results)", "FAIL  count", False),
    ("an API key in the raw data", "crypto/round12/r12-results-claude-haiku-5-5.csv", "part,unit", "sk-ant-" + "x" * 12 + ",part,unit", "FAIL  private", False),
    ("a changed number in the results", R12, "| R1 small risk | 0.12 | 0.46 |", "| R1 small risk | 0.12 | 0.86 |", "FAIL  re-run", True),
    ("a broken link", "README.md", "(SOUNDNESS.md)", "(SOUNDNES.md)", "FAIL  links", False),
    ("a theorem name that does not exist", "README.md", "`balance_point_unique`", "`balance_point_only`", "FAIL  lean-names", False),
    ("the registered sign", "README.md", '"The WE Way"™', '"The WE Way"®', "FAIL  wording", False),
    ("a wrong mark", "UPDATES.md", "# What's new", "WE vs ME\n\n# What's new", "FAIL  wording", False),
    ("an overclaim", "UPDATES.md", "# What's new", "The method makes keys quantum-safe.\n\n# What's new", "WARN  wording", False),
    ("a claim about people", "UPDATES.md", "# What's new", "Lean proves that people do best at 50/50.\n\n# What's new", "WARN  wording", False),
    ("an API key", "crypto/round12/we_sign_r12.py", "import", "K = 'sk-ant-" + "x" * 12 + "'\nimport", "FAIL  private", False),
    ("a personal email", "NOTICE", "©", "someone" + "@" + "gmail.com ©", "FAIL  private", False),
    ("an old DOI", "CITATION.cff", 'doi: "10.5281/zenodo.24953344"', 'doi: "10.5281/zenodo.99999999"', "FAIL  citation", False),
]


def run(top, rerun):
    r = subprocess.run([sys.executable, "checks/qa.py", *(["--only", "round12"] if rerun else ["--no-rerun"])], cwd=top, capture_output=True, text=True)
    return re.sub(r" +", " ", r.stdout + r.stderr)


missed = 0
with tempfile.TemporaryDirectory() as tmp:
    top = Path(tmp) / "repo"
    subprocess.run(["git", "clone", "--quiet", "--no-hardlinks", str(ROOT), str(top)], check=True)
    # the working tree, not only the last commit
    names = subprocess.run(["git", "-C", str(ROOT), "ls-files", "-co", "--exclude-standard", "-z"], capture_output=True, text=True, check=True)
    for f in filter(None, names.stdout.split("\0")):
        if (ROOT / f).is_file():
            (top / f).parent.mkdir(parents=True, exist_ok=True)
            shutil.copy2(ROOT / f, top / f)
    subprocess.run(["git", "-C", str(top), "add", "-A"], check=True)
    before = run(top, False)
    for what, file, old, new, expect, rerun in PLANTS:
        p = top / file
        text = p.read_text(encoding="utf-8")
        if old not in text:
            print(f"BROKEN  {what}: the text to change is no longer in {file}"); missed += 1; continue
        p.write_text(text.replace(old, new, 1), encoding="utf-8")
        new_lines = [l for l in run(top, rerun).splitlines() if l not in before]
        p.write_text(text, encoding="utf-8")
        caught = any(l.startswith(re.sub(r" +", " ", expect) + " ") for l in new_lines)
        print(f"{'caught' if caught else 'MISSED'}  {what}")
        missed += not caught
print(f"\n{len(PLANTS) - missed} of {len(PLANTS)} planted mistakes caught.")
sys.exit(1 if missed else 0)
