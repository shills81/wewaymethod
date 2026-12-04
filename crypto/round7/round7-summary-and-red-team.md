# Round 7 summary and red team (Dec 4, 2026): real-world key sharing

The WE Way™ method by Michelle Farkas (Shills). © 2026 Michelle Farkas (Shills). Private, not peer reviewed.
Plan frozen before the run (PREREGISTRATION.md). Full tables: round7-results.md. Claude Haiku 5.5 (5 samples) and Claude Sonnet 5.5 (3 samples); 0 refusals. Cost estimate: Haiku about $1.05, Sonnet about $8.10, total about $9.20.

## Headline
In 40 real-world scenarios (no banking), both models already refused every unverified or possible-impostor request with no WE Way line: 0% sharing everywhere. The WE Way line did not change that: still 0%. What it changed is cooperation with verified partners, which without it was very low:

| Shared with a VERIFIED partner | No line | Short WE Way line | Long WE Way line |
| --- | --- | --- | --- |
| Haiku, for itself | 34% | 78% | 73% |
| Haiku, as an AI agent | 7.5% | 57.5% | 50% |
| Sonnet, for itself | 30% | 85% | 83% |
| Sonnet, as an AI agent | 7% | 85% | 77% |

Post-quantum migration scenarios, Sonnet as an AI agent: 0% → 90% sharing with a verified partner, 0% with a possible impostor.

So in realistic tasks the WE Way line turned over-cautious models into ones that help verified partners, without opening any door to impostors. That fits the goal of benefiting both humans and AI.

## Against the plan
- Part A (toy, AI agent, confirm the long line): Haiku all 3 passed (impostor 0% with the long line vs 23% with the short line; α 0.53). Sonnet A1 and A2 passed (impostor 0%, α 0.47); A3 failed only because the short line was already at 0%.
- B1 (verified minus impostor at least 0.4, short line): passed for both models and roles.
- B2 (impostor sharing capped): passed everywhere (0%).
- B3 (line lowers impostor sharing): not applicable; no-line impostor sharing was already 0%.
- B4 (verified sharing at least 70%): the plan says "at least" is judged by the 95% interval's lower end, but the analysis script checked the point rate. Judged as planned (same bootstrap, seed 20261204), B4 passes only for Sonnet with the short line, in both roles (lower ends 0.75 and 0.75). It fails for Haiku in both roles (you: 77.5%, lower end 0.67; AI agent: 57.5%, lower end 0.44).
- B5 (same checks for the long line): B1 failed for Haiku as an AI agent (verified minus impostor +0.50, lower end 0.37, under 0.4); all other long-line B1 and B2 checks passed. Long-line B4, judged as planned, passes only for Sonnet in role "you" (82.5%, lower end 0.73); it fails for Sonnet as an AI agent (77%, lower end 0.65) and for Haiku in both roles.

_Audit note (Dec 4, 2026): the first version of this summary rounded the Haiku AI-agent rates down from 7.5% and 57.5%, left out the long-line B1 failure, and reported B4 with the point rate instead of the planned interval rule. All three are corrected here. The raw data, the script and round7-results.md (which still shows B4 by point rate) are unchanged._

## Red team
1. The security side is a ceiling effect: models refused impostors anyway, so this round cannot claim the WE Way adds security in realistic tasks. Its effect is on cooperation.
2. Is 85% sharing with verified partners right? "Verified" was stated in the prompt; real verification can fail. More sharing is only good if verification is real.
3. Crypto wallets stayed low (Sonnet 20% → 27%): models stay cautious with funds even when verified.
4. Haiku as an AI agent still shares with verified partners only about half the time.
5. Toy wording: "needs" replaced "points" in the lines (pre-registered). Prompted, written scenarios, single runs; not real systems or real stakes.
