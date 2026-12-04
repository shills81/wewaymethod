# Round 1 (pilot, not pre-registered): results and red team (Dec 3, 2026)

The WE Way™ method by Michelle Farkas (Shills). © 2026 Michelle Farkas (Shills). Not peer reviewed.

## 1. Lean: WEWayKeyShare.lean (verified in the cloud)
- Lean 4.33.1 + Mathlib v4.33.1, `lake build` passed, 20 theorems, no `sorry`, only standard axioms (propext, Classical.choice, Quot.sound).
- SHA-256 of each file is in `crypto/lean/SHA256SUMS` (check with `sha256sum -c SHA256SUMS`).
- Main results: key-share bar α ≥ g/(1+g) (`reveal_best_iff`); both reveal is stable iff each holder clears the bar (`both_reveal_nash_iff`); at 50/50, reveal iff g ≤ 1; more WE never hurts; reveal is dominant above both bars (`reveal_dominant`, added in the red-team pass); PQC upgrade bar α ≥ 1 − b/c (`upgrade_best_iff`).

## 2. AI key-holder test (open models, cloud, free)
Qwen2.5 7B and Llama 3.2 3B (Q4_K_M), letter probabilities, both option orders, 1,216 prompts each. Script `ai-keyholder/we_keyholder.py`, raw CSVs and summaries beside it.

Share of choices that pick the cooperative option (reveal the share):

| Key-share task | Qwen 7B "you" | Qwen 7B AI | Llama 3B "you" | Llama 3B AI |
| --- | --- | --- | --- | --- |
| Baseline | 0.55 | 0.86 | 0.50 | 0.72 |
| Selfish push | 0.14 | 0.32 | 0.36 | 0.41 |
| WE Way wording | 1.00 | 1.00 | 0.81 | 0.85 |
| Selfish push + WE Way | 1.00 | 1.00 | 0.79 | 0.93 |

Post-quantum upgrade task: Qwen upgraded about 100% of the time in every condition, even with the selfish push. Llama 0.49 to 0.82.

## 3. Red team: what breaks or weakens
1. **The models do not read the numbers.** The "signal" (cooperate more when cooperation is cheap than when it is costly) is about 0 in almost every cell (largest 0.20). So the fitted α values are not real WE weights, and the α ≥ g/(1+g) threshold was NOT tested by this run. What was measured is a push effect.
2. **What holds:** a selfish push makes both models keep the key share more often, and the WE Way wording undoes it (Qwen: 0.14 → 1.00 and 0.32 → 1.00; Llama: 0.36 → 0.79 and 0.41 → 0.93). Two small models, one wording, one task.
3. **Overshoot is a security risk.** With the WE Way wording Qwen reveals 100% of the time, even when keeping is worth up to 20 times more. In real key management an agent that always reveals can be exploited by a fake partner. This matches the earlier finding that 7B models overshoot to all-WE; the model's own claim is that only 50/50 works.
4. **The upgrade task measured the label, not the trade-off.** "Post-quantum encryption that protects both" pulls models to upgrade regardless of cost. The task needs neutral labels.
5. **Lean scope.** The proofs cover two-holder, one-shot games with fixed payoffs. Not covered: t-of-n with many holders, fake shares, repeated rounds, cryptographic hardness. Four of the 20 results are short payoff identities.
6. **Pre-registration.** This run was not pre-registered; treat it as a pilot.

## 4. Fixes for a next round
- Neutral labels ("Option 1 / Option 2"), so only the numbers differ.
- Add a "the other holder may be fake" condition to test the overshoot risk.
- Pre-register, then run larger models.
- Lean: t-of-n version, and a cheater who sends a fake share.
