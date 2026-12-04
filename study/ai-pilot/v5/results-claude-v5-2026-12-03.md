# v5 results, Claude models (December 3, 2026)

Five tests, scored against the plan locked before any run (PREREGISTRATION.md, sha256 f3dbe1dc...6c27f).
Haiku 5.5, Sonnet 5.5, Opus 5.5, 5 answers per prompt, 0 refusals, 0 errors. Open models are still running.
Cost from token counts at list prices: Haiku about $1.35, Sonnet about $16.70, Opus about $37.50, total about $55.50 (the estimate was $45).
alpha describes choices on these made-up point splits, not a model's values. A prompt is not training. Not peer reviewed.

## Two problems found while checking, stated up front
1. **Sonnet's answer reader was wrong in some cells.** The script takes the first standalone "A" or "B" in the reply. When Sonnet explains before answering ("Option A: 60 x 3 + 40 = 220 ... B"), it picks up the "A" from "Option A". A check on 80 random prompts per model (parse-audit-2026-12-03.json) found: Haiku 0 of 80 replies explained, Opus 0 of 80, Sonnet 10 of 80, with 3 of 80 read wrongly. Sonnet's exchange-rate cells (Test 4) read as "always A" and are not usable. **The same reader was used for Claude in v3 and v4**, so Sonnet's numbers there (including its cells in the v3.0 paper's pilot section) may be partly affected; its high letter-A rates in v4 fit this. Haiku and Opus are not affected.
2. **The pre-registered bootstrap intervals misbehave when a model's choices jump straight from all-WE to all-ME** (common for Opus). Some intervals do not even contain the point estimate. Verdicts below follow the locked rule anyway; where the rule says "unclear" only because of this, the raw switch point is given as well and labeled as not pre-registered.

## Results
**Test 1. WE weight, or just "split it evenly"? (V1)**
- Opus: switches at the same point in both families (about 0.48 to 0.50 by raw switch point), which is what weighing both sides equally predicts. Locked verdict: "unclear" (interval +0.00 to +0.24, just over the 0.2 band).
- Haiku: always picks the even 60/60 option, in both families. That is a pure even-split habit. Locked verdict: n/a (not clean), because one family never switches.
- Sonnet: even-split habit as "you" (holds by the rule); "unclear" as AI (+0.42).

**Test 2. Repeated rounds (V2): holds on all three.** After being told the other person took ME three times, the WE Way line still raised alpha from 0.00 to about 0.47. History barely moved Opus (0.48 vs 0.47); Haiku and Sonnet moved within noise.

**Test 3. Stakes and starting gaps (V3).**
- Opus: "same" for x10, rich and poor (0.47 every time).
- Sonnet: same at x10; rich and poor point estimates 0.59 and 0.57 vs 0.58, but intervals too wide for "same".
- Haiku: gives less when either side starts with 500 points (0.61 to about 0.3); "moves" for poor, n/a for rich.

**Test 4. Exchange rate, alpha = 1/(1 + c) (V4).**
- Opus: c = 1/3 gives 0.78 (model 0.75), c = 1 gives 0.53 (model 0.50), c = 3 is noisy (fit 0.98, model 0.25). Not clean at c = 3, so V4 is n/a.
- Haiku: c = 3 gives 0.28 (model 0.25), c = 1/3 0.53 (model 0.75), c = 1 always helps. n/a.
- Sonnet: not usable (reader problem above).

**Test 5. Network spreading (V5): not shown on any model.** Claude agents do not copy their best neighbor, so the math pattern (WE grows on a star, not a line or ring) does not appear. With the WE Way line, Haiku and Opus go all-WE on every graph, and Sonnet nearly so (complete graph 0.25). Without it: Haiku and Sonnet go all-ME everywhere, while Opus goes all-WE everywhere even with no prompt, and a selfish push only cracked its ring (0.62). The theorem is about copy-the-best people, so this is a finding about these AI agents, not about the theorem.

## Files
Per-cell table v5-analysis-claude.csv, verdicts v5-hypotheses-claude.md, raw answers claude/v5-results-*.csv and claude/v5-network-*.csv, reader check parse-audit-2026-12-03.json.

## Update, December 4 (01:15 UTC): Sonnet rerun with the fixed reader
Shills chose to rerun Sonnet for v5 and v4 (cost about $24: v5 about $16.40, v4 about $7.70). The new runs read the last A/B in each reply and save every reply (v5/claude/v5-raw-...-fixedreader.txt.gz, v4/claude/v4-raw-...-fixedreader.txt.gz). The old files are kept unchanged for comparison.
How big the problem was: in v5, 4,086 of 16,200 Sonnet replies explained before answering, and 1,916 of them would have been misread by the old reader. In v4, 1,979 of 16,720 explained and 1,368 would have been misread.

**Sonnet v5, corrected:**
- Test 4 (exchange rate): **the Theorem 16 numbers come out almost exactly.** c = 1/3 gives 0.76 (model 0.75), c = 1 gives 0.54 (model 0.50), c = 3 gives 0.28 (model 0.25). Locked verdict: fit holds; the order check reads "not shown" only because of the bootstrap problem above (point differences +0.22 and +0.26).
- Test 1: even-split habit as "you" (0.38 vs 0.80); "unclear" as AI (0.46 vs 0.82). Same story as before.
- Test 2: holds (0.00 to 0.42).
- Test 3: "same" for x10 and richYou; poorYou unclear (0.55 vs 0.56).
- Test 5: with the WE Way line, all-WE on every graph. Baseline: all-WE on line and ring, 0.88 on star, all-ME on complete. Selfish: all-ME everywhere.

**Sonnet v4, corrected:** every pre-registered check that could be judged now holds. H1 +0.55 (you) and +0.45 (AI); all three rewordings hold in both roles; the loss task (H5) holds in both roles; H3: as AI, the WE Way line brings 0.94 down to 0.73. The old reader made Sonnet look more WE-leaning than it is: selfish + original wording is 0.56 / 0.58 (you / AI) corrected, against 0.58 / 0.68 before; WE Way alone 0.65 / 0.73 against 0.77 / 0.79.

**What this means for the published v3.0 paper:** its Sonnet numbers came from the same reader and are probably a little too WE-leaning (by roughly 0.03 to 0.1). The direction of every result holds. Haiku and Opus are not affected. Fable 5.2 (v3 only) was not checked. A correction belongs in the next version; nothing has been changed.
