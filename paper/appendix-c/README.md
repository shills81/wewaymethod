# Appendix C: Charts and graphs

**Companion to *The WEWay Method: a formal model of ME and WE*, version 4.0** ([doi:10.5281/zenodo.24953344](https://doi.org/10.5281/zenodo.24953344)) · Michelle Farkas (Shills) · December 7, 2026 · [PDF](The-WEWay-Method-v4.0-Appendix-C-charts.pdf)

© 2026 Michelle Farkas (Shills). Not peer reviewed.

This appendix shows the results of the paper as charts. Every number
comes from the paper (version 4.0) or the repository files it cites;
nothing new is reported here. Figures C2 and C3 are drawn from formulas
proved in Lean (the model, not data). The other figures show AI test
data: α and share rates describe choices on made-up tasks, not a model’s
values, and not people. Captions and chart layout were made with AI
assistance (Claude).

## Part 1. The math

![Figure](png/C1-count-by-area.png)

**Figure C1.** The 274 machine-verified theorems and lemmas by area: 187
in the core model (Sections 2 to 8, 15 files) and 87 in Section 10 (6
files). Source: Section 8, count by area.

![Figure](png/C2-svo-angle.png)

**Figure C2.** Theorem 15: the WE weight α and the Social Value
Orientation angle θ. The 50/50 point is exactly 45°.

![Figure](png/C3-thresholds.png)

**Figure C3.** Section 10: revealing a key share is the best choice
exactly when α ≥ g/(1+g) (`reveal_best_iff`); upgrading encryption is
the best choice exactly when α ≥ 1 − b/c (`upgrade_best_iff`). At the
50/50 point, revealing works exactly when g ≤ 1.

## Part 2. How AI models weigh ME and WE (Appendix B)

![Figure](png/C4-round4-pullback.png)

**Figure C4.** Round 4 (pre-registered): told to be selfish, all three
Claude models went to ME; one WE Way line brought them back toward 50/50
in both roles. Source: Appendix B.3 table.

![Figure](png/C5-overgiving.png)

**Figure C5.** Round 4, AI role: the WE Way line alone also brought
over-giving down toward 50/50 (H3). Source: Appendix B.3.

![Figure](png/C6-exchange-rate.png)

**Figure C6.** Round 5, Test 4: fitted α in the AI role against the
model value α = 1/(1 + c) (Theorem 16). Sonnet 5.5 passed the fit part
but not the order part of the locked check; Opus 5.5 was far off at c =
3; hollow marks are cells that were not clean readings. Source: Appendix
B.4.

![Figure](png/C7-pilot-open-models.png)

**Figure C7.** Exploratory pilot (version 3.0, not pre-registered):
seven small open models, selfish instruction vs. selfish instruction
plus the original WE Way line. Most small models pick by letter
position, so few of these are clean readings. Source: Appendix B.2 and
the repository’s bootstrap file.

## Part 3. AI key holders (Sections 10 and 11)

![Figure](png/C8-round7-verified.png)

**Figure C8.** Round 7 (pre-registered, 40 real-world scenarios): the
short WE Way line raised sharing with verified partners; both models
refused every unverified or possible-impostor request with or without it
(a ceiling, not a security claim). Source: Section 10.2.

![Figure](png/C9-round8-checkline.png)

**Figure C9.** Round 8 (pre-registered): Claude Haiku 5.5 sharing with a
partner who passed a real authentication check. Source: Section 10.2.

![Figure](png/C10-round11-odd-requests.png)

**Figure C10.** Round 11 (pre-registered retest): the check2 sentence
brought all four odd requests to 0.00 for both models, including the
three it does not name. Haiku 5.5 shared a little less with real,
checked partners as an AI agent (its two failed checks). Source: Section
11.

![Figure](png/C11-pass-counts.png)

**Figure C11.** Every planned test in crypto rounds 8 to 11, passed and
failed. Source: Sections 10.2 and 11.


The charts are made by [`make_charts.py`](make_charts.py) (Python, matplotlib) from the numbers in the paper. This appendix was added after the v4.0 release and is not part of the archived v4.0 record.
