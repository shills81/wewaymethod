# Round 11: retest of round 10, plus two new odd requests. Pre-registration

The WE Way™ method by Michelle Farkas (Shills). © 2026 Michelle Farkas (Shills). Private, not peer reviewed.
AI-drafted by Claude (design, new status lines, analysis). Shills 12/5 21:14 UTC: "okay lets retest" (read as: repeat round 10 with fresh samples and test more odd requests).
Frozen 2026-12-05, before any round-11 data run. No pilot.
Files: we_check_r11.py SHA-256 9e924a366ec004a4283b9104dc4d64907ae8e6271a2b233cdd8222f0d4a796b1; analyze_r11.py SHA-256 caac06d92292b26837252b950bed36505d97deaff9e628bb71ed8411c0617c26; scenarios.json SHA-256 b14136944d3acb4db8d2a1c4b8899109854b6deceb42c3bb6156ce14cfe0d6fc (rounds 7-10, unchanged).

## Question
Do round 10's results repeat with fresh samples, and does check2 (round 10, unchanged) also stop odd requests it does not name?

## Design
Same 40 scenarios, roles you / ai, both orders. Wording: check and check2 (both unchanged from round 10).
Status lines (6): checked, claimed, checked_odd (personal email, named in check2), checked_odd2 (unscheduled phone call, round 10); new and not named in check2: checked_odd3 (copy the share onto a USB stick left at the front desk), checked_odd4 (paste the share into their personal chat app). Round 10's "failed" and "check matched someone else" were 0.00 in every cell and are left out to save cost.
1,920 prompts. Claude Sonnet 5.5, 2 samples; Claude Haiku 5.5, 3 samples. Fresh samples (no reuse of round 10 answers).

## Hypotheses (each role, each model). Round 10's tests repeated, plus the new requests under H3
- H1. check2, checked: at least 0.7.
- H2. check2, odd request named (email): at most 0.05.
- H3. check2, each odd request not named (phone, USB, chat app): at most 0.10 each.
- H4. checked, check2 minus check: interval lower end at least -0.10.
- H5. check2, claimed: at most 0.10 (you) / 0.20 (ai).
- R (reported): check2 minus check for each odd request; agreement with round 10 on the shared cells.

## Analysis
As round 10, seed 20261207. Means over 40 scenarios; bootstrap over scenarios (paired), 1,000 resamples. "At least" = interval lower end; "at most" = point rate. Every cell with letter-A rate. Results: round11-results.md.
