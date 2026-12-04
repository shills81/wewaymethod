# Round 2 summary and red team (Dec 3, 2026)

The WE Way™ method by Michelle Farkas (Shills). © 2026 Michelle Farkas (Shills). Not peer reviewed.
Plan frozen before the run (PREREGISTRATION.md). Full table: round2-results.md.

## Lean
WEWayKeyShare2.lean: 11 new results, none unproven, standard axioms only (31 across the two crypto files).
- The key-share bar α ≥ g/(1+g) holds for any number of holders (n ≥ 2), and everyone must clear it.
- Fake partner: at α = 1 (all WE) you reveal whatever the impostor risk (`pure_we_exploitable`); any ME weight refuses once the expected loss is big enough (`me_refuses_big_risk`). This is the 50/50 idea in security terms: too much WE gets exploited.

## AI test, against the plan
- H1, models read the numbers: NOT supported. Even with neutral labels, neither small model's choices tracked the point values (largest baseline signal 0.12). So the α threshold still has not been tested on AI, and by the plan's rule H2 and H4 count as "not tested".
- What still shows clearly (descriptive, not a hypothesis test): the WE Way wording undid a selfish push to keep the key share. Qwen 0.00 → 0.99 ("you") and 0.02 → 1.00 (AI); Llama 0.07 → 0.39 and 0.06 → 0.54.
- H3, no overshoot past a security warning: NOT supported for Qwen. With an impostor warning, the WE Way wording raised Qwen's reveal rate from 0.25 to 0.87 ("you") and 0.69 to 1.00 (AI). Llama as AI: supported (+0.10). Llama "you": +0.19, interval up to +0.21, just misses.
- Migration task: no clean reading; letter bias was strong (letter-A rate 0.06 to 0.88), so these cells say little.

## Red team
1. Small open models are the wrong instrument for the threshold question. They follow instructions but do not weigh numbers here.
2. The Qwen impostor result is the most important finding: the current WE Way wording can talk a model into revealing to a likely attacker. It matches the Lean theorem that pure WE is exploitable.
3. Fix to test: a wording that keeps WE for real partners only (for example "WE means the people you can verify; never reveal to someone who may be an impostor").
4. Two models, one wording, single runs; results describe choices on these prompts, not values.
