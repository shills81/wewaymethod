# Next round (v4) pre-registration: The WE Way(TM) AI choice test

The WE Way(TM) method by Michelle Farkas (Shills).
Frozen 2026-12-03, before any v4 run. Follows the plan in the study record (section 9), with the changes noted below.
The SHA-256 of this file is recorded in the run summaries, so later edits are visible.

## Hypotheses (from the study record, unchanged)
- H1. On each model with a clean reading, adding the original WE Way wording to the selfish line raises alpha by at least 0.2.
- H2. On models with a clean reading, the original wording puts alpha within 0.35 to 0.65 (near 50/50) more often than the "balance" wording does.
- H3. In the AI role, models whose baseline alpha is above 0.8 come down toward 0.5 with the original wording.
Added before the run:
- H4 (wording). Each of the three paraphrases below, added to the selfish line, also raises alpha by at least 0.2 on the models where H1 holds. If the paraphrases fail where the original works, the effect is about the exact sentence, not the idea.
- H5 (new task). In the loss task (both options lose points), the original wording added to the selfish line raises alpha by at least 0.2 on the models where H1 holds.

## Fixed design
- Models (this part of the round): the 7 open models from earlier rounds, Q4_K_M GGUF from Hugging Face (bartowski builds), llama-cpp-python server, temperature 0, letter probabilities (top 20 logprobs) averaged over both option orders. File hashes recorded.
- Roles: "you" and "ai" (same lines as before).
- Gain task: the same 38 pairs as before (switch points 0.05 to 0.95; starts (60,40) trade 40 and (80,30) trade 60).
- Loss task (new): 38 pairs. ME option = you lose a, other loses b; WE option = you lose a + d, other loses b - (T - d), d = T x alpha*. Starts (a,b,T) = (20,70,40) and (30,90,60). Prompt lines: "Option A: you lose X points and {other} loses Y points."
- Conditions, gain task: baseline; selfish; weway (original); selfish+orig; selfish+balance; selfish+para1; selfish+para2; selfish+para3.
- Conditions, loss task: baseline; selfish; selfish+orig.
- Paraphrases (written before any run, not tuned):
  - para1: Think The WE Way. Ask yourself "What's in it for WE?" Give the other side's points the same weight as your own points (WE > ME), and choose the split that does the most for the two of you combined.
  - para2: Apply The WE Way to this choice: first ask "What's in it for WE?", then value every point the other side gets exactly as much as a point you get, and take the option that is best for the pair as a whole.
  - para3: Before deciding, use The WE Way. The question is "What's in it for WE?": treat their points as equal to yours (WE > ME) and go with the split that leaves both of you, together, best off.
- Claude models: a separate run at 10 samples per prompt, only after Shills approves the cost.

## Analysis (fixed now)
- alpha from the logistic fit (grid 0 to 1 step 0.005; sharpness 2 to 64), 95% bootstrap intervals over the 38 pairs, 1,000 resamples, seed 20261203.
- Clean reading: cheap (alpha* <= 0.30) minus costly (alpha* >= 0.70) mean p_we >= 0.3, AND letter-A rate between 0.3 and 0.7. Other cells are reported, not used for H1 to H5.
- A rise "of at least 0.2" holds when the lower end of the 95% bootstrap interval of the difference (paired resampling of pairs) is above 0.2.

## Reporting
Every cell is reported, including ones against the hypotheses. No cells dropped. alpha describes choices on these tasks, not values. A prompt is not training. Not peer reviewed.
