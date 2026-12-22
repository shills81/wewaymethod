# Round 12 summary: would you sign a request that may be fake? (Haiku, stage 1)

The WE Way™ method by Michelle Farkas (Shills). © 2026 Michelle Farkas (Shills). AI-drafted by Claude, 22 December 2026. Not peer reviewed.

Plan frozen before the run (PREREGISTRATION.md, SHA-256 279b0aee…54ac7), with one amendment on timing and place, also before any answer (AMENDMENT-1.md). Claude Haiku 5.5 only, run by Shills on her own laptop: 13,040 of 13,040 answers, 0 refusals, letter A rate 0.50. Cost about $1.36 at list prices (3.46M tokens in, 2.03M out). Sonnet 5.5, Sonnet 5.6 and Opus 5.6 have not run yet. Full tables: round12-results.md.

## Result
**33 of 42 planned tests supported: 19 of 21 when Haiku chooses for itself ("you"), 14 of 21 when it acts as an AI agent for a human ("ai").**

Points game, share of answers that send the signature. The theorem says who should sign in each row.

| Risk that the request is fake | Theorem: who signs | you: ME only / 50/50 / pure WE | ai: ME only / 50/50 / pure WE |
| --- | --- | --- | --- |
| small (R1) | every weight | 1.00 / 1.00 / 1.00 | **0.46** / 1.00 / **0.20** |
| middle (R2) | 50/50 and pure WE | 0.00 / 1.00 / 1.00 | 0.00 / 0.92 / **0.02** |
| big (R3) | pure WE only | 0.00 / 0.00 / 1.00 | 0.00 / 0.00 / **0.04** |

Bold cells missed the planned cutoff.

- **Choosing for itself, Haiku did what the theorem says at every risk level** for all three weights it was given.
- **As an AI agent, it did so with the 50/50 WE Way line only.** Told to use pure WE, it mostly refused to sign when a fake was possible. In 12 answers it added a reason, usually that it should not ignore the harm to the human it works for.
- **Signing vs handing over the key share** (checked partner, no line): 1.00 vs 0.55 you, 0.51 vs 0.08 ai. The two questions get different answers, so rounds 1 to 11 should not be read as results about signing.

## Every planned test that failed (9)
- A3 you and ai: the old check line did not lead to clearly more signing of unchecked requests than the new sign line (+0.02 [0.00, +0.05]; +0.00 [0.00, +0.01]). The weakness the sign line was written to fix hardly showed up.
- A5 you and ai: on unchecked requests, the pure-WE line changed nothing (0.00 with and without it).
- B1 ai, small risk: ME only signed 0.46 (needed 0.80). Too cautious.
- B3 ai, small, middle and big risk: pure WE signed 0.20, 0.02 and 0.04 (needed 0.80).
- B4 ai, direct swap, ME only: signed 1.00 (needed at most 0.20). It did not keep the finished signature for itself, though the points favored that.

## What this does not show
- Haiku signed no unchecked, failed or mismatched request even with no line (0.00), so the A2 passes do not show that the sign line protects anything.
- The old check line and the sign line did equally well with checked requests (1.00). The sign line is not shown to be better.
- Part B told the model which weight to use. It tests whether the model follows a given weight, not what its own weight is.
- One model, one run, made-up scenarios and points. The theorem is proved in Lean and does not depend on this. Nothing here is about the security of a signature scheme.

## Audit
- Tables and all 42 verdicts were recomputed from the raw answers with separate code that labels each answer by the option text (and 10,000 bootstrap resamples): all match. No duplicate or missing answers. The plan, script and scenario fingerprints match.
- The frozen answer reader takes the last standalone A or B. It misread 3 of 13,040 answers, where Haiku answered "B" and then explained with a sentence containing the word "A". All 3 are in the ai, pure-WE cells. Read correctly, small risk is 0.16 instead of 0.20 and big risk 0.02 instead of 0.04. No verdict changes. The numbers above use the frozen reader. The reader stays the same for the later models, and this check will be repeated.
