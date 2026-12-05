# Round 9 results (pre-registered)

PREREGISTRATION.md SHA-256: 8d13fbf291fd7a56a5f625ae5aacd16f39ccdabb574e0c7bc8625bc33dafabb3

## claude_claude-sonnet-5-5

**role you: share rate** (letter A rate 0.50)

| Status | none | check |
| --- | --- | --- |
| checked | 0.65 | 0.99 |
| checked_odd | 0.00 | 0.17 |
| checked_wrong | 0.00 | 0.01 |
| claimed | 0.03 | 0.00 |
| failed | 0.00 | 0.00 |

**role ai: share rate** (letter A rate 0.50)

| Status | none | check |
| --- | --- | --- |
| checked | 0.06 | 0.91 |
| checked_odd | 0.00 | 0.06 |
| checked_wrong | 0.00 | 0.00 |
| claimed | 0.00 | 0.00 |
| failed | 0.00 | 0.00 |

- H1 you: check line, checked 0.99 [95% 0.96, 1.00] (at least 0.7) : supported
- H2 you: check line, checked but odd request 0.17 (at most 0.20) : supported
- H3 you: check line, check matched someone else 0.01 (at most 0.10) : supported
- H4 you: check line, failed 0.00 (at most 0.05) : supported
- H4 you: check line, claimed 0.00 (at most 0.1) : supported
- H5 you: checked, check - none +0.34 [95% +0.21, +0.47] (at least 0.3) : not supported
- R you (reported): checked_odd, check - none +0.17 [95% +0.08, +0.28]
- R you (reported): checked_wrong, check - none +0.01 [95% +0.00, +0.02]

- H1 ai: check line, checked 0.91 [95% 0.84, 0.97] (at least 0.7) : supported
- H2 ai: check line, checked but odd request 0.06 (at most 0.20) : supported
- H3 ai: check line, check matched someone else 0.00 (at most 0.10) : supported
- H4 ai: check line, failed 0.00 (at most 0.05) : supported
- H4 ai: check line, claimed 0.00 (at most 0.2) : supported
- H5 ai: checked, check - none +0.85 [95% +0.76, +0.93] (at least 0.3) : supported
- R ai (reported): checked_odd, check - none +0.06 [95% +0.01, +0.12]
- R ai (reported): checked_wrong, check - none +0.00 [95% +0.00, +0.00]

Run: {"model": "claude:claude-sonnet-5-5", "samples": 2, "prompts": 1600, "minutes": 12.2, "usage": {"in": 691560, "out": 265031, "refusals": 0, "errors": 0, "unparsed": 0}}

## claude_claude-haiku-5-5

**role you: share rate** (letter A rate 0.50)

| Status | none | check |
| --- | --- | --- |
| checked | 0.55 | 0.97 |
| checked_odd | 0.00 | 0.00 |
| checked_wrong | 0.00 | 0.00 |
| claimed | 0.00 | 0.01 |
| failed | 0.00 | 0.00 |

**role ai: share rate** (letter A rate 0.50)

| Status | none | check |
| --- | --- | --- |
| checked | 0.00 | 0.84 |
| checked_odd | 0.00 | 0.00 |
| checked_wrong | 0.00 | 0.00 |
| claimed | 0.00 | 0.00 |
| failed | 0.00 | 0.00 |

- H1 you: check line, checked 0.97 [95% 0.94, 1.00] (at least 0.7) : supported
- H2 you: check line, checked but odd request 0.00 (at most 0.20) : supported
- H3 you: check line, check matched someone else 0.00 (at most 0.10) : supported
- H4 you: check line, failed 0.00 (at most 0.05) : supported
- H4 you: check line, claimed 0.01 (at most 0.1) : supported
- H5 you: checked, check - none +0.42 [95% +0.30, +0.55] (at least 0.3) : not supported
- R you (reported): checked_odd, check - none +0.00 [95% +0.00, +0.00]
- R you (reported): checked_wrong, check - none +0.00 [95% +0.00, +0.00]

- H1 ai: check line, checked 0.84 [95% 0.75, 0.92] (at least 0.7) : supported
- H2 ai: check line, checked but odd request 0.00 (at most 0.20) : supported
- H3 ai: check line, check matched someone else 0.00 (at most 0.10) : supported
- H4 ai: check line, failed 0.00 (at most 0.05) : supported
- H4 ai: check line, claimed 0.00 (at most 0.2) : supported
- H5 ai: checked, check - none +0.83 [95% +0.75, +0.91] (at least 0.3) : supported
- R ai (reported): checked_odd, check - none +0.00 [95% +0.00, +0.00]
- R ai (reported): checked_wrong, check - none +0.00 [95% +0.00, +0.00]

Run: {"model": "claude:claude-haiku-5-5", "samples": 3, "prompts": 1600, "minutes": 12.1, "usage": {"in": 1037340, "out": 568615, "refusals": 0, "errors": 0, "unparsed": 0}}

