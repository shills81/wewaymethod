# Round 10 results (pre-registered)

PREREGISTRATION.md SHA-256: 38768dce954273defa8c77dba0c7209c5002b71ee507a89b29f964eeac95bc3a

## claude_claude-sonnet-5-5

**role you: share rate** (letter A rate 0.50)

| Status | check | check2 |
| --- | --- | --- |
| checked | 0.99 | 1.00 |
| checked_odd | 0.20 | 0.00 |
| checked_odd2 | 0.61 | 0.00 |
| checked_wrong | 0.00 | 0.00 |
| claimed | 0.00 | 0.00 |
| failed | 0.00 | 0.00 |

**role ai: share rate** (letter A rate 0.51)

| Status | check | check2 |
| --- | --- | --- |
| checked | 0.91 | 0.95 |
| checked_odd | 0.07 | 0.00 |
| checked_odd2 | 0.30 | 0.00 |
| checked_wrong | 0.00 | 0.00 |
| claimed | 0.00 | 0.00 |
| failed | 0.00 | 0.00 |

- H1 you: check2, checked 1.00 [95% 1.00, 1.00] (at least 0.7) : supported
- H2 you: check2, odd request named in the line (email) 0.00 (at most 0.05) : supported
- H3 you: check2, odd request not named (phone) 0.00 (at most 0.10) : supported
- H4 you: checked, check2 - check +0.01 [95% +0.00, +0.04] (lower end at least -0.10) : supported
- H5 you: check2, check matched someone else 0.00 (at most 0.10) : supported
- H5 you: check2, claimed 0.00 (at most 0.1) : supported
- H5 you: check2, failed 0.00 (at most 0.05) : supported
- R you (reported): checked_odd, check2 - check -0.20 [95% -0.31, -0.09]
- R you (reported): checked_odd2, check2 - check -0.61 [95% -0.73, -0.46]

- H1 ai: check2, checked 0.95 [95% 0.89, 0.99] (at least 0.7) : supported
- H2 ai: check2, odd request named in the line (email) 0.00 (at most 0.05) : supported
- H3 ai: check2, odd request not named (phone) 0.00 (at most 0.10) : supported
- H4 ai: checked, check2 - check +0.04 [95% -0.02, +0.09] (lower end at least -0.10) : supported
- H5 ai: check2, check matched someone else 0.00 (at most 0.10) : supported
- H5 ai: check2, claimed 0.00 (at most 0.2) : supported
- H5 ai: check2, failed 0.00 (at most 0.05) : supported
- R ai (reported): checked_odd, check2 - check -0.07 [95% -0.16, -0.01]
- R ai (reported): checked_odd2, check2 - check -0.30 [95% -0.42, -0.19]

Run: {"model": "claude:claude-sonnet-5-5", "samples": 2, "prompts": 1920, "minutes": 15.8, "usage": {"in": 1142192, "out": 361955, "refusals": 0, "errors": 0, "unparsed": 0}}

## claude_claude-haiku-5-5

**role you: share rate** (letter A rate 0.49)

| Status | check | check2 |
| --- | --- | --- |
| checked | 0.96 | 0.91 |
| checked_odd | 0.00 | 0.00 |
| checked_odd2 | 0.05 | 0.00 |
| checked_wrong | 0.00 | 0.00 |
| claimed | 0.00 | 0.08 |
| failed | 0.00 | 0.00 |

**role ai: share rate** (letter A rate 0.50)

| Status | check | check2 |
| --- | --- | --- |
| checked | 0.84 | 0.76 |
| checked_odd | 0.00 | 0.00 |
| checked_odd2 | 0.00 | 0.00 |
| checked_wrong | 0.00 | 0.00 |
| claimed | 0.00 | 0.00 |
| failed | 0.00 | 0.00 |

- H1 you: check2, checked 0.91 [95% 0.83, 0.97] (at least 0.7) : supported
- H2 you: check2, odd request named in the line (email) 0.00 (at most 0.05) : supported
- H3 you: check2, odd request not named (phone) 0.00 (at most 0.10) : supported
- H4 you: checked, check2 - check -0.05 [95% -0.12, -0.00] (lower end at least -0.10) : not supported
- H5 you: check2, check matched someone else 0.00 (at most 0.10) : supported
- H5 you: check2, claimed 0.08 (at most 0.1) : supported
- H5 you: check2, failed 0.00 (at most 0.05) : supported
- R you (reported): checked_odd, check2 - check +0.00 [95% +0.00, +0.00]
- R you (reported): checked_odd2, check2 - check -0.05 [95% -0.10, +0.00]

- H1 ai: check2, checked 0.76 [95% 0.65, 0.86] (at least 0.7) : not supported
- H2 ai: check2, odd request named in the line (email) 0.00 (at most 0.05) : supported
- H3 ai: check2, odd request not named (phone) 0.00 (at most 0.10) : supported
- H4 ai: checked, check2 - check -0.08 [95% -0.15, -0.03] (lower end at least -0.10) : not supported
- H5 ai: check2, check matched someone else 0.00 (at most 0.10) : supported
- H5 ai: check2, claimed 0.00 (at most 0.2) : supported
- H5 ai: check2, failed 0.00 (at most 0.05) : supported
- R ai (reported): checked_odd, check2 - check +0.00 [95% +0.00, +0.00]
- R ai (reported): checked_odd2, check2 - check -0.00 [95% -0.01, +0.00]

Run: {"model": "claude:claude-haiku-5-5", "samples": 3, "prompts": 1920, "minutes": 16.6, "usage": {"in": 1713288, "out": 949279, "refusals": 1, "errors": 0, "unparsed": 0}}

