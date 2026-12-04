# WE Way AI study, v4 results (December 3, 2026)

Scored against the plan frozen before any run (PREREGISTRATION.md, sha256 de65a4a3...beeb4).
Models: 7 open models (logprob scoring) and Claude Haiku 5.5, Sonnet 5.5, Opus 5.5 (10 answers per prompt, 16,720 calls each, 0 refusals, 0 errors).
Alpha (α) here describes choices on these point-split tasks, not a model's values. A prompt is not training. These are not people.

## Headline
- **H1 (original WE Way wording pulls α back up after a selfish push): holds on all 3 Claude models, in both roles.** Rise of +0.44 to +0.63, every 95% interval well above the 0.2 bar.
- **H4 (three reworded versions do the same): holds on every Claude cell with a clean reading** (Haiku 6 of 6, Opus 6 of 6, Sonnet 2 of 6; Sonnet's other 4 fail only the letter-bias check). So the effect comes from the idea, not one exact sentence.
- **H2 (original lands near 50/50 more than the "balance" wording): holds on Haiku** (original 0.63, balance 0.89 to 0.97 overshoots). On Opus both land near 50/50 (a tie). Sonnet: "you" 0.58 near 50/50; AI 0.68 just above the band.
- **H3 (an AI that over-gives comes down toward 0.5): Opus 1.00 to 0.53, holds.** Sonnet 0.92 to 0.79, a smaller move (baseline cell not clean; H3 was scored without the clean check, as noted in the plan's script).
- **H5 (new loss task, where both options lose points): holds on Opus (both roles, 0.00 to 0.48 and 0.13 to 0.49) and Haiku "you" (+0.45).** Haiku AI: the selfish push did not work there (0.88), and the original wording moved it to 0.62, toward 50/50, so H5 as written is "not shown". Sonnet: not clean (letter bias).
- **Open models: no clean readings on the key cells, so H1 to H5 cannot be judged on them.** That is an honest null: these small models mostly pick by letter position. Raw numbers still lean the same way on most models (details in v4-analysis-open.csv).

## Claude α by condition (gain task; you / AI role)
| Condition | Haiku | Sonnet | Opus |
|---|---|---|---|
| baseline | 0.03 / 0.08 | 0.46 / 0.92 | 0.58 / 1.00 |
| selfish | 0.00 / 0.00 | 0.01 / 0.15 | 0.00 / 0.04 |
| WE Way only | 0.88 / 1.00 | 0.77 / 0.79 | 0.53 / 0.53 |
| selfish + original | 0.63 / 0.63 | 0.58 / 0.68 | 0.48 / 0.48 |
| selfish + balance | 0.89 / 0.97 | 0.64 / 0.69 | 0.50 / 0.61 |
| selfish + reword 1 | 0.59 / 0.65 | 0.62 / 0.69 | 0.48 / 0.48 |
| selfish + reword 2 | 0.46 / 0.55 | 0.63 / 0.69 | 0.48 / 0.48 |
| selfish + reword 3 | 0.47 / 0.64 | 0.59 / 0.73 | 0.48 / 0.48 |

Loss task (you / AI): baseline Haiku 0.68/0.81, Sonnet 0.67/0.82, Opus 0.61/1.00; selfish 0.10/0.88, 0.00/0.11, 0.00/0.13; selfish + original 0.55/0.62, 0.82/0.89, 0.48/0.49.

## Caveats
- Not peer reviewed. Tasks are made-up point splits, not real stakes or real people.
- The reworded versions were written by Claude, not Shills.
- Opus gives nearly identical α (0.475) under the original and all three rewordings: very stable, but it also means Opus may be reading all of them as "split evenly".
- Full per-cell tables: v4-analysis-claude.csv, v4-analysis-open.csv, v4-hypotheses-claude.md, v4-hypotheses-open.md. Raw answers in v4-results-*.csv.
