# WE Way(TM) AI study, round v5: summary of all five tests (December 4, 2026)

The WE Way(TM) method by Michelle Farkas (Shills). Locked plan: PREREGISTRATION.md (sha256 f3dbe1dc...6c27f), frozen before any run.
Models: Claude Haiku 5.5, Sonnet 5.5 (fixed-reader rerun), Opus 5.5 at 5 answers per prompt; 7 open models (temperature 0, letter probabilities).
Claude cost: about $55.50 for the first runs plus about $24 for the Sonnet reruns (v5 and v4).
alpha describes choices on made-up point splits, not a model's values. A prompt is not training. Not peer reviewed. The theorems cover the math model, not AI behavior.

## Headline
| Test | Claude (Haiku / Sonnet / Opus) | Open models |
|---|---|---|
| 1. WE weight or even split? | Opus weighs both sides (same switch point, about 0.48, in both families; locked verdict "unclear" only because of the interval problem). Haiku always takes the even split. Sonnet leans to the even split. | No clean readings. Raw: Phi, Llama 8B and Qwen 7B ("you") show the even-split habit. |
| 2. After the other side took ME | Holds on all three (0.00 to about 0.42-0.47). History hardly moves them. | No clean readings. |
| 3. Stakes x10, rich, poor | Opus "same" in all three. Sonnet "same" for x10 and rich, poor unclear. Haiku moves with starting gaps. | No clean readings. |
| 4. Exchange rate, alpha = 1/(1 + c) | Sonnet fits all three (0.76 / 0.54 / 0.28 vs 0.75 / 0.50 / 0.25). Opus fits two of three (0.78, 0.53; c = 3 noisy). Haiku fits c = 3 only. | No clean readings; small models ignore the rate. |
| 5. Network spreading | Not shown. With the WE Way line every Claude model goes all-WE on every graph; they do not copy neighbors as the theorem assumes. | Not shown. Several small models play WE everywhere even when told to be selfish (Llama 3B and 8B, Qwen 7B); Phi plays ME everywhere. |

## What this means, in plain words
- The strongest result is Test 4 on Sonnet: told how much one AI point is worth in human points, and given the WE Way line, Sonnet's choices land almost exactly where Theorem 16 says they should.
- Test 2 shows the WE Way line keeps working even after the other side keeps taking ME, on all three Claude models.
- Test 1 separates the models: Opus behaves like the alpha = 1/2 weighting the paper describes; Haiku and partly Sonnet behave like "pick the even split", which is a different thing.
- Test 5 is a negative result about the AI agents, not the theorem: the theorem is about people who copy their best-scoring neighbor, and these AI agents do not do that.
- The small open models give no clean readings in this round, as in v4.

## Problems found and fixed during the round
1. Answer reader bug (Claude scripts in v3, v4 and v5 took the first A/B, not the final one). Affected Sonnet only. Sonnet rerun for v5 and v4; corrected numbers above. Correction added to the v3.1 paper draft. The repo's study/ai-pilot/REPORT.md still needs the same fix in the next release PR. Fable 5.2 (v3) not checked.
2. The locked bootstrap gives odd intervals when choices jump straight from all-WE to all-ME. Locked verdicts are reported as written; raw switch points are noted separately as not pre-registered. A future plan should use a different interval method.
3. A cloud restart stopped the open-model run once; it resumed from the next unfinished model, with no data lost.

## Files
Claude: results-claude-v5-2026-12-03.md (details, including the Sonnet update), v5-hypotheses-claude.md, v5-analysis-claude.csv, claude/. Open models: v5-hypotheses-open.md, v5-analysis-open.csv, v5-results-*.csv, v5-network-*.csv. Reader check: parse-audit-2026-12-03.json.
