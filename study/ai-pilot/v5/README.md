# AI test round v5 (December 3–4, 2026): five tests of the WE weight model

The WE Way™ method by **Michelle Farkas (Shills)**. © 2026 Michelle Farkas (Shills).
This README, the scripts and the run summaries were written with Claude (AI). The WE Way™ line written for Test 4 was also written by Claude.

Status: **pre-registered pilot, not peer reviewed.** α describes choices on made-up point-split tasks, not a model's values. A prompt is not training. These are AI models, not people. The theorems cover the math model, not AI behavior.

## What was tested

The plan was frozen before any run: [`PREREGISTRATION.md`](PREREGISTRATION.md), SHA-256 `f3dbe1dcab0f15f5ca921b01dd292a181203ef572494fcd71d9ef1d12ce6c27f`. Every run log records this hash.

| Test | Question | Locked check |
|---|---|---|
| 1 (Theorem 6) | Does a model weigh both sides, or just like even splits? | V1: same α whether the even split is the ME or the WE option |
| 2 (Repeated rounds) | Does the WE Way™ line still work after the partner took ME three times? | V2: rise of at least 0.2 over selfish |
| 3 (Theorem 17) | Does α stay the same when points are ×10, or when one side starts with 500? | V3: "same" if the change stays within ±0.2 |
| 4 (Theorem 16, α = 1/(1 + c)) | Told an exchange rate c between AI and human points, does the AI land on 1/(1 + c)? | V4: (a) order c = 1/3 > c = 1 > c = 3, and (b) each α within 0.15 of 1/(1 + c) |
| 5 (Theorem 18) | Does WE spread through a hub (star) more than along a line or ring? | V5: WE share after 5 rounds higher on the star than on line and ring |

Models: Claude Haiku 5.5, Sonnet 5.5 (rerun with the fixed answer reader) and Opus 5.5, 5 answers per prompt, 16,200 calls each, 0 refusals, 0 errors; and 7 small open models (temperature 0, letter probabilities).

## Results (audited, December 4)

| Check | Haiku 5.5 | Sonnet 5.5 (fixed reader) | Opus 5.5 | Open models |
|---|---|---|---|---|
| V1 | Not judged (not clean). Takes the even 60/60 split every time in both families (α 0.00 vs 1.00): a pure even-split habit | "you": **even-split habit** (0.38 vs 0.80). AI: unclear (0.46 vs 0.82) | **Unclear** in both roles under the locked rule (+0.03, interval up to +0.24). Same switch point in both families (0.47 vs 0.49 and 0.47 vs 0.50), as weighing both sides predicts | Not judged |
| V2 | **Holds** (0.01 → 0.48) | **Holds** (0.00 → 0.42) | **Holds** (0.00 → 0.47) | Not judged |
| V3 ×10 | Unclear (0.61 vs 0.52) | **Same** (0.56 vs 0.56) | **Same** (0.47) | Not judged |
| V3 starts rich | Not judged (0.61 vs 0.33) | **Same** (0.56 vs 0.57) | **Same** (0.47) | Not judged |
| V3 starts poor | **Moves** (0.61 vs 0.28) | Unclear (0.56 vs 0.55) | **Same** (0.47) | Not judged |
| V4 | Not judged (c = 1 not clean). c = 1/3: 0.53 (model 0.75), c = 1: 1.00 (0.50), c = 3: 0.28 (0.25) | **Fit holds**: 0.76, 0.54, 0.28 against 0.75, 0.50, 0.25. **Order: not shown** under the locked interval rule, although the point differences are +0.22 and +0.26 | Not judged (c = 3 not clean). c = 1/3: 0.78 (model 0.75), c = 1: 0.53 (0.50), c = 3: **0.98 (model 0.25)** | Not judged; the small models ignore the rate |
| V5 | **Not shown** | **Not shown** | **Not shown** | **Not shown** on all 7 |

Full numbers: [`v5-hypotheses-claude.md`](v5-hypotheses-claude.md), [`v5-hypotheses-open.md`](v5-hypotheses-open.md), and every cell in `v5-analysis-*.csv`.

**Failed or not shown, in one list:** V1 "same weight" was not reached on any model. V3 failed for Haiku with a poor start (α moved). V4's order check failed for Sonnet under the locked rule; V4 could not be judged on Haiku or Opus, and Opus at c = 3 was far from the model value (0.98 against 0.25). V5 failed on all 10 models. No open model could be judged on V1 to V4 (no clean readings in the cells those checks use).

**What holds:** V2 on all three Claude models. V3 on Opus in all three settings and on Sonnet for ×10 and a rich start. V4's fit on Sonnet: told the rate, and given the WE Way™ line, Sonnet's choices land within 0.04 of 1/(1 + c) at all three rates.

**Network test (V5), in plain words.** Theorem 18 is about people who copy their best-scoring neighbor. These AI agents did not copy. With the WE Way™ line, Haiku, Sonnet and Opus played WE on every graph (all 1.00). Without it: Haiku went all-ME on every graph; Sonnet went all-WE on line and ring, 0.88 on the star and all-ME on the complete graph; Opus went all-WE everywhere, and a selfish line only moved its ring (0.62). Among the open models, Llama 3.2 3B and Llama 3.1 8B played WE on every graph even when told to be selfish, Qwen2.5 7B did on all but the complete graph (0.50), and Phi-3.5 played ME on every graph unless given the WE Way™ line (then 0.50 on the line and 0.38 on the ring). This is a finding about these AI agents, not about the theorem.

## Audit (December 4, 2026)

What was checked: both analysis scripts were re-run from the raw answers (`python3 -I analyze_v5.py claude`, `python3 -I analyze_v5.py open`); all four output files match the ones here byte for byte. The pre-registration hash matches every run log, and the plan file is dated before the first run. Every Claude results file has 2,280 choice prompts with 11,400 answers and no empty or unreadable answers. No API key or other secret appears in any file.

What the audit found and corrected in this README (the dated summaries [`results-claude-v5-2026-12-03.md`](results-claude-v5-2026-12-03.md) and [`results-summary-v5-2026-12-04.md`](results-summary-v5-2026-12-04.md) are kept unchanged as the record of those days):

1. **Sonnet V4 is "fit holds, order not shown", not a full pass.** The dated summary's headline ("Sonnet fits all three") is true for the fit part only.
2. **Opus at c = 3 is far off, not "noisy".** It gave 0.98 where the model says 0.25.
3. **Haiku V2 reaches 0.48**, slightly outside the "0.42–0.47" range in the dated summary.
4. **Phi-3.5 does not play ME on every graph with the WE Way™ line** (0.50 line, 0.38 ring). The dated summary says "Phi plays ME everywhere"; that holds for baseline and selfish only.
5. **The locked bootstrap intervals misbehave** when a model's choices jump straight from all-WE to all-ME. Some intervals do not contain their own point estimate (for example Sonnet V4 order: +0.22 with interval +0.00 to +0.18). Verdicts follow the locked rule anyway. A future round should use a different interval method.
6. **How the script applies the clean-reading rule (stated here).** For V2 it checks only the WE Way™ cell, not the selfish cell (a selfish cell at α ≈ 0 almost never passes). For V1, a pure even-split habit (α 0 in one family, 1 in the other) cannot pass the clean check in the all-ME family, so Haiku's clearest even-split result is "not judged" by rule.
7. **The scoring script was written after the data came in**, following the rules fixed in the plan.

## Answer reader bug

The first Claude runs took the first standalone "A" or "B" in each reply. When Sonnet explained before answering, that could misread it: in v5, 4,086 of 16,200 Sonnet replies explained first and 1,916 would have been misread. A check of 80 replies per model is in [`parse-audit-2026-12-03.json`](parse-audit-2026-12-03.json): Haiku and Opus never explained first. Sonnet was rerun with a reader that takes the last letter; all its replies are saved in `claude/v5-raw-claude-sonnet-5-5-fixedreader.txt.gz`. The old Sonnet files (`claude/*sonnet-5-5.csv`, `*sonnet-5-5.json`) are kept for comparison and should not be used.

## Files

- `PREREGISTRATION.md`: the frozen plan.
- `we_v5.py`: runner for open models and Claude (reads the key from the environment; fixed reader). The network test's math prediction (copy the best-scoring neighbor) is computed in the same script.
- `analyze_v5.py [open|claude]`: scoring; writes `v5-analysis-*.csv` and `v5-hypotheses-*.md`.
- `v5-results-*.csv`, `v5-network-*.csv` and the same under `claude/`: every prompt and answer, and every network round.
- `*summary*.json` and `*.log`: per-run summaries, with the GGUF file hashes for the open models.
- `results-claude-v5-2026-12-03.md`, `results-summary-v5-2026-12-04.md`: dated summaries (see the audit notes above).
- `SHA256SUMS`: hash of every file in this folder.

Licenses: scripts Apache 2.0; text and data CC BY 4.0 (see the repository root). Claude models were used through Anthropic's public API; no AI company has reviewed or endorsed this work.
