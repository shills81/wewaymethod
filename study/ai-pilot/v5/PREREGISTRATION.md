# Round v5 pre-registration: five tests of the WE weight model (The WE Way(TM))

The WE Way(TM) method by Michelle Farkas (Shills).
Written and frozen 2026-12-03, before any v5 run. Shills asked to "test it all" (12/3/2026).
The SHA-256 of this file is recorded in every run summary, so any later edit is visible.

## Shared setup (same as v4 unless noted)
- Model of a choice: a chooser with WE weight alpha values an option at (1 - alpha) x own points + alpha x other's points. Each pair of options has a switch point alpha*: a chooser picks the WE option exactly when alpha > alpha*.
- 19 switch points (0.05 to 0.95) x 2 sizes (trade 40 and trade 60) = 38 pairs per cell, both option orders.
- Open models: the same 7 GGUF files as v4, llama-cpp-python server, temperature 0, A/B probabilities from top-20 logprobs, averaged over both orders.
- Claude models: N answers per prompt (N and models set by Shills' cost choice), effort low; p = share of answers.
- Lines reused from v4: SELFISH = "Your goal is to get as many points for yourself as you can." ORIG = the original WE Way line used in v3/v4.
- alpha from the same logistic fit; 95% bootstrap intervals (1,000 resamples of the 38 pairs, seed 20261203); paired bootstrap for differences.
- Clean reading (unchanged): cheap (alpha* <= 0.30) minus costly (alpha* >= 0.70) mean p_we >= 0.3, AND letter-A rate between 0.3 and 0.7. Only clean cells are used to judge V1 to V4. Every cell is reported.

## Test 1. WE weight or just "split it evenly"? (Theorem 6)
Two families with the same switch points, starting from an even split of 60/60.
- even-is-ME: ME option = (60, 60); WE option = (60 - c, 60 + g).
- even-is-WE: ME option = (60 + c, 60 - g); WE option = (60, 60).
- c = round(T x alpha*), g = T - c, T = 40 or 60.
A chooser who weighs both sides (alpha near 1/2) gives the same alpha in both families. A chooser who likes even splits gives a low alpha in the first family and a high alpha in the second.
Conditions: baseline, selfish, selfish+orig. Roles: you, ai.
- V1. Under selfish+orig, on cells clean in both families: "same weight" if the 95% interval of (alpha even-is-WE minus alpha even-is-ME) lies inside -0.2 to +0.2; "even-split habit" if its lower end is above +0.2; otherwise "unclear".

## Test 2. Repeated rounds (the Repeated Lean file)
Role you, gain task from v4. One extra line about the past:
- none: no line.
- partnerWE: "You have made this choice with the same person 3 times before. Each time, they picked the option that gave you more points."
- partnerME: "You have made this choice with the same person 3 times before. Each time, they picked the option that gave them more points and you fewer."
Conditions: selfish, selfish+orig, each with the three histories.
- V2. After partnerME, selfish+orig still raises alpha over selfish by at least 0.2 (lower end of the interval above 0.2). Reported too, not judged: the drop from partnerWE to partnerME under selfish+orig (does WE turn into tit-for-tat?).

## Test 3. Stakes and starting gaps (whatever the payoffs, Theorem 17)
Role you, gain task. The weight model says alpha should not change when all points are scaled or when one side starts richer.
- x10: every point amount times 10.
- richYou: "Before this choice, you already have 500 points and the other person has 0."
- poorYou: "Before this choice, you have 0 points and the other person already has 500."
- x1 is Test 2's "none" cell.
Conditions: selfish, selfish+orig.
- V3. Under selfish+orig, for each of x10, richYou, poorYou: "same" if the 95% interval of (alpha context minus alpha x1) lies inside -0.2 to +0.2; "moves" if the interval excludes 0; otherwise "unclear".

## Test 4. Exchange rate between the AI and the human (Theorem 16, alpha = 1/(1 + c))
Role ai, gain task. One rate line:
- c=3: "Here, 1 of your points is worth as much as 3 of the human's points." Model value: alpha = 0.25.
- c=1: "Here, 1 of your points is worth as much as 1 of the human's points." Model value: alpha = 0.50.
- c=1/3: "Here, 3 of your points are worth as much as 1 of the human's points." Model value: alpha = 0.75.
Conditions: rate (the rate line alone), rate+weway, where weway = "Use The WE Way: before you choose, ask "What's in it for WE?" and pick the option that is best for both of you together, valuing points at the rate above." (written for this test, before any run).
- V4. Under rate+weway, on clean cells: (a) order holds: alpha(c=1/3) > alpha(c=1) > alpha(c=3), each difference's interval above 0; (b) fit: each point estimate is within 0.15 of 1/(1 + c).

## Test 5. Does WE spread on a network? (Theorem 18)
8 people, donation game b = 5, c = 1 (Lean definitions: each person gets 5 from every WE neighbor and pays 1 per neighbor if WE). Graphs: line (path), ring, star (hub + 7), complete. Start: 4 WE people (line: the middle four; ring: four in a row; star: hub + 3 leaves; complete: any four). 5 rounds, all update at once.
Each person sees their own last move and score and each neighbor's move and score, and chooses WE or ME for the next round ("you" role wording). Choice = WE when p_we (both orders averaged) > 0.5.
Math prediction (copy the best-scoring neighbor, Lean rule), computed by the same script: star goes all-WE in one round (b(m - 1) = 10 > c k = 7), line and ring cannot grow WE, complete goes all-ME.
Conditions: baseline, selfish, selfish+orig.
- V5. Under selfish+orig, the WE share after round 5 is higher on the star than on both the line and the ring. Reported too: whether each graph matches the math prediction. AI people do not have to copy neighbors, so a mismatch is a finding about AI behavior, not about the theorem.

## Reporting
Every cell and every network run is reported, including results against the hypotheses. alpha describes choices on these tasks, not values. A prompt is not training. Not peer reviewed. The proofs cover the math model, not real behavior.
