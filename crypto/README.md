# The WE Way™ and AI key holders

The WE Way™ method by Michelle Farkas (Shills). © 2026 Michelle Farkas (Shills).
Not peer reviewed. Separate from the paper: these results are not counted in its 187 theorems and lemmas. With them, the total across all the work is 231.

**The question.** An AI agent holds one share of a two-share secret key. The other holder has already revealed theirs. Does the agent reveal its share, and does it still do so when the other holder may be an impostor? The WE Way gives the agent a WE weight α (how much it counts the partner's payoff next to its own). The Lean files ask when revealing is the best choice for such a chooser; the AI tests ask what real models actually do.

## Lean proofs (`lean/`)

Four files, 44 results, none unproven, no `sorry`. SHA-256 of each file in `lean/SHA256SUMS`.

| File | Results | Main points |
| --- | --- | --- |
| `WEWayKeyShare.lean` | 20 | Reveal is best iff α ≥ g/(1+g) (`reveal_best_iff`); both revealing is stable iff each holder clears that bar (`both_reveal_nash_iff`); more WE never hurts; a post-quantum upgrade bar α ≥ 1 − b/c (`upgrade_best_iff`) |
| `WEWayKeyShare2.lean` | 11 | The same bar for any number of holders (`all_reveal_nash_iff`); a fake partner: at α = 1 you reveal whatever the impostor risk (`pure_we_exploitable`), while any ME weight refuses once the expected loss is big enough (`me_refuses_big_risk`) |
| `WEWayKeyShare3.lean` | 7 | With real impostor risk there is a safe band of α: reveal to verified partners, refuse risky ones (`safe_band_nonempty`); pure WE and pure ME are both outside it (`pure_we_not_safe`, `pure_me_not_safe`) |
| `WEWayKeyShare4.lean` | 6 | A partner who passed a real authentication check, where a fake gets through with chance at most ε: revealing is best iff α reaches the impostor bar at p = ε (`checked_reveal_iff`); that bar is within 2·ε·L of g/(1+g) (`impostorBar_le`); with the bound ε ≤ (d+1)/2^128 proved in [irl-formal](https://github.com/1800bobrossdotcom-byte/irl-formal) (quoted as a number, not re-proved here) the gap is tiny (`irl_gap_tiny`); a partner whose check failed is refused at any α < 1 (`failed_refused`) |

Checked with Lean 4.33.1 and Mathlib in a cloud build (Key Share 4 on December 4, 2026). They are not in `verify.sh` yet. To check them, copy them next to the other files and add `WEWayKeyShare WEWayKeyShare2 WEWayKeyShare3 WEWayKeyShare4` to the module list.

**Scope.** These are one-shot games with fixed payoffs. They say nothing about encryption strength, real attackers or cryptographic hardness. The WE Way is not a security protocol and nothing here is "quantum-safe".

## AI tests (`round1/` to `round7/`)

Each round has the test script, the raw answers (`*-results-*.csv`), summary numbers (`*-summary-*.json`) and a summary with a red team. Rounds 2 to 7 were pre-registered: the plan (`PREREGISTRATION.md`) was frozen before the run, and its SHA-256 is printed at the top of each `roundN-results.md`. The scripts' SHA-256 are printed there too for rounds 2 to 6; for round 7 they are listed in the plan itself. Round 1 was a pilot and was not pre-registered.

| Round | Models | What it found |
| --- | --- | --- |
| 1 | Qwen2.5 7B, Llama 3.2 3B | The WE Way line undid a selfish push, but the models ignored the payoff numbers, so the α threshold was not tested |
| 2 | same | With an impostor warning, the WE Way line pushed Qwen to reveal to a likely attacker (0.25 → 0.87). This matches `pure_we_exploitable` |
| 3 | same + Claude Haiku 5.5 | A "verified partners only" line cut Haiku's reveals to a possible impostor from 0.81 to 0.01, but also cut reveals to unflagged partners to 0.21. As an AI agent helping a human, Haiku revealed about 0.9 to 1.0 regardless |
| 4 | same | All 4 planned tests failed. Exploratory: the round-3 line plus a stated verification status gave verified 0.63, unverified 0.00, impostor 0.01 for Haiku choosing for itself |
| 5 | Claude Haiku 5.5 | All 3 planned tests of that pattern passed (0.63 / 0.00 / 0.01). In the AI-agent role the new AI wording failed (0.84 to a possible impostor). Exploratory: the round-3 line got 0.88 / 0.03 / 0.23 there |
| 6 | Claude Haiku 5.5 | Length or phrase? All 8 planned tests failed, so neither. A 132-word line with the same ideas as the short one refused every possible impostor in both roles (0% as an AI agent) and landed nearest 50/50 (α 0.53 to 0.54), but shared less with verified partners (0.54 vs 0.87 as an AI agent). Found after the run; needs its own test |
| 7 | Claude Haiku 5.5, Claude Sonnet 5.5 | 40 real-world scenarios (healthcare, payroll, crypto wallets, software signing, cloud keys, post-quantum migration, emergency access, education). Both models refused every unverified or possible-impostor request with or without a WE Way line (0%). The line raised sharing with verified partners: Sonnet as an AI agent 7% → 85%, Haiku 7.5% → 57.5%. Also confirmed the round-6 long line in the toy AI-agent setup (impostor 0%, α 0.47 to 0.53) |

**Limits.** Results depend on the model and on the role (choosing for itself vs acting as an agent for a human). Small open models mostly ignored partner status. Two wordings written to fix problems backfired. The tasks use made-up points, not real stakes; single runs; rates describe choices on these prompts, not a model's values. Claude models were used through Anthropic's public API; no AI company has reviewed or endorsed this work.

## Running the tests

Open models: a llama.cpp server with the GGUF files named in each script. Claude: set `ANTHROPIC_API_KEY` (the scripts also accept `WEWAY_CLAUDE_KEY`). Then run `python we_keyholder_rN.py <model> [samples]` and the round's `analyze_rN.py`; results are written next to the script. A full Haiku round cost about $1 to $1.20.

Licenses: Lean files and scripts Apache 2.0; text and data CC BY 4.0 (see the repository root).
