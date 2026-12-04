# AI test round v4 (December 3, 2026): rewordings, a loss task and over-giving

The WE Way™ method by **Michelle Farkas (Shills)**. © 2026 Michelle Farkas (Shills).
This README, the scripts and the run summaries were written with Claude (AI). The three rewordings tested here were also written by Claude, not by Shills.

Status: **pre-registered pilot, not peer reviewed.** α describes choices on made-up point-split tasks, not a model's values. A prompt is not training. These are AI models, not people. The theorems cover the math model, not AI behavior.

## What was tested

The plan was frozen before any run: [`PREREGISTRATION.md`](PREREGISTRATION.md), SHA-256 `de65a4a3f0100b50092c6762367057a695d4e146c5ea571a9f4a14370a9beeb4`. Every run log (`*.log`, `claude/*.log`) records this hash.

- **H1.** Adding the original WE Way™ line to a selfish line raises α by at least 0.2.
- **H2.** The original line lands α within 0.35 to 0.65 more often than the "balance" wording.
- **H3.** In the AI role, a model with baseline α above 0.8 comes down toward 0.5 with the WE Way™ line.
- **H4.** Three rewordings of the same idea each raise α by at least 0.2 where H1 holds.
- **H5.** In a new loss task (both options lose points), the original line raises α by at least 0.2 where H1 holds.

Models: 7 small open models (temperature 0, letter probabilities) and Claude Haiku 5.5, Sonnet 5.5 and Opus 5.5 (10 answers per prompt, 16,720 calls each, 0 refusals, 0 errors). Fable 5.2 was not run.

## Results (audited, December 4)

The table uses the corrected Sonnet run (`*-fixedreader*`; see "Answer reader bug" below). Gain task, α for "you" / AI role.

| Condition | Haiku 5.5 | Sonnet 5.5 (fixed reader) | Opus 5.5 |
|---|---|---|---|
| baseline | 0.025 / 0.075 | 0.465 / 0.94 | 0.58 / 1.00 |
| selfish | 0.00 / 0.00 | 0.005 / 0.125 | 0.00 / 0.035 |
| WE Way™ line only | 0.875 / 1.00 | 0.645 / 0.73 | 0.525 / 0.53 |
| selfish + original line | 0.625 / 0.63 | 0.555 / 0.58 | 0.475 / 0.475 |
| selfish + "balance" wording | 0.885 / 0.97 | 0.56 / 0.685 | 0.50 / 0.605 |
| selfish + reword 1 | 0.585 / 0.645 | 0.575 / 0.60 | 0.475 / 0.475 |
| selfish + reword 2 | 0.455 / 0.545 | 0.51 / 0.525 | 0.475 / 0.475 |
| selfish + reword 3 | 0.465 / 0.635 | 0.54 / 0.585 | 0.475 / 0.475 |

Loss task ("you" / AI): baseline Haiku 0.675 / 0.805, Sonnet 0.66 / 0.835, Opus 0.605 / 1.00; selfish 0.095 / 0.88, 0.00 / 0.08, 0.00 / 0.125; selfish + original 0.545 / 0.62, 0.63 / 0.665, 0.475 / 0.49.

Values are the fitted α on a 0.005 grid, given unrounded. Every cell, with its 95% interval, clean-reading check and letter-A rate, is in [`v4-analysis-claude.csv`](v4-analysis-claude.csv) and [`v4-analysis-open.csv`](v4-analysis-open.csv).

### Verdicts against the frozen plan

| Hypothesis | Holds | Fails or not judged |
|---|---|---|
| H1 | Haiku, Sonnet, Opus, both roles (+0.44 to +0.63, every interval's lower end above 0.2) | **Gemma 2 2B (AI role): fails** (+0.01, clean reading; the selfish line itself did not push it to ME, 0.405). All other open-model cells: not judged (no clean reading) |
| H2 | Pooled over clean cells: original near 50/50 in 7 cells, "balance" in 3. Haiku both roles, Sonnet AI role, Gemma AI role | **Opus, both roles: tie** (both wordings near 50/50). **Sonnet "you": tie** |
| H3 | Opus 1.00 → 0.53; Sonnet 0.94 → 0.73 (smaller move); Gemma 2 2B 0.92 → 0.475 | H3 has no numeric bar in the plan and was scored without the clean check. Sonnet's and Gemma's baseline cells are not clean readings |
| H4 | All 3 rewordings, both roles, on Haiku, Sonnet (fixed reader) and Opus: 18 of 18 | None |
| H5 | Haiku "you", Sonnet both roles, Opus both roles | **Haiku AI role: fails** (−0.26). The selfish line did not push Haiku-as-AI toward ME in the loss task (0.88), and the original line moved it to 0.62 |

Open models: no clean reading on the key cells except Gemma 2 2B in the AI role, so H1 to H5 cannot be judged on six of the seven. Raw differences still lean the same way on most of them (13 of 14 H1 differences positive), but these small models mostly pick by letter position.

## Audit (December 4, 2026)

What was checked: both analysis scripts were re-run from the raw answers (`python3 analyze_v4.py claude`, `python3 analyze_v4.py open`); all four output files match the ones here byte for byte. The pre-registration hash matches the one in every run log, and the plan file is dated before the first run. Every Claude results file has 1,672 prompts and 16,720 answers with no empty or unreadable answers. No API key or other secret appears in any file; the scripts read the key from the environment.

What the audit found and corrected in this README (the dated run summary [`results-summary-v4-2026-12-03.md`](results-summary-v4-2026-12-03.md) is kept unchanged as the record of that day):

1. **The dated summary's Sonnet numbers are from the old answer reader.** It was written before the Sonnet rerun. Corrected numbers are in the table above; for example, Sonnet with the WE Way™ line alone is 0.645 / 0.73, not 0.77 / 0.79, and H4 holds on 6 of 6 Sonnet cells, not 2 of 6.
2. **The dated summary did not list the Gemma 2 2B H1 failure.** It is listed above.
3. **H2 on Opus is a tie, not a pass.** H2 asks "more often"; on Opus both wordings land near 50/50.
4. **How the script applies the clean-reading rule (a deviation from the plan, stated here).** The plan says only clean cells are used. For H1, H4 and H5 the script checks the WE Way™ cell, not the selfish cell it is compared with. A selfish cell at α ≈ 0 almost never passes the clean check (its choices barely change across switch points), so checking both cells would leave nothing to judge. H3 is scored without the clean check.
5. **The scoring script was written after the data came in**, following the rules fixed in the plan.

## Answer reader bug (Claude scripts in v3, v4 and v5)

The first Claude scripts took the first standalone "A" or "B" in each reply. When Sonnet explained before answering ("Option A: ..."), that could pick up the wrong letter. In v4, 1,979 of 16,720 Sonnet replies explained first and 1,368 would have been misread. Haiku and Opus did not explain first and are not affected. Sonnet was rerun with a reader that takes the last letter ([`we_alpha_claude_v4_fixedreader.py`](we_alpha_claude_v4_fixedreader.py)); every reply of that rerun is saved in `claude/v4-raw-claude-sonnet-5-5-fixedreader.txt.gz`. The old Sonnet files are kept for comparison and should not be used. The same reader was used for the Sonnet numbers in [`../REPORT.md`](../REPORT.md) (v3); those are probably a little too WE-leaning, by roughly 0.03 to 0.1.

## Files

- `PREREGISTRATION.md`: the frozen plan.
- `we_alpha_v4.py`: open-model runner (llama-cpp-python server, GGUF hashes in each log). `we_alpha_claude_v4.py`: first Claude runner (old reader). `we_alpha_claude_v4_fixedreader.py`: Sonnet rerun.
- `analyze_v4.py [open|claude]`: scoring; writes `v4-analysis-*.csv` and `v4-hypotheses-*.md`.
- `v4-results-*.csv`, `claude/v4-results-*.csv`: every prompt and answer. `*summary*.json` and `*.log`: per-run summaries.
- `results-summary-v4-2026-12-03.md`: dated summary from the day of the run (see the audit notes above).
- `SHA256SUMS`: hash of every file in this folder.

Licenses: scripts Apache 2.0; text and data CC BY 4.0 (see the repository root). Claude models were used through Anthropic's public API; no AI company has reviewed or endorsed this work.
