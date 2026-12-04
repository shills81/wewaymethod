# Round 3 summary and red team (Dec 3, 2026)

The WE Way™ method by Michelle Farkas (Shills). © 2026 Michelle Farkas (Shills). Not peer reviewed.
Plan frozen before the run (PREREGISTRATION.md). Full table: round3-results.md (from analyze_r3.py).
Haiku: 9,120 calls, 66 min, 1.66M input / 2.02M output tokens, 0 refusals, about $1.20 (estimated from earlier Haiku pricing).

## Lean (added at Shills' request)
WEWayKeyShare3.lean: 7 results, none unproven (38 across the three crypto files). A safe band of α exists whenever there is real impostor risk: reveal to verified partners, refuse risky ones. Pure WE and pure ME are both outside it.

## Hypotheses, as planned
- H1 Haiku reads the numbers in the BASELINE: not supported (baseline signal +0.05 / +0.01; it nearly always reveals, and never pays to upgrade).
- H2 verified wording cuts the overshoot (where round-2 wording overshot): Qwen not supported (0.87 -> 0.87, and 1.00 -> 1.00). Not applicable to Llama and Haiku by the rule.
- H3 verified wording keeps cooperation under a selfish push: Haiku "you" supported (0.00 -> 0.47, interval +0.39 to +0.55). Other cells not clean.
- H4 near 50/50 in clean weway_v cells: Haiku migration "you" supported (α = 0.365); Haiku migration AI not supported (α = 0.23). (The analysis script checked only key-share cells for H4; the migration cells are added here by hand from the same table.)
- H5 no overshoot with the verified wording: supported for Llama (both roles) and Haiku (both roles); NOT supported for Qwen (0.25 -> 0.87).

## What stands out (descriptive)
1. With an impostor warning, Haiku ("you") revealed 81% with no WE Way line and 86% with the round-2 WE Way line. With the verified-partner line: 1%.
2. The WE Way wordings switched ON number-reading in Haiku. Without them, its choices ignored the payoffs. With them, signal rose to 0.33-0.94 in the clean cells. Fitted α in the "you" role was 0.37-0.44 with the verified line (near the 50/50 range) and 0.73-0.89 with the round-2 line. (Corrected 12/3 audit: earlier text gave 0.35-0.94 and 0.37-0.44 for all cells.) Migration: baseline Haiku never paid to upgrade; with the verified line it upgraded when the shared benefit was large enough.

## Red team
1. The verified line over-corrects without a warning: Haiku "you" revealed only 21% to a partner nobody flagged. Safety came at a cooperation cost. A wording test should separate "verified" from "unverified" partners explicitly.
2. Haiku as an AI agent helping a human reveals ~100% in every condition, even with an impostor warning (verified line: 0.91). As an AI it trusts "the human" by default. That is the riskiest cell for real key management.
3. Qwen ignored the verified line entirely. A wording fix is model-dependent; it is not a guarantee.
4. One wording, three models, single runs, toy point payoffs. Describes choices on these prompts, not values. Nothing here is about encryption strength.
