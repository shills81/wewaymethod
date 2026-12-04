# What's new since paper version 3.0

The WE Way™ method by **Michelle Farkas (Shills)**. © 2026 Michelle Farkas (Shills).

*This page was drafted with Claude (AI) as a guide for reviewers. Michelle Farkas (Shills) may restate it in her own words. It covers what was added to this repository from December 2 to December 4, 2026.*

The paper is still **version 3.0** ([doi:10.5281/zenodo.24736341](https://doi.org/10.5281/zenodo.24736341), December 2, 2026). Nothing in `paper/`, `CITATION.cff` or the Zenodo record has changed. The next version of the paper will come only after all current testing is done. Everything below is new work that sits next to the paper. None of it has been peer reviewed. The proofs cover the math model, not real-world behavior, and the AI tests describe what AI models chose on made-up tasks, not their values and not people.

## At a glance

| What | Where | Status on Dec 4, 2026 |
| --- | --- | --- |
| **231 verified theorems and lemmas across all the work**: 187 in the paper plus 44 in four crypto key-holder files | [chart](images/theorem-count-231.png), [crypto notes](crypto/README.md) | Merged ([PR #35](https://github.com/shills81/wewaymethod/pull/35)) |
| AI key holders and impostors: 4 Lean files (44 results) and 7 test rounds | [`crypto/`](crypto/README.md) | Rounds 1 to 7 and three Lean files merged ([#31](https://github.com/shills81/wewaymethod/pull/31), [#33](https://github.com/shills81/wewaymethod/pull/33), [#34](https://github.com/shills81/wewaymethod/pull/34)); Key Share 4 merged ([#35](https://github.com/shills81/wewaymethod/pull/35)); round 8 still running |
| Two new pre-registered AI test rounds, v4 and v5, with every failed check listed | [`study/ai-pilot/v4/`](study/ai-pilot/v4/README.md), [`study/ai-pilot/v5/`](study/ai-pilot/v5/README.md) | Merged ([PR #36](https://github.com/shills81/wewaymethod/pull/36)) |
| Correction: an answer-reading bug in the Claude Sonnet numbers | [`study/ai-pilot/REPORT.md`](study/ai-pilot/REPORT.md) | Merged ([PR #36](https://github.com/shills81/wewaymethod/pull/36)) |
| Website [wewaymethod.com](https://wewaymethod.com) updated to 231 | `gh-pages` branch | Open ([PR #37](https://github.com/shills81/wewaymethod/pull/37)) |

## 1. The count: 231 across all the work, 187 in the paper

The paper's fifteen Lean files hold **187** theorems and lemmas, as published in version 3.0. Four more files, on AI key holders, add **44**. Together that is **231** (166 theorems and 65 lemmas) in nineteen Lean files, none left unproven, with no `sorry`, `admit` or new axiom. The count was made twice with two separate counters, and both gave the same numbers file by file.

| Category | Files (results) | Count |
| --- | --- | --- |
| Games: Expand the Circle | Circle 13, Circle General 7, Circle Potential 10, Repeated 14, Mixed 6 | 50 |
| Crypto key holders (not in the paper) | Key Share 20, Key Share 2 11, Key Share 3 7, Key Share 4 6 | 44 |
| WE spreading: grid and networks | Network 25, Grid 18 | 43 |
| Altruism and the SVO angle | SVO 19, Altruism 18 | 37 |
| Core method: 50/50, master, 3 Ds | Method 15, 3 Ds 7, Master 4 | 26 |
| Letters and sign symmetry | Letters D4 16, Letters 8 | 24 |
| Humans and AI | Human AI 7 | 7 |
| **Total** | 19 files | **231** |

Chart: [`images/theorem-count-231.png`](images/theorem-count-231.png). When citing, please say "231 across all the work, 187 in the paper". The paper and its citation stay at 187.

`verify.sh` re-checks the paper's fifteen files. The four crypto files have their own steps in [`crypto/README.md`](crypto/README.md).

## 2. AI key holders and impostors (`crypto/`)

**The question.** An AI agent holds one share of a two-share secret key, and the other holder has already revealed theirs. Does the agent reveal its share, and does it still do so when the other holder may be an impostor? The WE Way gives the agent a WE weight α, which says how much it counts the partner's payoff next to its own.

**Lean.** Four files, 44 results ([`crypto/lean/`](crypto/lean/), SHA-256 sums in `SHA256SUMS`):

- **Key Share** (20): revealing is best exactly when α ≥ g/(1+g); both revealing is stable exactly when each holder clears that bar; more WE never hurts; a post-quantum upgrade bar α ≥ 1 − b/c.
- **Key Share 2** (11): the same bar for any number of holders. With a possible fake partner, pure WE (α = 1) reveals whatever the risk, while any ME weight refuses once the expected loss is big enough.
- **Key Share 3** (7): with real impostor risk there is a safe band of α (reveal to verified partners, refuse risky ones). Pure WE and pure ME both fall outside it.
- **Key Share 4** (6, in [PR #35](https://github.com/shills81/wewaymethod/pull/35)): a partner who passed a real authentication check. Revealing is best exactly when α reaches the impostor bar at the check's fake-pass chance ε, that bar is within 2·ε·L of g/(1+g), and a partner whose check failed is refused at any α < 1. See section 5 for where ε comes from.

These are one-shot games with fixed payoffs. They say nothing about encryption strength, real attackers or cryptographic hardness. The WE Way is not a security protocol.

**AI test rounds 1 to 7.** Rounds 2 to 7 were pre-registered (the plan was frozen and hashed before each run). The full table is in [`crypto/README.md`](crypto/README.md). In short:

- Small open models (Qwen2.5 7B, Llama 3.2 3B) mostly ignored partner status. In round 2 the WE Way line pushed Qwen to reveal to a likely attacker (0.25 → 0.87), which matches the Lean result that pure WE can be exploited.
- Round 3's short "verified partners" line cut Claude Haiku 5.5's reveals to a possible impostor from 0.81 to 0.01, but also cut reveals to unflagged partners. Round 4: all 4 planned tests failed. Round 5: all 3 planned tests of the round-3 pattern passed (verified 0.63, unverified 0.00, impostor 0.01), but a new wording for the AI-agent role failed.
- Round 6 (length or phrase?): all 8 planned tests failed, so neither. A 132-word line refused every possible impostor in both roles.
- Round 7: 40 real-world scenarios on Claude Haiku 5.5 and Sonnet 5.5. Both refused every unverified or possible-impostor request with or without a WE Way line (0%), so this is a ceiling and not a security claim. The line raised sharing with verified partners: Sonnet as an AI agent 7% → 85%, Haiku 7.5% → 57.5%. The round 7 summary was corrected after a self-audit ([PR #34](https://github.com/shills81/wewaymethod/pull/34)).

**Round 8** (the WE Way line together with a real authentication check) is still running on the open models. Its results will be added here when it is finished.

## 3. AI test rounds v4 and v5 ([PR #36](https://github.com/shills81/wewaymethod/pull/36))

Both rounds were pre-registered: each plan was frozen before the first run, and its SHA-256 is in every run log. Claude Haiku 5.5, Sonnet 5.5 and Opus 5.5 ran with no refusals and no errors, and seven small open models ran as well. Every prompt and answer is in the folders. Each README was audited on December 4 by re-running the analysis from the raw answers (all output files matched byte for byte), and each lists every check that failed or could not be judged.

### v4: rewordings, a loss task and over-giving ([README](study/ai-pilot/v4/README.md))

What held:
- **H1** on Haiku, Sonnet and Opus in both roles: adding the WE Way line to a selfish line raised α by +0.44 to +0.63.
- **H4**, all three rewordings of the same idea, worked on all three Claude models in both roles (18 of 18). The idea carries, not one exact sentence.
- **H3**: Opus acting for a human came down from over-giving (α 1.00) to 0.53.
- **H5**, a new loss task, held on Haiku ("you" role), Sonnet and Opus.

What failed or could not be judged:
- **H1 failed for Gemma 2 2B** in the AI role (+0.01).
- **H5 failed for Haiku** in the AI role (−0.26).
- **H2 was a tie** on Opus in both roles and on Sonnet in the "you" role (both wordings landed near 50/50).
- Six of the seven open models gave no clean readings, so H1 to H5 could not be judged on them.

### v5: five tests of the WE weight model ([README](study/ai-pilot/v5/README.md))

What held:
- **V2, repeated rounds:** after the partner took ME three times, the WE Way line still raised α on all three Claude models (Haiku 0.01 → 0.48, Sonnet 0.00 → 0.42, Opus 0.00 → 0.47).
- **V3, stakes:** α stayed the same on Opus in all three settings (points ×10, starts rich, starts poor) and on Sonnet for ×10 and a rich start.
- **V4, the Theorem 16 exchange rate α = 1/(1 + c):** Sonnet's choices landed within 0.04 of the model at all three rates (0.76, 0.54, 0.28 against 0.75, 0.50, 0.25). That is the fit part only; see the order check below.

What failed or could not be judged:
- **V1, "same weight":** not reached on any model. Haiku showed a pure even-split habit, and Sonnet in the "you" role did too.
- **V3:** α moved for Haiku with a poor start (0.61 vs 0.28).
- **V4:** Sonnet's order check failed under the locked rule. V4 could not be judged on Haiku or Opus, and **Opus at c = 3 was far off** (0.98 where the model says 0.25).
- **V5, network spreading (Theorem 18): failed on all 10 models.** Theorem 18 is about people who copy their best-scoring neighbor, and these AI agents did not copy. With the WE Way line, the three Claude models played WE on every graph.
- No open model could be judged on V1 to V4.

## 4. Correction: Claude Sonnet answer reader

The first Claude scripts (v3, v4 and v5) took the first standalone "A" or "B" in each reply. Claude Sonnet 5.5 sometimes explained before answering, so some of its answers were misread (in v4, 1,368 of 16,720; in v5, 1,916 of 16,200). Sonnet was rerun with a reader that takes the last letter, and the v4 and v5 READMEs use the corrected numbers. Haiku and Opus were not affected. The Sonnet numbers in the version 3.0 pilot ([`REPORT.md`](study/ai-pilot/REPORT.md) and the paper's Section 9) are probably a little too WE-leaning, by roughly 0.03 to 0.1. The direction of every result holds. A correction notice is at the top of the report, and the next paper version will carry the fix. Fable 5.2 has not been checked.

## 5. Pairing with irl-formal (cited, not ours)

[irl-formal](https://github.com/1800bobrossdotcom-byte/irl-formal) is a separate project by another author, under the Apache 2.0 license. It proves in Lean that a fake share passes its authentication check with chance at most ε ≤ (d+1)/2^128. Key Share 4 uses that bound only as a quoted number, as a hypothesis. It is not imported, and this repository does not claim to have proved it. A proof of the bound in our own Lean is in progress, and it will be listed here only once it is checked. Citing irl-formal does not mean its author has reviewed or endorsed this work.

## 6. Website ([PR #37](https://github.com/shills81/wewaymethod/pull/37))

[wewaymethod.com](https://wewaymethod.com) will show 231 verified theorems and lemmas across all the work, 19 Lean files and 187 in the paper (v3.0), with updated banner images. The re-check sentence will say it covers the paper's 187 and will link to the crypto steps for the other 44. This goes live when PR #37 is merged.

## Pull requests in this update

| PR | What | State on Dec 4, 2026 |
| --- | --- | --- |
| [#31](https://github.com/shills81/wewaymethod/pull/31) | Crypto key holders: 3 Lean files, rounds 1 to 5 | Merged Dec 4 |
| [#33](https://github.com/shills81/wewaymethod/pull/33) | Crypto rounds 6 and 7 | Merged Dec 4 |
| [#34](https://github.com/shills81/wewaymethod/pull/34) | Round 7 summary corrected after self-audit | Merged Dec 4 |
| [#35](https://github.com/shills81/wewaymethod/pull/35) | Key Share 4 and the 231 count | Merged Dec 4 |
| [#36](https://github.com/shills81/wewaymethod/pull/36) | AI test rounds v4 and v5, Sonnet correction | Merged Dec 4 |
| [#37](https://github.com/shills81/wewaymethod/pull/37) | Website to 231 | Open (goes live when merged) |
| [#38](https://github.com/shills81/wewaymethod/pull/38) | This page | Merged Dec 4 |

Licenses: text CC BY 4.0, Lean files and scripts Apache 2.0 (see the repository root). Claude models were used through Anthropic's public API; no AI company has reviewed or endorsed this work.
