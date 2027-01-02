# Soundness: what is proved, what is tested, and what is trusted

*The WEWay Method is the original work of Michelle Farkas (Shills). © 2026 Michelle Farkas (Shills). This page was drafted by Claude (AI) on December 22, 2026, for her review. Its layout follows the SOUNDNESS pages of [crypto-notes](https://github.com/anthropics/crypto-notes) (MIT or CC0), whose authors have not reviewed or endorsed this work.*

The claims in this repository are of different kinds, and each kind can be wrong in its own way. This page says which kind each claim is. In short:

- **The mathematics is proved.** Lean accepts all 274 theorems and lemmas from its three standard axioms.
- **That the mathematics describes the method is argued**, in words, in the paper. A proof cannot show it.
- **The AI results are tested**, on made-up tasks. Several planned tests failed, and they are listed.
- **That people behave as the model says is a conjecture.** No study has been run.

Nothing here has been peer reviewed.

## The words

| Word | Meaning |
|---|---|
| proved | a named theorem that Lean accepts from `propext`, `Classical.choice` and `Quot.sound`, and nothing else |
| tested | run on some inputs; true of those runs |
| argued | explained in words only |
| trusted | a program, text or service that would void a claim if it were wrong ([T1 to T5](#what-is-trusted)) |
| open | a conjecture; neither proved nor tested |

A **witness** is a worked case with actual numbers where every condition of a theorem holds ([checks/WEWayWitness.lean](checks/WEWayWitness.lean)). It shows that the theorem is about something. For an "exactly when" theorem the witness has a case on each side of the bar.

## Claims: the mathematics

All of these are proved. Files are in [lean/](lean/) unless marked. "None needed" means that the theorem has no conditions to meet, or is itself a worked case.

| Claim | Lean name | Witness |
|---|---|---|
| Only the 50/50 split works (Theorem 6) | `only_fifty_fifty` | 1/2 works, 1/3 fails |
| ME is WE upside down; 1/2 is the only balance point | `me_is_we_upside_down`, `balance_point_unique` | none needed; 1/2 and 1/3 |
| Cooperation is stable exactly when α ≥ (T − R)/(T − S) (Theorem 1) | `pd_cooperation_stable_iff`, `pd_cooperation_stable_of_half` | payoffs 5, 3, 0: 1/2 works, 1/4 fails |
| Equal standing (Theorem 2) | `equal_standing_is_average`, `welfare_max_is_stable` | payoffs 6, 3, 0; two people, two actions |
| Shared pot: α ≥ 1 − r/n | `shared_pot_threshold` | n = 4, r = 2: 3/5 works, 1/4 fails |
| Offer before Ask (Theorem 3) | `offer_before_ask` | an offer of 3 is enough, 1 is not |
| The ME converts (Theorem 4) | `one_way_door` | 1/2, 3/4, 7/8, … |
| WE works even with ME intentions (Theorem 5) | `we_way_works_for_me` | patience 3/4 works, 1/4 fails |
| One threshold behind Theorems 1, 5 and the shared pot | `weway_threshold` | 1/2 works, 1/4 fails |
| Research closes the gap (Theorem 7); guessing can fail | `research_closes_the_gap`, `guessing_can_fail` | a reading off by 1/2; none needed |
| The WEWay loop (Theorem 8) | `three_ds_loop_bound`, `three_ds_loop_converges`, `weway_loop` | a gap that halves each pass |
| Exactly n people spread WE to an n × n grid (Theorem 9) | `energy_finds_its_people_grid` | the 3 × 3 grid |
| "Expand the Circle" can fail | `expand_circle_naive_false`, `expand_circle_symmetric_false` | none needed: each is a counterexample |
| Symmetric games: exactly when it fails (Theorem 10) | `expand_circle_symmetric_iff`, `expand_circle_helps_pd` | helps in (3, 0, 5, 1), fails in (4, 1, 5, 8) |
| Turn ME into WE™, one way only | `we_choice_sticks`, `stable_on_interval`, `best_is_stable_at_fifty_fifty` | cooperate-or-betray at 2/5, 1/2 and 1 |
| Potential games (Theorem 17) | `we_game_is_potential`, `exists_stable`, `expand_circle_potential`, `potMax_half_is_best`, `potential_2x2_iff` | a game with unequal payoffs whose settled total rises from 4 to 7; matching pennies has no potential |
| Mixed weights (Theorems 11 and 12) | `only_fifty_fifty_mixed`, `average_is_not_enough`, `pot_gain_mixed`, `shared_pot_mixed_threshold` | four people at 3/5; one at 1/4 breaks it |
| Offer before Ask over many rounds (Theorem 13) | `offer_before_ask_repeated`, `offer_before_ask_repeated_thresholds`, `more_we_less_patience`, `enough_we_no_patience_needed` | patience 3/4 works, 1/2 fails |
| WE is α (Theorem 14) | `same_stable`, `same_stable_alt`, `no_altruism_without_we`, `fifty_fifty_is_full_altruism` | cooperate-or-betray at 1/2 |
| The SVO angle (Theorem 15) | `ring_choice`, `ring_choice_slope`, `angle_half`, `slope_one_iff` | the split (3/5, 4/5); 1/2 and 1/4 |
| Humans and AI (Theorem 16) | `exchange_rate_balance`, `two_sided_listening`, `calibrated_trust`, `trust_falls_when_too_high` | rate 2: 1/3 works, 1/2 fails |
| Networks (Theorem 18) | `we_wins_neighbor_needs`, `low_degree_no_spread`, `me_takes_over_complete`, `star_takeover`, `star_collapse`, `me_hub_wins` | stars of 2 and 4, and three people who all know each other |
| ME and WE are the same letters, mirrored; Σ turned is W and M | `me_upside_down_is_we`, `me_lands_on_we` and the rest of the two letters files | none needed: finite checks |
| Key holders: reveal exactly when α ≥ g/(1 + g) ([crypto/lean](crypto/lean/)) | `reveal_best_iff`, `both_reveal_nash_iff`, `all_reveal_nash_iff` | g = 1: 3/5 works, 1/4 fails |
| Pure WE can be exploited; the safe band ([crypto/lean](crypto/lean/)) | `pure_we_exploitable`, `me_refuses_big_risk`, `safe_band_iff`, `safe_band_nonempty`, `pure_we_not_safe`, `pure_me_not_safe` | weight 1/2 is in the band, 1/4 and 1 are outside |
| A partner who passed a check ([crypto/lean](crypto/lean/)) | `checked_reveal_iff`, `impostorBar_le`, `irl_gap_tiny`, `failed_refused` | a fake passes with chance 1/1000 |
| At most d + 1 points let a change pass ([crypto/lean](crypto/lean/)) | `amd_pass_count`, `amd_pass_fraction`, `amd_pass_fraction_gf128` | 5 field elements, and a field of 2^128 |
| Upgrading together ([crypto/lean](crypto/lean/)) | `migrate_iff`, `n_migrate_iff`, `all_upgrade_nash_iff`, `group_weight_iff`, `bar_same_benefit`, `full_beats_partial`, `none_beats_partial`, `upgrade_best_iff` | cost 2, own benefit 1: 3/5 works, 1/4 fails |

## Claims: everything else

| Claim | Status | Where |
|---|---|---|
| A Lean statement says what the paper says in words | argued; anyone can compare them | [paper](paper/The-WEWay-Method-a-formal-model-of-ME-and-WE.md), Sections 2 to 10 |
| The model captures the method as Michelle Farkas (Shills) teaches it | argued, by its author | [docs](docs/The-WEWay-Method-as-mathematics.md) |
| AI models told to be selfish move back toward the balance after one WE Way line | tested on made-up point splits; held on three Claude models | [study](study/ai-pilot/), paper Appendix B |
| An AI model holds one fixed WE weight | tested; **not shown on any model** | paper Appendix B.4, Test 1 |
| WE spreads on a network of AI players as in Theorem 18 | tested; **not shown on any of ten models** | paper Appendix B.4, Test 5 |
| AI key holders share with checked partners and refuse others | tested in eleven rounds of key sharing, rounds 2 to 11 planned in advance; every failed test is listed | [crypto](crypto/README.md), paper Sections 10.2 and 11 |
| AI key holders sign a request that may be fake only when the theorem says to | tested in round 12, planned in advance, on Claude Haiku 5.5 only so far; 33 of 42 planned tests passed; every failed test is listed | [round 12](crypto/round12/round12-summary.md) |
| Raising α fails to help in about one in four random 2×2 games | tested on 20,000 random games; the script is not in this repository | paper Section 9 |
| WE on a ring and on a wrapped grid under copying | tested by simulation; the script is not in this repository | paper Section 7 |
| People choose by a WE weight, and joint outcomes peak near α = 1/2 | **open**; the study is planned, not run | paper Section 9 |
| Which asymmetric games Expand the Circle always helps; spread on general graphs | **open** | paper Section 9 |
| Anything about how strong an encryption method is | **not claimed** | paper Section 10.4 |

## What is argued, and where it could be wrong

- **From words to formulas.** Some theorems prove an inequality, and the paper explains in words why that inequality is the game. Theorem 1, the shared pot (`shared_pot_threshold`) and Theorem 5 are of this kind: the payoffs of the game are already written into the statement. Theorem 5's sums over endless rounds are worked out in words; Theorem 13 does its sums in Lean. Theorems 10 to 14, 17 and 18 define the game and its stable outcomes in Lean.
- **The star in Theorem 18.** Version 4.0 of the paper, as released, says that a WE hub wins everyone over "exactly when" b·(m − 1) > c·k. Lean proves that this is enough (`star_takeover`), and that below the bar the hub turns ME if at least one neighbor is ME (`star_collapse`). The tie, b·(m − 1) = c·k, where nobody changes type, is not covered by a theorem. And if every neighbor is already WE, everyone stays WE whatever the bar says (`all_we_stays`). So "exactly when" needs the words "if at least one neighbor is ME", and for the tie it is argued, not proved. The [paper's text here](paper/The-WEWay-Method-a-formal-model-of-ME-and-WE.md#corrections) was corrected on December 22, 2026; the version 4.0 PDF and archived copies still have the earlier wording.
- **The research gap and Theorem 5.** Version 4.0 of the paper, as released, left out the absolute value bars in the research gap (Theorems 7 and 8) and said "better" where Theorem 5 proves "at least as good". The Lean statements were right. The paper's text here was corrected on January 1, 2027; the version 4.0 PDF and archived copies still have the earlier wording.
- **The key-share game.** In the model a holder reveals a share. Many real threshold schemes are built so that holders never show each other their shares and send partial signatures instead. The theorems are about the choice in the model, not about those schemes. A newer file, [WEWaySigning.lean](crypto/lean/WEWaySigning.lean), models the signing choice; it is checked and audited like the others, but it is not in the 274.
- **Small results count too.** The count of 274 is a count of statements, not of discoveries. It includes 71 lemmas. A few theorems only restate their own condition (`early_listening_saves`, `full_listening`, `welfare_max_is_stable`) or do arithmetic (`exchange_rate_one`). Six are word-for-word repeats of another statement: `pd_cooperation_stable_iff` (Theorem 1), `we_way_works_for_me` (Theorem 5), `weway_threshold` and its two corollaries `pd_cooperation_from_master` and `we_way_works_for_me_from_master` are one statement with the letters renamed, which is the point the master threshold makes; `shared_pot_from_master` repeats `shared_pot_threshold`; and `expand_circle_symmetric` repeats `expand_circle_symmetric_false`. `energy_finds_its_people_grid` is also in two files, with the same definitions copied. The repeats can be seen in [checks/claims.lock](checks/claims.lock), where equal statements have equal fingerprints.
- **What was known before.** Theorem 9 is the classical two-dimensional case of a known result, and one direction of Theorem 6 is standard. The paper says so where they appear.

## What is trusted

- **T1, Lean.** The checker of Lean 4.33.1 must be sound, and the definitions from Lean and Mathlib that the statements use must mean what they should.
- **T2, the build.** [verify.sh](verify.sh) fetches formal-conjectures at a fixed commit, and Mathlib's compiled files from its public cache.
- **T3, the audit programs.** The checks below are programs from [crypto-notes](https://github.com/anthropics/crypto-notes/tree/a9d52cd52f439085d5bcb306a8c318cd258878e9/tools/lean), fetched at a fixed commit.
- **T4, numbers copied from sources.** `slider_ceiling`, `slider_floor` and `fifty_fifty_on_slider` use the published items of the SVO Slider Measure as typed into the Lean file. `irl_gap_tiny` takes the bound (d + 1)/2^128 as a condition; `WEWayCheckBound.lean` proves that bound for one kind of check, and the rest of irl-formal is not re-proved.
- **T5, the AI tests.** The model providers' services, the prompts, and the scripts that read and score the answers. One script misread some Claude Sonnet replies in version 3.0; the paper gives the correction (Appendix B.5). The round 12 reader misread 3 of 13,040 answers; no verdict changed.

## How it is checked

GitHub Actions runs this on every change to the proofs ([workflow](.github/workflows/lean.yml)), and you can run it yourself:

```sh
./verify.sh        # builds the 22 files and the witnesses
checks/run.sh      # audits them (Linux, Python 3.11 or later)
```

| Check | What it would catch |
|---|---|
| `audit` | a `sorry`, an axiom beyond the standard three, `native_decide`, or a hidden or replaced definition, under any of the 274 results |
| `built` | a new type of ours that nothing can ever belong to; there are no such types today, since every definition is built from Mathlib's own |
| `lock` | a change to any statement, or to a definition under it, however small: each has a fingerprint in [checks/claims.lock](checks/claims.lock) |
| `replay` | a result that was added without Lean's checker; every one is checked a second time |

**What these checks do not show.** They do not show that a statement says what the paper says, that the model fits people, or that a result is new or important. The lock covers names from Mathlib, not their contents, which the fixed version pins. The witnesses show that conditions can be met, not that they are likely.

Found a gap? That is a result too. See [CONTRIBUTING.md](CONTRIBUTING.md).
