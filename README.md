<p align="center">
  <img src="images/sign-as-drawn.png" alt="The sign of The WE Way math, hand-drawn by Michelle Farkas (Shills)" width="360">
</p>

<p align="center"><em>The sign of The WE Way™ math, drawn by hand by Michelle Farkas (Shills), 11/29/2026: a mirrored sigma (like a 3) and a Σ back to back, with one bar between them. Small version on the left, large on the right.</em></p>

# The WEWay Method as mathematics

[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.24953344.svg)](https://doi.org/10.5281/zenodo.24953344)

**The WEWay Method is the original work of Michelle Farkas (Shills).** She built it through practice from 2018 to 2022, presented its earlier form, the 3 D's of digital, in public in 2023, and has taught it since as The WE Way™.

This repository turns the method into precise mathematics and checks every proof by machine in [Lean 4](https://lean-lang.org/) with [Mathlib](https://github.com/leanprover-community/mathlib4).

> **Status: paper version 4.0 (December 7, 2026).** The [paper](paper/The-WEWay-Method-a-formal-model-of-ME-and-WE.md) ([PDF](paper/The-WEWay-Method-v4.0.pdf), [charts](paper/appendix-c/README.md)) by Michelle Farkas (Shills) has **274 theorems and lemmas** verified in Lean across twenty-one files, none unproven and no `sorry`: 187 in the core model (Sections 2 to 8, fifteen files) and 87 in Section 10, on AI agents that hold shares of a secret key and organizations upgrading their encryption together (six [crypto files](crypto/README.md)) ([chart](images/theorem-count-274.png)). New in version 4.0: Section 10 and eleven rounds of AI key-holder tests (Sections 10 and 11), two pre-registered rounds on how AI models weigh ME and WE with every failed check listed (Appendix B), a correction to the Claude Sonnet numbers of version 3.0, and the 3 D's of digital diagram. Answered in earlier versions: [mixed WE weights](https://github.com/shills81/wewaymethod/issues/3), [Offer before Ask over many rounds](https://github.com/shills81/wewaymethod/issues/4), which symmetric games [Expand the Circle always helps](https://github.com/shills81/wewaymethod/issues/2), and first answers to the two open problems (Theorem 17, potential games; Theorem 18, a [network](https://github.com/shills81/wewaymethod/issues/5)), which stay open in general. The AI tests are data, not theorems: α there describes choices on made-up tasks, not a model's values, and nothing here changes how strong any encryption is. The paper has not been peer reviewed, and the proofs cover the model, not real-world behavior. The [real-world study](https://github.com/shills81/wewaymethod/issues/6) is being planned. See all [open issues](https://github.com/shills81/wewaymethod/issues).
>
> **Cite it:** archived on Zenodo: version 4.0 is [doi:10.5281/zenodo.24953344](https://doi.org/10.5281/zenodo.24953344) (version 3.0: [doi:10.5281/zenodo.24736341](https://doi.org/10.5281/zenodo.24736341); version 1.2: [doi:10.5281/zenodo.24699768](https://doi.org/10.5281/zenodo.24699768); version 1.1: [doi:10.5281/zenodo.24699079](https://doi.org/10.5281/zenodo.24699079); version 1.0: [doi:10.5281/zenodo.24693070](https://doi.org/10.5281/zenodo.24693070)). Version 4.0 is also on SSRN: [ssrn.com/abstract=7798002](https://ssrn.com/abstract=7798002) ([doi:10.2139/ssrn.7798002](https://doi.org/10.2139/ssrn.7798002)). GitHub's "Cite this repository" button gives the full citation.
>
> **What changed since version 3.0:** see **[What's new](UPDATES.md)** for the dated release notes.

## Check it yourself

Don't take our word for it. Lean checks every proof, and you can run that check on your own machine. Install [git](https://git-scm.com/) and [elan](https://github.com/leanprover/elan) (the Lean installer), then:

```sh
git clone https://github.com/shills81/wewaymethod.git
cd wewaymethod
./verify.sh          # on Windows PowerShell: .\verify.ps1
```

The script downloads formal-conjectures at a fixed version and the prebuilt Mathlib cache (a few GB), builds all twenty-two files (the twenty-one behind the 274, and the newer `WEWaySigning.lean`) and a [worked case](checks/WEWayWitness.lean) for each main theorem, and checks that none contains `sorry`. It ends with "All 22 WEWay Method files and the witnesses built with no errors and no sorry", or with the exact error Lean found.

On Linux, `checks/run.sh` then audits which axioms every result rests on and compares every statement with its recorded fingerprint. GitHub runs both scripts on every change to the proofs ([results](https://github.com/shills81/wewaymethod/actions/workflows/lean.yml)). **[SOUNDNESS.md](SOUNDNESS.md)** says what is proved, what is tested, what is only argued and what you have to trust.

**Then try to break it.** Look for a statement that says less than the paper claims, a hidden assumption, or a model choice you disagree with. Every open question has an issue labelled [help wanted](https://github.com/shills81/wewaymethod/labels/help%20wanted), and [CONTRIBUTING.md](CONTRIBUTING.md) explains how to help.

## Offer first

Everything here is free for you to **read, check and build on**:

- **Read** the paper, [*The WEWay Method: a formal model of ME and WE*](paper/The-WEWay-Method-a-formal-model-of-ME-and-WE.md).
- **Check** every result yourself. The Lean files in [`lean/`](lean/) compile on your own machine in a few minutes (steps below), and Lean will tell you if any proof is wrong.
- **Build on** it. Use the definitions, extend the theorems, attack the open problems, or test the predictions with real people.

## Then the ask

- Credit **Michelle Farkas (Shills)** when you use or build on this work.
- If you find a mistake, open an issue. A refuted claim is a result too.
- Prove one of the open problems, extend the model, or run the real-world study (Section 9 of the paper). See [CONTRIBUTING.md](CONTRIBUTING.md).

## The idea in one line

Each person carries a **WE weight** α between 0 and 1 and weighs their own good (ME) by 1 − α and everyone else's good (WE) by α:

```
W = (1 − α) · ME + α · WE
```

"WE > ME"™ means α is at least 1/2.

## The main result: only the 50/50 split works

**Theorem 6 (`only_fifty_fifty`).** α = 1/2 is the one and only WE weight at which a person's choice always gives the best result for the pair. Lean toward ME and there is a situation where grabbing shrinks the total. Lean toward WE and there is a situation where over-giving shrinks the total. Too much ME or too much WE both break it.

Around it:

| Result | Lean name | File |
| --- | --- | --- |
| Only the 50/50 split works (Theorem 6) | `only_fifty_fifty` | `WEWayMethod.lean` |
| ME is WE upside down | `me_is_we_upside_down` | `WEWayMethod.lean` |
| 1/2 is the unique balance point | `balance_point_unique` | `WEWayMethod.lean` |
| Cooperation is stable iff α ≥ (T − R)/(T − S) (Theorem 1) | `pd_cooperation_stable_iff` | `WEWayMethod.lean` |
| α ≥ 1/2 suffices for cooperation | `pd_cooperation_stable_of_half` | `WEWayMethod.lean` |
| Equal standing: everyone wants what the group wants | `equal_standing_is_average`, `welfare_max_is_stable` | `WEWayMethod.lean` |
| Shared pot: all contribute iff α ≥ 1 − r/n | `shared_pot_threshold` | `WEWayMethod.lean` |
| Offer before Ask (Theorem 3) | `offer_before_ask` | `WEWayMethod.lean` |
| When you achieve WE, the ME converts (Theorem 4) | `one_way_door` | `WEWayMethod.lean` |
| The WE Way™ works even with ME intentions (Theorem 5) | `we_way_works_for_me` | `WEWayMethod.lean` |
| Naive "Expand the Circle" is false (two counterexamples) | `expand_circle_naive_false`, `expand_circle_symmetric_false` | `WEWayMethod.lean` |
| One master threshold behind Theorems 1, 5 and the shared pot | `weway_threshold` + 3 corollaries | `WEWayMaster.lean` |
| Listening: research closes the gap (Theorem 7) | `research_closes_the_gap` | `WEWay3Ds.lean` |
| The 50/50 split alone can fail without listening | `guessing_can_fail` | `WEWay3Ds.lean` |
| The WEWay loop drives the loss to zero (Theorem 8) | `weway_loop` | `WEWay3Ds.lean` |
| Early listening saves | `early_listening_saves` | `WEWay3Ds.lean` |
| Energy Always Finds Its People™: exactly n people spread WE to an n × n grid (Theorem 9) | `energy_finds_its_people_grid` | `WEWayGrid.lean` |
| ME and WE are the same letters, mirrored | `me_upside_down_is_we`, `we_upside_down_is_me` | `WEWayLetters.lean` |
| All the letters fit: E on E and W on M, so flipping sends ME onto WE letter by letter | `me_lands_on_we`, `flip_M_is_W`, `flip_E_is_E` | `WEWayLettersD4.lean` |
| Σ turned a quarter turn is W, the other way M; Σ mirrored is the mirrored sigma | `sigma_quarter_turn_is_W`, `sigma_three_quarter_turn_is_M`, `sigma_mirror_is_mirrored_sigma` | `WEWayLettersD4.lean` |
| Expand the Circle in symmetric games: fails in exactly one family (Theorem 10) | `expand_circle_symmetric_iff` | `WEWayCircle.lean` |
| Mixed weights: both people must be at 50/50; an average of 1/2 is not enough (Theorem 11) | `only_fifty_fifty_mixed`, `average_is_not_enough` | `WEWayMixed.lean` |
| Shared pot with mixed weights: every person must clear 1 − r/n (Theorem 12) | `pot_gain_mixed`, `shared_pot_mixed_threshold` | `WEWayMixed.lean` |
| Offer before Ask over many rounds: the exact patience threshold in δ and α (Theorem 13) | `offer_before_ask_repeated`, `more_we_less_patience` | `WEWayRepeated.lean` |
| WE is α: the WE weight is the altruism weight, with the same stable outcomes in every game; you cannot be an altruist without WE (Theorem 14) | `same_stable`, `no_altruism_without_we`, `fifty_fifty_is_full_altruism` | `WEWayAltruism.lean` |
| Measuring WE: a WE weight α is the SVO angle with slope α/(1 − α), and 50/50 is exactly the 45° line (Theorem 15) | `ring_choice_slope`, `angle_half`, `slope_one_iff` | `WEWaySVO.lean` |
| Humans and AI: at exchange rate c the balance point is α = 1/(1 + c); two-sided listening; calibrated trust (Theorem 16) | `exchange_rate_balance`, `two_sided_listening`, `calibrated_trust` | `WEWayHumanAI.lean` |
| Expand the Circle when payoffs differ: in every two-person potential game a stable outcome exists and raising α toward 1/2 never lowers the group total of the potential-maximizing outcome (Theorem 17) | `we_game_is_potential`, `expand_circle_potential`, `potential_2x2_iff` | `WEWayCirclePotential.lean` |
| WE on networks: WE needs b·(k − 2) > c·k to win a neighbor, never spreads on lines or rings, loses the complete graph, takes over a star when b·(m − 1) > c·k, and loses the hub below that bar if a neighbor is ME (Theorem 18) | `we_wins_neighbor_needs`, `low_degree_no_spread`, `me_takes_over_complete`, `star_takeover` | `WEWayNetwork.lean` |
| Turn ME into WE™, one way only: as WE grows, each choice converts at most once, from the ME choice to the WE choice | `we_choice_sticks`, `stable_on_interval` | `WEWayCircleGeneral.lean` |
| E turned a quarter turn is the square W, the other way the square M | `E_quarter_turn_is_square_W`, `E_three_quarter_turn_is_square_M` | `WEWayLettersD4.lean` |
| Honest limits: which letters fit depends on the handwriting | `E_never_block_W`, `sigma_never_E`, `sigma_never_square_W` | `WEWayLettersD4.lean` |

## What "proved" means here

Every theorem is a statement about a **mathematical model** of the WEWay Method, and every proof is complete and checked by Lean for that model, using only Lean's standard axioms. The theorems do not by themselves show that real people behave as the model says. That needs a real-world study, which is being planned (Section 9 of the paper). The paper has not yet been peer reviewed.

## Repository layout

```
paper/    The paper (Markdown) and the PDF
study/    AI tests: pilot report, pre-registered rounds v4 and v5, every prompt and answer, and the scripts
crypto/   AI key holders, checks and upgrading together: 6 Lean files (87 results), a newer one not in the count, 12 test rounds
docs/     Companion notes: how The WE Way™ framework maps onto the math
lean/     The fifteen Lean 4 files, verified 2026-11-29 to 2026-12-01
checks/   Worked cases for the main theorems, the audit, and the fingerprint of every statement
SOUNDNESS.md            What is proved, tested, argued and trusted
verify.sh, verify.ps1   Re-check all 274 results with one command
checks/qa.py            Looks for slips: counts, links, names, plans, AI-test tables
CONTRIBUTING.md         How to re-check, challenge and extend the work
images/   Hand drawings by Michelle Farkas (Shills): the sign and the notation
```

## Check the proofs by hand

The `verify` scripts above do these steps for you.

The Lean files are written in the style of Google DeepMind's [formal-conjectures](https://github.com/google-deepmind/formal-conjectures) project and import its helpers, so the simplest way to build them is inside a checkout of that project.

1. Install Lean with [elan](https://github.com/leanprover/elan) (one command; see its README).
2. Get formal-conjectures and the prebuilt Mathlib cache:
   ```sh
   git clone https://github.com/google-deepmind/formal-conjectures.git
   cd formal-conjectures
   git checkout 9870f42b191eef34b172f7f9da2e9c5ac23e771a   # December 1, 2026: Lean 4.33.1
   lake exe cache get
   ```
3. Copy the fifteen files from this repo's `lean/` folder into `formal-conjectures/FormalConjectures/Other/`.
4. Build them (WEWayMethod imports WEWayGrid, so let Lake build them together):
   ```sh
   lake build FormalConjectures.Other.WEWayGrid FormalConjectures.Other.WEWayMethod FormalConjectures.Other.WEWayMaster FormalConjectures.Other.WEWay3Ds FormalConjectures.Other.WEWayLetters FormalConjectures.Other.WEWayLettersD4 FormalConjectures.Other.WEWayCircle FormalConjectures.Other.WEWayMixed FormalConjectures.Other.WEWayRepeated FormalConjectures.Other.WEWayCircleGeneral FormalConjectures.Other.WEWayAltruism FormalConjectures.Other.WEWaySVO FormalConjectures.Other.WEWayHumanAI FormalConjectures.Other.WEWayCirclePotential FormalConjectures.Other.WEWayNetwork
   ```
   A successful build with no errors means every proof in these fifteen files checked; `verify.sh` also builds the seven files in `crypto/lean/`. None of the files contains `sorry`. To see which axioms a theorem uses, add a line such as `#print axioms WEWay.only_fifty_fifty` at the end of a file and build again.

On Windows, use the same commands in PowerShell. The Mathlib cache needs a few GB of disk.

## Notation

<p align="center"><img src="images/stack-as-drawn.png" alt="WE over Σ over ME, hand-drawn by Michelle Farkas (Shills)" width="160"></p>

<p align="center"><em>WE over Σ over ME, drawn by hand by Michelle Farkas (Shills), 11/29/2026.</em></p>

<p align="center"><img src="images/notation-as-drawn.png" alt="ME over WE turning into Σ, hand-drawn by Michelle Farkas (Shills)" width="420"> <img src="images/me-we-sigma-as-drawn.png" alt="The letters of ME and WE turned in, two halves mirrored across one vertical bar, hand-drawn by Michelle Farkas (Shills)" width="300"></p>

<p align="center"><em>Left: ME over WE, with the letters turning into Σ and the WE over Σ over ME stack. Right: the letters of ME and WE turned in, two halves mirrored across one vertical bar. Both drawn by hand by Michelle Farkas (Shills), 11/29/2026.</em></p>

Michelle Farkas (Shills) writes the method's sum as WE over Σ over ME: the sum from ME up to WE. Turn the M of ME and the W of WE on their sides and each becomes a Σ. The sign at the top of this page is a mirrored sigma and a Σ back to back with one bar between them: ME's sum and WE's sum on either side of the 50/50 line. These are notation and symbols for the method; the proofs are the theorems.

## License

© 2026 Michelle Farkas (Shills). The licenses below keep this copyright notice in place: anyone who shares or builds on this work must credit Michelle Farkas (Shills).

- Paper, docs and drawings: [Creative Commons Attribution 4.0 International (CC BY 4.0)](LICENSE-CC-BY-4.0.txt). Credit: Michelle Farkas (Shills).
- Lean code: [Apache License 2.0](LICENSE-APACHE-2.0.txt), the same license as formal-conjectures.

Neither license grants any right to the marks below. See [TRADEMARKS.md](TRADEMARKS.md).

## Marks

"WE > ME"™, "The WE Way"™, "What's in it for WE?"™, "Turn ME into WE"™, "WE before ME"™, Energy Always Finds Its People™ and WE Reset™ are marks of Michelle Farkas (Shills). Planned home: WE Way Labs.

## Cite

See [CITATION.cff](CITATION.cff), or:

> Michelle Farkas (Shills). *The WEWay Method: a formal model of ME and WE.* 2026. https://github.com/shills81/wewaymethod
>
> Also on SSRN: https://ssrn.com/abstract=7798002 (doi:10.2139/ssrn.7798002). Author page: https://ssrn.com/author=14215768
