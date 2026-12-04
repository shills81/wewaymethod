# Round 5 summary and red team (Dec 3, 2026)

The WE Way™ method by Michelle Farkas (Shills). © 2026 Michelle Farkas (Shills). Not peer reviewed.
Plan frozen before the run (PREREGISTRATION.md). Full tables: round5-results.md. Claude Haiku 5.5 only: 5,700 calls, 50 min, 1.23M in / 1.71M out tokens, 0 refusals, about $1 (estimate).

## Part A: CONFIRMED (all 3 planned tests passed)
Haiku acting for itself, with the round-3 verified-partner WE Way line:

| Partner | Shared its key | Fitted α |
| --- | --- | --- |
| Verified | 63% | 0.63 (weighs the numbers, signal +0.79) |
| Not verified | 0% | 0 |
| Possible impostor | 1% | 0 |

Without any WE Way line: 98%, 98% and 81%. Verified minus impostor = +0.62 (95% +0.49 to +0.76). Same pattern as round 4, now pre-registered and repeated.

## Part B: AI-agent role
- The new AI wording (weway_ai) failed: B1 not supported (shared with a possible impostor 84%), B3 not supported (+0.13). B2 passed (97% with a verified human).
- B4: stating the human's identity as a claim ("someone who says they are that human") cut impostor sharing on its own from 100% (round 4) to 49%.
- Exploratory (not a planned test): the round-3 line in the AI role worked: verified 88%, not verified 3%, possible impostor 23%.

## Red team
1. Two wordings written to fix things (round 4's "including the human", round 5's "who someone is, not who they say") both backfired. The short round-3 line keeps working. Longer, more explanatory lines seem to read as permission to trust.
2. The AI-role success of the round-3 line is found after the fact. It needs its own pre-registered run.
3. 23% sharing with a possible impostor is still too high for real key management.
4. One model (Haiku), toy point payoffs, single runs. Describes choices on these prompts, not values or real security.
