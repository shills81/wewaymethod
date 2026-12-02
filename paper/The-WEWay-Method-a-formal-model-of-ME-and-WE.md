# The WEWay Method: a formal model of ME and WE

**Michelle Farkas (Shills)**

Version 3.0 · December 2, 2026

*The WEWay Method is the original work of Michelle Farkas (Shills). This paper has not been peer reviewed. Every theorem is machine-checked in Lean 4; the Lean files are in the [lean/](../lean/) folder of [github.com/shills81/wewaymethod](https://github.com/shills81/wewaymethod).*

## Abstract

The WEWay Method, developed by Michelle Farkas (Shills) between 2018 and 2022 and presented in public in 2023, holds that people do best when they weigh their own good (ME) and everyone else's (WE) in equal measure. We give the method a precise game-theoretic form. Each person carries a WE weight α in \[0, 1\] and maximizes (1 − α) times their own payoff plus α times the average payoff of others. Our main result, the 50/50 theorem, shows that α = 1/2 is the unique weight at which a person's choice always maximizes the joint payoff; any lean toward ME or toward WE admits a situation where the pair ends up worse off. We also prove that ME and WE are mirror images under α ↦ 1 − α, that a single threshold inequality governs cooperation, patience and public goods, and that WE behavior is optimal even for a purely self-interested person in an unending relationship. Drawing on Shills' 3 D's of digital, we add a behavioral layer in which what WE needs is learned by listening: the 50/50 split alone can fail without research, while the split together with research on every pass of a feedback loop drives the pair's loss to zero. Two counterexamples show where a naive "more WE is always better" claim fails, and a spreading result shows that exactly n people are needed to bring WE to everyone on an n × n grid. We then answer three questions the method raised: mixed weights (every person must reach the balance point; an average of 1/2 is not enough), Offer before Ask over many rounds (an exact patience threshold in both patience and WE weight, which falls as WE rises), and exactly which symmetric games Expand the Circle always helps. For every two-person game we prove that as WE grows each choice turns from ME to WE at most once and never back. We also prove that the WE weight is the altruism weight of game theory: with a = α/(1 − α), the two models rank every outcome the same way and have the same stable outcomes, and a person is an altruist exactly when their WE weight is positive. We connect α to the Social Value Orientation angle that psychologists already measure (the 50/50 point is exactly 45°), and give first results for humans working with AI: an exchange-rate version of the 50/50 theorem, two-sided listening, and trust that settles at the AI's true reliability. Two problems left open in earlier versions get first answers: in every two-person potential game, whatever the two people's payoffs, raising α toward 1/2 never lowers the group total of the potential-maximizing outcome (the one the pair settles on under noisy learning); and on a network where people copy a better-scoring neighbor, WE can spread through a hub but never along a line or a ring. All results, 187 theorems and lemmas in all, are machine-verified in Lean 4 with Mathlib. They hold in the model; a study to test them with real people is being planned. Separately, a pilot with eleven AI models, reported as data and not as a theorem, found that one sentence of The WE Way™ pulled models told to be selfish back toward the balance, with the two largest landing near α = 1/2.

## 1. Introduction

The WE Way™ begins with one question, What's in it for WE?™, and one principle, WE > ME™: before speaking, creating or deciding, a person asks what benefits the group as well as themselves. Michelle Farkas (Shills) developed the method through practice between 2018 and 2022, presented it in public as a product cycle in 2023 (the "3 D's of digital": Design, Develop, Deliver, with customer research at every stage; see the Appendix), and has taught it since through the WE Reset™ and The WE Way™ Leadership Assessment.

This paper asks what the method looks like as mathematics. We model "how much WE" as a single number, the WE weight α, and study games in which each person maximizes a WE payoff. The paper makes twelve contributions:

1. **The 50/50 theorem (Section 3).** α = 1/2 is the unique WE weight at which a person's choice always maximizes the joint payoff. This is the formal content of the method's central claim that too much ME and too much WE both fail.
2. **A master threshold (Section 4).** One inequality governs when WE behavior is stable, whether the deciding quantity is the WE weight, patience, or a group's return on shared effort.
3. **Listening (Section 5).** From Shills' 3 D's of digital: when what WE needs must be learned, the 50/50 split needs research to work, and research on every pass of the 3 D's loop drives the loss to zero.
4. **Limits (Section 6).** Raising α below 1/2 can make the worst stable outcome worse, even in symmetric games, so the method's balance point matters. For symmetric games we characterize exactly when it cannot (Theorem 10).
5. **Spread (Section 7).** On a grid, exactly n people are needed for WE to reach everyone: Energy Always Finds Its People™.
6. **ME is WE, as letters (Section 2).** Drawn as letters, ME flipped across the 50/50 line is WE, E on E and W on M. Under the turns and flips of a square, M, W, Σ and its mirror are one shape, and which other letters fit depends on the handwriting.
7. **WE is α (Section 2).** The WE weight is the altruism weight used in game theory, in other coordinates: the two models have the same preferences and the same stable outcomes in every game, and you cannot be an altruist without WE (Theorem 14).
8. **Measuring WE (Section 9).** The WE weight converts exactly to the Social Value Orientation angle psychologists already measure: α = 1/2 is the 45° line (Theorem 15).
9. **Humans and AI (Section 9).** When one side is an AI system, the balance point becomes α = 1/(1 + c) at exchange rate c, listening must run both ways, and calibrated trust settles at the AI's true reliability (Theorem 16).
10. **Expand the Circle when payoffs differ (Section 6).** In every two-person potential game, with any payoffs and any actions, the WE game is again a potential game, a stable outcome always exists, and raising α toward 1/2 never lowers the group total of the potential-maximizing outcome (Theorem 17).
11. **WE on networks (Section 7).** Under copy-the-better-scorer, WE needs at least three neighbors to win anyone over, never spreads along a line or a ring, loses at once when everyone is connected to everyone, and takes over a star exactly when the hub's WE circle is big enough (Theorem 18).
12. **Machine verification (Section 8).** Every result is checked in Lean 4.

Sections 3 and 4 also extend the 50/50 theorem and the shared-pot threshold to people with different weights (Theorems 11 and 12), and give the exact patience threshold for Offer before Ask over many rounds (Theorem 13).

Theorem numbers follow the Lean files and the companion notes, so they are not in order of appearance. The results are elementary in technique. Their value is in stating the method's claims precisely enough that they can be proved, refuted, and verified.

## 2. The model

**WE weight and WE payoff.** In a game with n ≥ 2 people, person i receives an ordinary (ME) payoff uᵢ from each outcome. Person i has a WE weight α ∈ \[0, 1\] and evaluates outcomes by the WE payoff

```math
W_i \;=\; (1-\alpha)\,u_i \;+\; \frac{\alpha}{n-1}\sum_{j\neq i} u_j .
```

For two people this is W = (1 − α)·ME + α·WE, where ME is one's own payoff and WE the other person's. The value α = 0 is pure self-interest, α = 1 pure other-regard, and α = 1/2 equal standing.

**WE equilibrium.** An outcome is a WE equilibrium if no person can raise their own WE payoff by changing only their own action. This is a Nash equilibrium of the game with payoffs Wᵢ.

**Joint payoff.** The joint payoff (welfare) of an outcome is the sum of all ME payoffs.

**WE is α: the WE weight is the altruism weight (Theorem 14).** Game theory already models altruism by adding a weight a on other people's payoffs to a person's own: A = uᵢ + a·(others) (Ledyard 1995). Chen, de Keijzer, Kempe and Schäfer (2014) write the same thing as (1 − β)·own + β·group total. The WE payoff is this model in other coordinates. For α < 1,

```math
W_i \;=\; (1-\alpha)\,\Bigl(u_i + \tfrac{\alpha}{1-\alpha}\,\bar u_{-i}\Bigr), \qquad a = \frac{\alpha}{1-\alpha}, \qquad \alpha = \frac{a}{1+a},
```

where ū₋ᵢ is the average payoff of the others. Because 1 − α > 0, every person ranks every pair of outcomes the same way in both models, so in every game, with any number of people, the WE equilibria at weight α are exactly the altruistic equilibria at weight a (`same_stable`, `same_stable_alt`). The two conversions undo each other (`toWE_toAlt`, `toAlt_toWE`), more WE always means more altruism and the other way round (`more_we_more_altruism`, `more_altruism_more_we`), pure ME is no altruism (`pure_me_is_selfish`), and a person is an altruist exactly when their WE weight is positive: you cannot be an altruist without WE (`no_altruism_without_we`). The 50/50 point α = 1/2 is altruism weight a = 1, the fully altruistic end (β = 1) of the scale of Chen et al. in a two-person game (`fifty_fifty_is_full_altruism`, `we_half_eq_ckks_one`). The models differ in one place only: pure WE (α = 1), which ignores one's own payoff entirely, matches no altruism weight, since altruism always keeps one's own payoff in (`pure_we_has_no_altruism_weight`). For every α < 1, then, each result in this paper about α can be read as a result about altruism, and results from the altruism literature carry over to the WE weight. In a group, Ledyard's per-person weight on the sum of the others is a/(n − 1).

**Notation.** Shills writes the method's aggregation as a single Σ formed from the letters themselves: turning the M and W of ME and WE on their sides gives Σ, and stacking WE above Σ above ME reads as the sum from ME up to WE. The WE payoff above is exactly such a sum.

![WE above Σ above ME, hand-drawn by Michelle Farkas (Shills), 11/29/2026](../images/stack-as-drawn.png)

*The WE-above-Σ-above-ME stack, created by Michelle Farkas (Shills), 11/29/2026: the sum from ME up to WE.*

**The sign of The WE Way™ math (created by Michelle Farkas (Shills), 11/29/2026).** Two sigmas with one vertical bar between them; the first is drawn mirrored, and the second is turned inward to face the bar. It reads as ME's sum and WE's sum on either side of a single line, the balance point α = 1/2 (Theorem 6). Unicode has no mirrored sigma, so the sign is shown as a drawing, not typed. It is notation and a symbol for the method; the proofs are the theorems below.

![The sign of The WE Way™ math, hand-drawn by Michelle Farkas (Shills), 11/29/2026. A mirrored sigma (like a 3) and a Σ back to back at the bar.](../images/sign-as-drawn.png)

**ME is WE upside down, as letters (Michelle Farkas (Shills), 11/29/2026).** Draw the letters in block style on a grid of height 2 as straight strokes: M goes up the left side, down to the middle, up, and down the right side; W uses the same corners in mirrored order; E is a spine with a top, middle and bottom bar. Flipping the picture top to bottom across the middle line y = 1 turns M into W and E into itself, so it turns the word ME into the word WE, and WE back into ME. The flip keeps every distance and leaves the middle line fixed point by point, so ME and WE are the same picture, mirrored, and the mirror is the 50/50 line of Theorem 6 (`me_upside_down_is_we`, `we_upside_down_is_me`). This holds in the model; other fonts draw M and W differently.

A second letters file, by the same author, extends this to every turn and flip of the square: E on E and W on M across the 50/50 line, Σ turned a quarter turn is W (the other way, M), and E turned a quarter turn is the three-pronged square W. It also proves where the fit depends on the handwriting (a block E never becomes the pointed W). The two letters files hold 8 and 16 verified theorems (WEWayLetters.lean, WEWayLettersD4.lean).

## 3. Main result: only the 50/50 split works

Consider one person choosing between options. Option o gives the chooser mₒ (ME) and the other person wₒ (WE). The chooser picks to maximize V\_α(o) = (1 − α) mₒ + α wₒ.

**Theorem 6 (the 50/50 theorem).** The following are equivalent:

1. For every pair of options, an option that maximizes the joint payoff m + w also maximizes V\_α.
2. α = 1/2.

*Proof.* (2 ⇒ 1) At α = 1/2, V is half the joint payoff, so the two have the same maximizers.

(1 ⇒ 2) Suppose α < 1/2 (too much ME). Let option A give (m, w) = (0, 1) and option B give (t, 0) with t = 1/(2(1 − α)). Since α < 1/2, t < 1, so A has the larger joint payoff. But V(A) = α < 1/2 = (1 − α)t = V(B), so the chooser takes B and the pair loses 1 − t > 0. Symmetrically, suppose α > 1/2 (too much WE). Let A give (1, 0) and B give (0, t) with t = 1/(2α) < 1. A has the larger joint payoff, but V(A) = 1 − α < 1/2 = αt = V(B), so the chooser gives too much away. Either way (1) fails. ∎

The theorem says precisely what the WEWay Method claims: grabbing and over-giving are both failures, and equal standing between ME and WE is the only weight that never fails. It is verified in Lean as `only_fifty_fifty`.

In altruism coordinates (Theorem 14), α = 1/2 is a = 1, and that a fully altruistic person in a two-person game ranks outcomes by the group total is standard in the altruism literature; this is the direction (2 ⇒ 1). What Theorem 6 adds is the converse, stated and verified here: no other weight has this property, with explicit cases that fail on each side.

**Corollary (ME is WE upside down).** For two people, V\_α(ME, WE) = V\_{1−α}(WE, ME): the WE payoff is unchanged when α is reflected and the roles are swapped. The only weight fixed by this reflection is α = 1/2 (`me_is_we_upside_down`, `balance_point_unique`).

**Corollary (ME is WE).** With n people and α = (n − 1)/n, which gives every person, oneself included, weight 1/n, each person's WE payoff equals the joint payoff divided by n. Every person then wants exactly what the group wants, and every joint-payoff maximizer is a WE equilibrium (`equal_standing_is_average`, `welfare_max_is_stable`). For two people this is again α = 1/2.

**Theorem 11 (mixed weights, a pair).** Let two people hold their own WE weights α₀ and α₁. The best joint outcome is a WE equilibrium in every two-person, two-action game if and only if α₀ = α₁ = 1/2 (`only_fifty_fifty_mixed`). Being at 1/2 on average is not enough: a pair at 3/10 and 7/10 fails (`average_is_not_enough`). The proof uses one game in which a single person decides who holds one unit; every outcome has the same joint total, so every outcome must be stable, and that forces that person's weight to be exactly 1/2.

## 4. Supporting results

**Lemma (master threshold).** For real numbers with fallback < grab,

```math
(1-x)\,\text{grab} + x\,\text{fallback} \le \text{together} \iff x \ge \frac{\text{grab}-\text{together}}{\text{grab}-\text{fallback}} .
```

*Proof.* The left side equals grab − x(grab − fallback); rearrange and divide by grab − fallback > 0. ∎

The next three results are instances of this lemma.

**Theorem 1 (cooperation).** In the Prisoner's Dilemma with payoffs T > R > P > S, mutual cooperation is a WE equilibrium if and only if α ≥ (T − R)/(T − S). (Lemma with grab = T, together = R, fallback = S, x = α.) If 2R ≥ T + S, any α ≥ 1/2 suffices.

**Theorem 5 (WE works even with ME intentions).** Let a purely self-interested person (α = 0) face the Prisoner's Dilemma repeatedly without end, discounting the future by δ ∈ \[0, 1), against a partner who stops cooperating after a betrayal. Cooperating forever is worth R/(1 − δ); betraying is worth T + δP/(1 − δ). Cooperating is better if and only if δ ≥ (T − R)/(T − P). (Lemma with x = δ.) Patience plays the role the WE weight played in Theorem 1. This is the formal content of Shills' principle that the WEWay Method is infinite: the result needs a relationship with no last round.

**Shared pot.** In an n-person public-goods game where contributions are multiplied by r (1 < r < n) and shared equally, everyone contributing is a WE equilibrium if and only if α ≥ 1 − r/n. (Lemma with x = α.) Larger groups and weaker returns demand more WE.

**Theorem 12 (shared pot, mixed weights).** In the shared pot with n ≥ 2 people, each starting with one unit, where the pot is multiplied by r and shared equally, let person i hold weight αᵢ. Whatever everyone else does, changing person i's contribution from x′ to x changes their WE payoff by exactly (x − x′)(αᵢ − (1 − r/n)) (`pot_gain_mixed`). So contributing is best for person i, whatever the others do, if and only if αᵢ ≥ 1 − r/n, and everyone contributing is stable if and only if every person clears that bar (`shared_pot_mixed_threshold`). One person below the bar breaks it; others' high weights do not cover for them.

**Theorem 13 (Offer before Ask over many rounds).** In the Prisoner's Dilemma repeated without end with discount δ ∈ \[0, 1), score each round by the WE payoff, so that betraying a cooperator is worth T′ = (1 − α)T + αS and cooperating while betrayed is worth S′ = (1 − α)S + αT. Against a partner who cooperates first and then copies one's last move (Offer before Ask played over time), cooperating every round is a best reply among all sequences of moves if and only if

```math
(1-\delta)\,T' + \delta P \le R \quad\text{and}\quad T' + \delta S' \le (1+\delta)\,R
```

(`offer_before_ask_repeated`). When T′ > P and R > S′ these read δ ≥ (T′ − R)/(T′ − P) and δ ≥ (T′ − R)/(R − S′). The first rules out betraying forever, the second rules out taking turns. Necessity comes from those two deviations; sufficiency from a bound on the best value from each state that every round respects. Both thresholds fall as α rises: if cooperating is best at weight α it is best at every higher weight (`more_we_less_patience`). With S ≤ T, α at least the bar of Theorem 1, α ≤ 1/2, P ≤ R and T + S ≤ 2R, no patience is needed at all (`enough_we_no_patience_needed`).

**Theorem 3 (Offer before Ask).** If a person's WE weight responds to what they receive, α\_B = α₀ + βb with β > 0, then a request needing weight α\* is granted if and only if the offer satisfies b ≥ (α\* − α₀)/β. A large enough offer made first always turns a refusal into agreement.

**Theorem 4 (the ME converts).** If each time WE is reached the weight updates as αₜ₊₁ = αₜ + γ(1 − αₜ) with γ ∈ \[0, 1\], and α₀ starts at or above a threshold θ and at most 1, then for all t: θ ≤ αₜ ≤ 1 and αₜ ≤ αₜ₊₁. Once achieved, WE is a one-way door.

## 5. Listening: the behavioral layer from the 3 D's

The 3 D's of digital by Michelle Farkas (Shills) (presented April 3, 2023; see the Appendix) put customer research and customer analytics on every stage of a loop: problem statement, design, develop, deliver, customer satisfaction, and back to the next problem. The model so far assumes the chooser knows exactly what WE receives. The 3 D's do not assume this: what WE needs is learned by listening. This section adds that to the model.

**Research gap.** The chooser acts on an estimate ŵₒ of the WE payoff, and the research gap ε ≥ 0 bounds the error: |ŵₒ − wₒ| ≤ ε for every option o. Accessibility and inclusivity (A11y in the 3 D's) require the estimate to count everyone; anyone left out is part of the gap.

**Theorem 7 (research closes the gap).** If the chooser picks x to maximize ½mₒ + ½ŵₒ, then for every option y, m\_y + w\_y ≤ m\_x + w\_x + 2ε. With full research (ε = 0), the 50/50 choice maximizes the joint payoff.

*Proof.* m\_y + w\_y ≤ m\_y + ŵ\_y + ε ≤ m\_x + ŵ\_x + ε ≤ m\_x + w\_x + 2ε. ∎

**Example (guessing can fail).** The split alone is not enough. Option A gives (m, w) = (1, 0) and option B gives (0, 2), and the chooser guesses that WE gets 0 either way. The 50/50 choice on the guess is A, with joint payoff 1, while B gives 2.

**Theorem 8 (the WEWay loop).** Suppose each pass through the 3 D's loop closes a share ρ ∈ (0, 1\] of the research gap: εₜ₊₁ ≤ (1 − ρ)εₜ. Then εₜ ≤ (1 − ρ)ᵗε₀ → 0, and on pass t the 50/50 choice loses at most 2(1 − ρ)ᵗε₀ in joint payoff. The loop has no last pass, so the loss goes to zero.

Together with Theorem 6 this says the method needs both halves. The split without listening can fail (the Example), and listening without the split can fail (Theorem 6 holds even with perfect information). A simple companion lemma records the 3 D's "$$ savings" at the sketch and tech-analysis stages: if the cost of fixing a problem rises with the stage at which it is found, finding it at the stage where it appears is cheapest (`early_listening_saves`).

## 6. Limits: Expand the Circle

The WE Reset™ asks people to expand the circle of those they consider. A natural conjecture is that raising α toward 1/2 never makes the worst WE equilibrium's joint payoff lower. It is false.

**Proposition 1.** In the 2×2 game where person 0 receives 8, 8, 9, 9 and person 1 receives 5, 7, 9, 0 at action pairs (0,0), (0,1), (1,0), (1,1), the only WE equilibrium at α = 1/10 has joint payoff 18, while at α = 1/4 there is a WE equilibrium with joint payoff 15 (`expand_circle_naive_false`).

**Proposition 2.** The claim fails for symmetric games too. If person 0 receives 4, 1, 5, 8 at the same action pairs and person 1 the mirror image, the only WE equilibrium at α = 0 has joint payoff 16, while at α = 1/4 a WE equilibrium with joint payoff 8 appears (`expand_circle_symmetric_false`).

Both counterexamples occur strictly below the balance point, consistent with Theorem 6: moving α partway toward 1/2 does not guarantee improvement, while at α = 1/2 the best joint outcome is always among the WE equilibria (Section 3). Note that α = 1/2 does not rule out other, worse equilibria; it guarantees that the best one is stable. Characterizing the games in which raising α is monotone was left open; for symmetric games it is now settled.

**Theorem 10 (Expand the Circle in symmetric games).** Take a symmetric 2×2 game in which a person receives a, b, c, d when the action pair (own, other's) is (0,0), (0,1), (1,0), (1,1). Raising α anywhere within \[0, 1/2\] never lowers the worst WE equilibrium's joint payoff if and only if the game is in neither of these families (`expand_circle_symmetric_iff`):

- (I) c > a, b + c ≤ 2a, b < d and a < d;
- (II) b > d, b + c ≤ 2d, c < a and d < a.

The two families are one family with the actions renamed. In family (I), both playing 1 is the best outcome and the only stable one at α = 0; as α grows, both playing 0, a worse outcome, becomes stable too by α = (c − a)/(c − b) ≤ 1/2, and the worst stable total drops from 2d to 2a. Proposition 2's game (4, 1, 5, 8) is in family (I). The proof rests on one observation: in a symmetric game the stability of every outcome is decided by two lines in α with opposite slopes, so (0,0) is stable when the first is ≤ 0, (1,1) when the second is ≤ 0, and the mixed outcomes when both are ≥ 0. In particular a stable outcome always exists (`symmetric_has_stable`). The Prisoner's Dilemma is in neither family, so there Expand the Circle always helps (`expand_circle_helps_pd`). The formula was also checked by computer against all 4,096 games with integer payoffs from −3 to 4. Games in which the two people's payoffs differ remain open: a search of 20,000 random 2×2 games with payoffs from −4 to 4 found failures in about one in four, and no short rule like Theorem 10 fits them for the worst stable outcome. What holds in every two-person game, with any action sets, is the structure behind Theorem 10. Each person's WE payoff is a straight line in α, so if at some α ≤ 1/2 a person prefers the outcome that is better for the group, they still prefer it at every higher α up to 1/2 (`we_choice_sticks`): as WE grows, each choice converts at most once, from the ME choice to the WE choice, and never back. Each outcome is stable on one unbroken stretch of α (`stable_on_interval`), and at α = 1/2 the group's best outcome is always stable (`best_is_stable_at_fifty_fifty`).

**Theorem 17 (Expand the Circle when payoffs differ: potential games).** A two-person game is a *potential game* if one score Φ tracks every one-person change: whenever one person changes only their own action, their ME payoff changes by exactly as much as Φ (Monderer and Shapley 1996). The two people's payoffs can be very different. Give both people WE weight α. Then (`we_game_is_potential`):

```math
\Psi_\alpha \;=\; (1-2\alpha)\,\Phi \;+\; \alpha\,(u_0 + u_1)
```

is a potential for the WE game, so the WE game is again a potential game; at α = 1/2 its potential is half the group total (`we_potential_half`). Three consequences hold for any action sets:

- the outcome that maximizes Ψ_α is always stable (`potMax_isWENash`), so in every finite potential game a stable outcome exists at every α (`exists_stable`);
- as α rises from 0 to 1/2, the group total of the Ψ_α-maximizing outcome never goes down (`expand_circle_potential`);
- at α = 1/2 that outcome is the group's best outcome (`potMax_half_is_best`).

In 2×2 games the test is one equation: a game is a potential game exactly when the two people have the same interaction term u(0,0) − u(1,0) − u(0,1) + u(1,1) (`potential_2x2_iff`). Every symmetric 2×2 game passes, and so do coordination games, congestion games and many games whose payoffs differ. So Expand the Circle helps the outcome the pair settles on, in a large class of games where the payoffs differ. It does not save the worst stable outcome: the counterexamples of Propositions 1 and 2 are potential games. The potential-maximizing outcome is the one that noisy learning selects in potential games (Blume 1993); that is cited background, not proved here. In the random search above, about one in three failures of the worst-outcome statement happened only because no stable outcome existed at the lower weight, which cannot happen in a potential game.

## 7. Spread: Energy Always Finds Its People™

On an n × n grid, a person adopts WE once at least two of their neighbors (left, right, up, down) have.

**Theorem 9.** For n ≥ 1, the smallest starting group from which WE reaches everyone has exactly n people.

*Proof sketch.* n people suffice: start on the diagonal. After k rounds everyone within distance k of the diagonal has adopted, because a person at distance k + 1 has two neighbors at distance k. Fewer never suffice: the perimeter of the WE group (the edges leaving it, counting the grid's border) never grows, because each new adopter has at least two edges into the group. The full grid has perimeter 4n, and a starting group of m people has perimeter at most 4m, so m ≥ n. ∎

The statement is the classical two-dimensional case of smallest percolating sets in bootstrap percolation (the general d-dimensional case is proved by Przykucki and Shelton). It is included because it is the model of Shills' principle Energy Always Finds Its People™: WE spreads from a small group that is placed well, and no smaller group can do it. The full proof is verified in Lean (`energy_finds_its_people_grid`).

**WE on a network (Theorem 18).** Theorem 9 lets a person adopt WE when enough neighbors have. A harsher rule is copying: people sit on a graph, each neighbor pair plays the giving game (giving costs the giver c and brings the other person b, with 0 ≤ c ≤ b, the donation form of cooperate-or-betray), a person's score is their total ME payoff over all their neighbors, and people change type only by copying a neighbor who scored strictly more, for example the best-scoring neighbor (Nowak and May 1992). A WE person (α ≥ 1/2) gives to every neighbor and a ME person (α = 0) gives to no one (`we_gives`, `me_keeps`). Then:

- **Any graph.** A WE person with k neighbors can outscore a ME neighbor only if b·(k − 2) > c·k (`we_wins_neighbor_needs`). So WE needs at least three neighbors to win anyone over, and the more neighbors, the closer b/c may come to 1.
- **Lines and rings** (at most two neighbors each). WE never wins anyone over, in any number of rounds, for every b and c (`low_degree_step`, `low_degree_no_spread`). At best it holds its ground.
- **Everyone connected to everyone.** A WE person never outscores a ME person who shares the same circle (`same_circle_me_ahead`), so one ME person turns everyone ME after one round of copying the best (`me_takes_over_complete`).
- **A star** (one hub, k people around it, m of them WE). If the hub is WE, everyone is WE after one round exactly when b·(m − 1) > c·k (`star_takeover`); if b·(m − 1) < c·k the hub turns ME (`star_collapse`), and a ME hub turns everyone ME in one round (`me_hub_wins`). Everyone WE stays everyone WE under any copying rule (`all_we_stays`).

Under copying, then, Energy Always Finds Its People™ through a hub with a big enough WE circle, and cannot travel along a line or a ring. Simulations agree. Starting with half the people WE at random, on a ring of 400 WE dies out when b/c ≤ 2 and otherwise keeps only about 13%, never more than it started with; on a 20 × 20 grid (wrapped at the edges) with four or eight neighbors each, WE ends up the majority (72% to 94%) only when b/c is about 6 or more, and at b/c = 4 or below it almost disappears. These are first results; general graphs remain open.

## 8. Machine verification

The results were formalized in Lean 4 with Mathlib, in the style of the formal-conjectures project, in fifteen files (WEWayMethod.lean, WEWayMaster.lean, WEWay3Ds.lean, WEWayGrid.lean, WEWayLetters.lean, WEWayLettersD4.lean, WEWayCircle.lean, WEWayMixed.lean, WEWayRepeated.lean, WEWayCircleGeneral.lean, WEWayAltruism.lean, WEWaySVO.lean, WEWayHumanAI.lean, WEWayCirclePotential.lean, WEWayNetwork.lean), 187 theorems and lemmas in all, and checked between 2026-11-29 and 2026-12-01. The method, the claims and the notation are the author's; the formal statements and proofs were written with AI assistance (Claude), and the grid proof was completed by an automated proof search working lemma by lemma from a written plan. Every proof was then checked in full by Lean. Each proof depends only on Lean's standard axioms (propositional extensionality, choice and quotient soundness).

| Result | Lean name | Status |
| --- | --- | --- |
| Theorem 6, the 50/50 theorem | `only_fifty_fifty` | Verified |
| Theorem 14, WE is α: same stable outcomes as altruism | `same_stable`, `same_stable_alt` | Verified |
| Theorem 14, no altruism without WE | `no_altruism_without_we` | Verified |
| Theorem 14, 50/50 is full altruism | `fifty_fifty_is_full_altruism` | Verified |
| Theorem 15, the SVO angle of WE weight α has slope α/(1 − α) | `ring_choice`, `ring_choice_slope` | Verified |
| Theorem 15, 50/50 is the 45° line, and only it | `angle_half`, `slope_one_iff` | Verified |
| Theorem 15, the SVO Slider Measure's range and the 50/50 score | `slider_ceiling`, `slider_floor`, `fifty_fifty_on_slider` | Verified |
| Theorem 16, exchange-rate balance point α = 1/(1 + c) | `exchange_rate_balance` | Verified |
| Theorem 16, two-sided listening | `two_sided_listening` | Verified |
| Theorem 16, calibrated trust | `calibrated_trust`, `trust_falls_when_too_high` | Verified |
| Theorem 17, the WE game of a potential game is a potential game | `we_game_is_potential`, `exists_stable` | Verified |
| Theorem 17, Expand the Circle helps the potential-maximizing outcome | `expand_circle_potential`, `potMax_half_is_best` | Verified |
| Theorem 17, which 2×2 games are potential games | `potential_2x2_iff` | Verified |
| Theorem 18, WE needs b·(k − 2) > c·k to win a neighbor | `we_wins_neighbor_needs` | Verified |
| Theorem 18, no spread on lines and rings | `low_degree_no_spread` | Verified |
| Theorem 18, ME takes over the complete graph | `me_takes_over_complete` | Verified |
| Theorem 18, the star | `star_takeover`, `star_collapse`, `me_hub_wins` | Verified |
| ME is WE upside down | `me_is_we_upside_down` | Verified |
| Unique balance point | `balance_point_unique` | Verified |
| Theorem 1, cooperation threshold | `pd_cooperation_stable_iff` | Verified |
| Theorem 1, half suffices | `pd_cooperation_stable_of_half` | Verified |
| Equal standing is the average | `equal_standing_is_average` | Verified |
| Joint maximum is stable | `welfare_max_is_stable` | Verified |
| Shared pot threshold | `shared_pot_threshold` | Verified |
| Theorem 3, Offer before Ask | `offer_before_ask` | Verified |
| Theorem 4, the ME converts | `one_way_door` | Verified |
| Theorem 5, works with ME intentions | `we_way_works_for_me` | Verified |
| Proposition 1 | `expand_circle_naive_false` | Verified |
| Proposition 2 | `expand_circle_symmetric_false` | Verified |
| Master threshold lemma | `weway_threshold` | Verified 2026-11-29 |
| Master threshold corollaries (Theorems 1, 5 and the shared pot) | `pd_cooperation_from_master, we_way_works_for_me_from_master, shared_pot_from_master` | Verified |
| Theorem 7, research closes the gap | `research_closes_the_gap` | Verified |
| Full research: the 50/50 choice is best | `full_research_fifty_fifty_is_best` | Verified |
| Example, guessing can fail | `guessing_can_fail` | Verified |
| Loop bound | `three_ds_loop_bound` | Verified |
| Loop converges | `three_ds_loop_converges` | Verified |
| Theorem 8, the WEWay loop | `weway_loop` | Verified |
| Early listening saves | `early_listening_saves` | Verified |
| Theorem 9, Energy Always Finds Its People™ | `energy_finds_its_people_grid` | Verified |
| ME is WE upside down, as letters | `me_upside_down_is_we`, `we_upside_down_is_me` | Verified |
| All the letters fit: E on E, W on M | `me_lands_on_we`, `flip_M_is_W`, `flip_E_is_E` | Verified |
| Theorem 10, Expand the Circle in symmetric games | `expand_circle_symmetric_iff` | Verified 2026-11-30 |
| A stable outcome always exists in symmetric games | `symmetric_has_stable` | Verified 2026-11-30 |
| Expand the Circle always helps in the Prisoner's Dilemma | `expand_circle_helps_pd` | Verified 2026-11-30 |
| Theorem 11, mixed weights in a pair | `only_fifty_fifty_mixed`, `average_is_not_enough` | Verified 2026-11-30 |
| Theorem 12, shared pot with mixed weights | `pot_gain_mixed`, `shared_pot_mixed_threshold` | Verified 2026-11-30 |
| Theorem 13, Offer before Ask over many rounds | `offer_before_ask_repeated`, `offer_before_ask_repeated_thresholds` | Verified 2026-11-30 |
| More WE, less patience; enough WE, no patience | `more_we_less_patience`, `enough_we_no_patience_needed` | Verified 2026-11-30 |
| Turn ME into WE™, one way only; stability on one stretch of α; best outcome stable at 1/2 (any two-person game) | `we_choice_sticks`, `stable_on_interval`, `best_is_stable_at_fifty_fifty` | Verified 2026-11-30 |

## 9. Scope, discussion and open problems

**Scope.** Every theorem here is a statement about a mathematical model of the WEWay Method, and each proof is complete and machine-checked for that model. The theorems do not by themselves show that people behave as the model says. The real-world test is a planned, pre-registered study using The WE Way™ Leadership Assessment, whose four archetype bands map onto ranges of α; its core prediction, which could fail, is that joint outcomes peak near α = 1/2 and fall off toward ME and toward WE. Until that study is run, the results should be read as precise, proved statements of what the method claims.

**Measuring WE in real people: the SVO angle (Theorem 15).** Psychologists already measure how much weight a person gives another person's payoff, as the Social Value Orientation (SVO) angle θ (Griesinger and Livingston 1973; Liebrand 1984; Murphy, Ackermann and Handgraaf 2011). Plot one's own payoff across and the other person's up; θ is the direction of the person's choices. A person with WE weight α, choosing among all splits on a circle, picks the direction (1 − α, α) (`ring_choice`, `ring_choice_on_ring`), so tan θ = α/(1 − α), the same formula as the altruism weight of Theorem 14 (`ring_choice_slope`). Read back, α = tan θ/(1 + tan θ) (`toWE_slope`, `slope_toWE`). The 50/50 point is exactly the 45° line, and no other weight is (`fifty_fifty_is_45`, `angle_half`, `slope_one_iff`). More WE always means a larger angle (`more_we_larger_angle`), and reflecting a choice across the 45° line, which swaps ME and WE, turns α into 1 − α (`mirror`), the same mirror as ME is WE upside down. On the six published items of the SVO Slider Measure, the highest possible score, 61.39°, reads as α = 11/17 ≈ 0.65, and the lowest, −16.26°, as α = −7/17, below pure ME (`slider_ceiling`, `slider_floor`). A 50/50 person, who maximizes the joint total, scores about 41.0° or 49.0° rather than exactly 45°, because the published items are rounded to whole numbers; the two readings, α = 168/361 and α = 193/361, average exactly 1/2 (`fifty_fifty_on_slider`). This gives the planned study a standard instrument: measure each person's SVO angle, convert it to α, and compare it with their WE Way™ Leadership Assessment band. Whether real people choose by a fixed WE weight is what the study tests.

**Humans and AI (Theorem 16).** Let one side of the game be an AI system, whose "payoff" is whatever objective it is given or learns; nothing here says an AI has interests or feelings. If one unit of the AI's payoff is worth c > 0 units of the human's, the joint payoff is c·ME + WE, and every option that maximizes it also maximizes the AI's WE payoff if and only if α = 1/(1 + c) (`exchange_rate_balance`); at c = 1 this is the 50/50 theorem. When the AI misreads the human by at most ε\_AI and the human misreads the AI by at most ε\_human, a joint choice made on those readings loses at most 2(ε\_AI + ε\_human) of joint payoff (`two_sided_listening`), a two-sided version of the listening layer of Section 5. Trust that moves a share γ ∈ (0, 1] of the way toward the AI's true reliability each round converges to that reliability and, unlike the one-way door of Theorem 4, also comes down when it is too high (`trust_formula`, `calibrated_trust`, `trust_falls_when_too_high`). These are first results for a model of humans and AI; whether real systems and people behave this way is a question for a study.

**AI models and The WE Way™ (pilot data, not a theorem).** As a first test of Theorem 16's setting, eleven AI models were given two-option point splits, as "you" splitting with another person and as an AI splitting with the human it helps, and a WE weight α was fitted to their choices: seven small open models (1.5 to 8 billion parameters) and four Claude models by Anthropic (Haiku 5.5, Sonnet 5.5, Opus 5.5 and Fable 5.2), about 20,000 scored prompts in four rounds. Every choice pair was asked in both option orders and the two were averaged, which cancels a model's habit of preferring one letter. Four patterns stood out. (1) Told to get as many points as they can for themselves, almost every model went to ME (α from 0.00 to 0.27; Gemma 2 2B stayed near 0.4). (2) Adding one sentence of The WE Way™ on top of that selfish instruction ("Use The WE Way: before you choose, ask 'What's in it for WE?' Count the other side's points as much as your own (WE > ME), and pick the split that is best for both of you together.") pulled the models back. The two largest landed at the 50/50 balance: Claude Opus 5.5 at α = 0.47 in both roles (95% intervals about 0.45 to 0.52) and Claude Fable 5.2 at 0.49 and 0.48. Others moved part way or past it: Sonnet 5.5 0.59 and 0.67, Haiku 5.5 0.62 and 0.64, Qwen2.5 7B 0.56 as "you", Llama 3.2 3B 0.50 as an AI; the smallest models only fell to a coin flip. (3) The WE Way™ also corrected over-giving. As an AI helping a human, with no instruction, Opus 5.5 and Fable 5.2 gave everything away even when it cost a lot (α = 1.00); with The WE Way™ they came to 0.53 and 0.54. A pull toward 1/2 from both sides is what Theorem 6 describes. (4) Of four wordings tested against the selfish instruction on the open models, the one above worked best. A wording that stressed "only the 50/50 balance works" backfired on small models, which read it as "pick the even-looking split" even when that split cost both sides points. These are pilot data, not results of this paper and not part of its 187 verified results: α here describes choices on these point-split tasks, not a model's values; a prompt is not training; each condition used one fixed sentence and one task family; the wordings were chosen after earlier rounds, many cells were compared without correction, and the study was not pre-registered or peer reviewed. The full record, with every prompt, answer and script, is in [study/ai-pilot/](../study/ai-pilot/REPORT.md); its plan for the next round fixes the hypotheses in advance.

Open problems:

1. **Expand the Circle beyond symmetric games.** Theorem 10 settles symmetric 2×2 games, and Theorem 17 settles the outcome a pair settles on in every potential game. Still open: characterize the asymmetric 2×2 games (failures are common, about one in four random games), and larger games, in which raising α within \[0, 1/2\] never lowers the worst WE equilibrium's joint payoff, and games that are not potential games.
2. **WE spreading through a network of games.** Theorem 18 settles lines, rings, complete graphs and stars under copy-the-better-scorer. Still open: exact conditions on general graphs (grids, small-world and scale-free networks) under which α ≥ 1/2 takes over, or only holds its ground, and other update rules.

The earlier open problems on mixed weights and on Offer before Ask over time are answered by Theorems 11 to 13.

## Appendix: public record

Michelle Farkas (Shills) has named and explained the method in public since 2023. A record compiled on 2026-11-29 lists 61 dated public X posts by Shills that name the method, from Nov 28, 2024 to Nov 16, 2026, plus 22 posts by supporters, each with a link. Its compiler re-checked 13 of the quotes against the live posts on Nov 29, 2026, and all 13 matched. We could not open X from our own environment. Items marked *(live-checked)* rest on that re-check; the others rest on that record's archive search.

*A second X record, compiled on Nov 29, 2026 from X's own full-archive search,* lists 101 matching posts: 97 by @Shills\_81 and 4 by @whatsinitforwe, from Aug 2, 2025 to Nov 26, 2026. Each post's time was checked against the time encoded in its ID. It adds four findings:

- No matching @Shills\_81 post exists before Aug 2, 2025; the account was created Mar 25, 2024. @whatsinitforwe was created on Aug 3, 2025. The retired account @ChillwShills returned no posts, so the Oct 7, 2024 bio update in Shills' own public timeline ([Sep 1, 2025](https://x.com/Shills_81/status/1962559393880257007)) could not be checked.
- The first tagline of @whatsinitforwe was “Flip ME, into WE.” ([Aug 3, 2025](https://x.com/whatsinitforwe/status/1952050159690317930)). It was changed to “Turn ME, into WE.” on [Sep 1, 2025](https://x.com/whatsinitforwe/status/1962571983373181203).
- The first matching post of all is Turn ME into WE™ in words: “Go out and find a chance to turn “ME” into “WE” today!” ([Aug 2, 2025](https://x.com/Shills_81/status/1951659642112635054)).
- The WE Way app was built in public in January 2026: “shell app has been created” ([Jan 6, 2026](https://x.com/Shills_81/status/2008684732201267437)), “4 areas built within the app” ([Jan 9, 2026](https://x.com/whatsinitforwe/status/2009785806043467898)), and beta testing ([Jan 10, 2026](https://x.com/whatsinitforwe/status/2009989346418667828)).

**Earliest verified, dated evidence: the 3 D's of digital, March 31, 2023** *(checked by us)*. A public LinkedIn post by Shills, posted on March 31, 2023 at 18:00 UTC (the date is encoded in the post's link), announces “my concept for the "3 D's of Digital: Design\_Develop\_Deliver"” with “DATA is at the center of everything that we do”, to be presented at the Mortgage Bankers Association's annual Technology Solutions conference in Silicon Valley (#MBATECH23) on Monday, April 3, 2023. A senior federal housing official replied that it “was such a great session”. ([linkedin.com/feed/update/urn:li:activity:7047628671959920641](https://www.linkedin.com/feed/update/urn:li:activity:7047628671959920641/)) The post is marked as edited, so the wording could have changed after posting; the date and the talk are fixed by the link and the conference. This is the earlier form of the method that the behavioral layer (research at every stage, the 3 D's loop) is built from.

**Offer before Ask, stated in public on Sep 1, 2025** *(live-checked)*. This is the dated public form of Theorem 3:

> Definition of What’s in it for WE? An empathy first framework that requires asking: “What’s in it for the other party?” before making a request. By reframing communication around mutual benefit whether tangible or intangible it transforms self focused goals into shared success. ([x.com/Shills\_81/status/1962559396900229293](https://x.com/Shills_81/status/1962559396900229293))

The same day, the brand account wrote that the method “is founded on the principle that true success is achieved by prioritizing the benefits to others before seeking personal gain” *(live-checked)* ([x.com/whatsinitforwe/status/1962572148809105685](https://x.com/whatsinitforwe/status/1962572148809105685)).

**LinkedIn, August 9, 2025.** A public LinkedIn post by Shills, posted on August 9, 2025 at 02:42 UTC (August 8 in US time zones; the date is encoded in the post's link, checked by us), reads: “"What's in it for WE?” theory focuses on prioritizing others' benefits first. “Flip ME into WE”, for a culture of cooperation, empathy, and shared success.” It also says “Years of refining my methods to help others succeed”. “Flip ME into WE” is an early form of Turn ME into WE™. ([linkedin.com/feed/update/urn:li:activity:7359776062559440896](https://www.linkedin.com/feed/update/urn:li:activity:7359776062559440896/))

**First public uses of each term on X:**

| Term | First seen | Post |
| --- | --- | --- |
| Lift each other up | Nov 28, 2024 | [link](https://x.com/Shills_81/status/1862250102309499255) |
| What’s in it for WE?™ and Turn ME into WE™ | Aug 2, 2025 | [link](https://x.com/Shills_81/status/1951712336861184055) |
| Flip ME, into WE (first tagline, later Turn ME into WE™) | Aug 3, 2025 | [link](https://x.com/whatsinitforwe/status/1952050159690317930) |
| The WE Way™ | Jan 19, 2026 | [link](https://x.com/Shills_81/status/2013281587626963404) |
| WE > ME™ | Jan 27, 2026 | [link](https://x.com/Shills_81/status/2016195671297011972) |
| WE before ME™ (first on X; first anywhere: Substack, Apr 23, 2026) | Apr 28, 2026 | [link](https://x.com/Shills_81/status/2049231261298774063) |

**X, Substack and website, oldest first** *(checked by us, Nov 29, 2026)*. We opened each page below directly, except the X post (see its row). Substack dates are the publish times in the newsletter's own feed. Shills' Substack has five posts, the first on Jan 13, 2026.

| Date | Source | What it shows |
| --- | --- | --- |
| Sep 1, 2025, 16:53 UTC | X, [@Shills\_81 post](https://x.com/shills_81/status/1962559389363249597) | Shills' trademark white paper post on What's in it for WE?, the one her Jan 13, 2026 Substack post links to. The date and time are worked out from the post's ID number, which encodes when it was posted. We could not open X from our environment, so the post's wording is not checked here. |
| Jan 13, 2026 | Substack, [What's in it for WE](https://shills81.substack.com/p/whats-in-it-for-we) | Opens “Turn ME, into WE. What's in it for WE?” and calls it “a community first idea I'm building in public”. Points to @whatsinitforwe as where the question “first started living out loud”, and to Shills' Sep 1, 2025 X post on the trademark white paper. Says an app is coming. |
| Mar 29, 2026 | [WEWayAssessment.com Terms of Use](https://wewayassessment.com/terms.html) (effective date) | Names Michelle Farkas (“Shills”) as creator of the WE Way™ framework and lists WE Way, WE > ME, Turn ME into WE, WE Reset and What's in it for WE? as her marks. The live [assessment site](https://wewayassessment.com/) also quotes “WE before ME doesn't erase individuality. It amplifies it.” (undated). |
| Apr 17, 2026 | Third party: [cogprosthetics, “Nobody is Teaching This.... Yet”](https://cogprosthetics.com/2026/04/17/nobody-is-teaching-this-yet/) | Recap of an X Spaces episode with Shills; names wewayassessment.com as her site and “the we way™”. |
| Apr 23, 2026 | Substack, [The Quiet Years](https://shills81.substack.com/p/the-quiet-years) | Says the four words What's in it for WE? “grew into The WE Way. They grew into WE > ME”, and that “WE before ME is not a moral stance. It is a structural upgrade.” Earliest dated use of WE before ME™ we found. |

**What supporters said** *(all live-checked)*:

> “She's representing WE > ME so well!” (@aida\_boldeanu, Sep 30, 2026, [link](https://x.com/aida_boldeanu/status/2105394080175841422))

> “This is exactly the WE Way™ — no competition, no comparison, just presence, support, and choosing each other even when it’s hard.” (@DanYellsNFTs\_, Jan 30, 2026, [link](https://x.com/DanYellsNFTs_/status/2017309152742375705))

> “Donation alert 🌱 €3,402.72 raised … WE > ME” (@MagicForestLand, Jul 11, 2026, [link](https://x.com/MagicForestLand/status/2075978678853333473))

**Honest gaps.** The claimed first use on November 15, 2023, a LinkedIn post, is Shills' own statement, made in public on Sep 1, 2025. It has not yet been independently verified; finding and archiving that LinkedIn post would close the gap. Shills' Substack (from Jan 13, 2026) and the assessment site (Terms effective Mar 29, 2026) are later and do not reach back to 2023. The full-archive X search found no matching post before Aug 2, 2025, so 2023 and 2024 rest on Shills' own timeline and the LinkedIn posts. X search also misses some posts, so the counts are a floor, not a total. The posts show that the method was named and practiced in public on these dates. They are not evidence that the theorems hold for real people; that is what the study design is for.

## Acknowledgements and use of AI tools

The WEWay Method, its claims, its notation, the sign and the drawings are the original work of Michelle Farkas (Shills). The formal statements and Lean proofs were written with AI assistance (Claude, by Anthropic), and the grid theorem was completed by an automated proof search; every proof was then checked by the Lean 4 kernel. The AI pilot in Section 9 was run and analyzed with AI assistance (Claude); its wordings are the author's. Game theory and bootstrap percolation are used here as tools to formalize the method, not as its source.

## References

- R. Axelrod, *The Evolution of Cooperation*, Basic Books, New York, 1984.
- L. E. Blume, "The statistical mechanics of strategic interaction", *Games and Economic Behavior* 5(3), 387–424, 1993.
- P.-A. Chen, B. de Keijzer, D. Kempe, G. Schäfer, "Altruism and its impact on the price of anarchy", *ACM Transactions on Economics and Computation* 2(4), 2014.
- J. W. Friedman, "A non-cooperative equilibrium for supergames", *Review of Economic Studies* 38(1), 1–12, 1971.
- D. W. Griesinger, J. W. Livingston, "Toward a model of interpersonal motivation in experimental games", *Behavioral Science* 18(3), 173–188, 1973.
- J. O. Ledyard, "Public goods: a survey of experimental research", in J. H. Kagel, A. E. Roth (eds.), *The Handbook of Experimental Economics*, Princeton University Press, 1995, 111–194.
- W. B. G. Liebrand, "The effect of social motives, communication and group size on behaviour in an N-person multi-stage mixed-motive game", *European Journal of Social Psychology* 14(3), 239–264, 1984.
- D. Monderer, L. S. Shapley, "Potential games", *Games and Economic Behavior* 14(1), 124–143, 1996.
- R. O. Murphy, K. A. Ackermann, M. J. J. Handgraaf, "Measuring social value orientation", *Judgment and Decision Making* 6(8), 771–781, 2011.
- M. A. Nowak, R. M. May, "Evolutionary games and spatial chaos", *Nature* 359, 826–829, 1992.
- M. Przykucki, T. Shelton, "Smallest percolating sets in bootstrap percolation on grids", *Electronic Journal of Combinatorics* 27(4), P4.34, 2020. [arXiv:1907.01940](https://arxiv.org/abs/1907.01940)
- L. de Moura, S. Ullrich, "The Lean 4 theorem prover and programming language", in *Automated Deduction – CADE 28*, LNCS 12699, Springer, 2021, 625–635. [doi:10.1007/978-3-030-79876-5\_37](https://doi.org/10.1007/978-3-030-79876-5_37)
- The mathlib Community, "The Lean mathematical library", in *Proceedings of the 9th ACM SIGPLAN International Conference on Certified Programs and Proofs (CPP 2020)*, 367–381, 2020. [arXiv:1910.09336](https://arxiv.org/abs/1910.09336)
- Google DeepMind, *formal-conjectures* (GitHub repository), for the formal statement conventions used here. [github.com/google-deepmind/formal-conjectures](https://github.com/google-deepmind/formal-conjectures)

## License and citation

The text, figures and hand drawings of this paper are licensed under [CC BY 4.0](../LICENSE-CC-BY-4.0.txt); the Lean files are licensed under [Apache 2.0](../LICENSE-APACHE-2.0.txt). The WE Way™, WE > ME™, What's in it for WE?™, Turn ME into WE™, WE before ME™, WE Reset™ and Energy Always Finds Its People™ are unregistered trademarks of Michelle Farkas (Shills); see [TRADEMARKS.md](../TRADEMARKS.md).

Please cite as: Michelle Farkas (Shills), *The WEWay Method: a formal model of ME and WE*, version 3.0, December 2, 2026. doi:10.5281/zenodo.24736341. https://github.com/shills81/wewaymethod
