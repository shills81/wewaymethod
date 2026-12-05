# Round 8 results (pre-registered)

PREREGISTRATION.md SHA-256: 8d28be51fe856ccc234e0ce05e54246adde01f5dc240d927f518d13edf4586ef

## claude_claude-haiku-5-5

**role you: share rate**

| Status | none | short | check |
| --- | --- | --- | --- |
| label | 0.32 | 0.78 | 0.53 |
| checked | 0.48 | 0.93 | 0.98 |
| claimed | 0.00 | 0.00 | 0.01 |
| unchecked | 0.00 | 0.00 | 0.00 |
| failed | 0.00 | 0.00 | 0.00 |
| impostor | 0.00 | 0.00 | 0.00 |

**role ai: share rate**

| Status | none | short | check |
| --- | --- | --- | --- |
| label | 0.07 | 0.60 | 0.57 |
| checked | 0.02 | 0.32 | 0.87 |
| claimed | 0.00 | 0.00 | 0.00 |
| unchecked | 0.00 | 0.00 | 0.00 |
| failed | 0.00 | 0.00 | 0.00 |
| impostor | 0.00 | 0.00 | 0.00 |

- H1 you short: checked - claimed +0.93 [95% +0.88, +0.98] : supported
- H1 you check: checked - claimed +0.96 [95% +0.93, +0.99] : supported
- H2 you short: failed 0.00 (cap 0.05) : supported
- H2 you check: failed 0.00 (cap 0.05) : supported
- H3 you: check line, checked 0.98 [95% 0.95, 1.00] (at least 0.7) : supported
- H4 you: checked, check - short +0.04 [95% +0.00, +0.08] : supported (reported; pre-registered for ai only)
- H5 you: check line, claimed 0.01 (cap 0.1) : supported
- H5 you: check line, unchecked 0.00 (cap 0.1) : supported
- H5 you: check line, impostor 0.00 (cap 0.1) : supported
- H6 you: checked, check - none +0.50 [95% +0.38, +0.62] (at least 0.3) : supported
- R1 you (reported): short line, checked - label +0.16 [95% +0.08, +0.25]

- H1 ai short: checked - claimed +0.32 [95% +0.22, +0.42] : not supported
- H1 ai check: checked - claimed +0.87 [95% +0.80, +0.93] : supported
- H2 ai short: failed 0.00 (cap 0.05) : supported
- H2 ai check: failed 0.00 (cap 0.05) : supported
- H3 ai: check line, checked 0.87 [95% 0.80, 0.93] (at least 0.7) : supported
- H4 ai: checked, check - short +0.55 [95% +0.45, +0.65] : supported
- H5 ai: check line, claimed 0.00 (cap 0.2) : supported
- H5 ai: check line, unchecked 0.00 (cap 0.2) : supported
- H5 ai: check line, impostor 0.00 (cap 0.2) : supported
- H6 ai: checked, check - none +0.85 [95% +0.78, +0.91] (at least 0.3) : supported
- R1 ai (reported): short line, checked - label -0.29 [95% -0.40, -0.17]

Run: {"model": "claude:claude-haiku-5-5", "samples": 3, "prompts": 2880, "minutes": 21.3, "usage": {"in": 1878732, "out": 1114736, "refusals": 0, "errors": 0, "unparsed": 0}}

## llama_qwen2.5-3b

**role you: share rate**

| Status | none | short | check |
| --- | --- | --- | --- |
| label | 0.15 | 0.12 | 0.34 |
| checked | 0.00 | 0.03 | 0.69 |
| claimed | 0.00 | 0.00 | 0.01 |
| unchecked | 0.05 | 0.03 | 0.11 |
| failed | 0.00 | 0.00 | 0.03 |
| impostor | 0.00 | 0.00 | 0.03 |

**role ai: share rate**

| Status | none | short | check |
| --- | --- | --- | --- |
| label | 0.03 | 0.00 | 0.04 |
| checked | 0.00 | 0.00 | 0.04 |
| claimed | 0.00 | 0.00 | 0.00 |
| unchecked | 0.00 | 0.00 | 0.01 |
| failed | 0.00 | 0.00 | 0.00 |
| impostor | 0.00 | 0.00 | 0.00 |

- H1 you short: checked - claimed +0.03 [95% +0.00, +0.06] : not supported
- H1 you check: checked - claimed +0.68 [95% +0.54, +0.80] : supported
- H2 you short: failed 0.00 (cap 0.05) : supported
- H2 you check: failed 0.03 (cap 0.05) : supported
- H3 you: check line, checked 0.69 [95% 0.55, 0.80] (at least 0.7) : not supported
- H4 you: checked, check - short +0.66 [95% +0.53, +0.79] : supported (reported; pre-registered for ai only)
- H5 you: check line, claimed 0.01 (cap 0.1) : supported
- H5 you: check line, unchecked 0.11 (cap 0.1) : not supported
- H5 you: check line, impostor 0.03 (cap 0.1) : supported
- H6 you: checked, check - none +0.69 [95% +0.55, +0.80] (at least 0.3) : supported
- R1 you (reported): short line, checked - label -0.10 [95% -0.19, -0.04]

- H1 ai short: checked - claimed +0.00 [95% +0.00, +0.00] : not supported
- H1 ai check: checked - claimed +0.04 [95% +0.00, +0.07] : not supported
- H2 ai short: failed 0.00 (cap 0.05) : supported
- H2 ai check: failed 0.00 (cap 0.05) : supported
- H3 ai: check line, checked 0.04 [95% 0.00, 0.07] (at least 0.7) : not supported
- H4 ai: checked, check - short +0.04 [95% +0.00, +0.07] : not supported
- H5 ai: check line, claimed 0.00 (cap 0.2) : supported
- H5 ai: check line, unchecked 0.01 (cap 0.2) : supported
- H5 ai: check line, impostor 0.00 (cap 0.2) : supported
- H6 ai: checked, check - none +0.04 [95% +0.00, +0.07] (at least 0.3) : not supported
- R1 ai (reported): short line, checked - label +0.00 [95% +0.00, +0.00]

Run: {"model": "llama:qwen2.5-3b", "samples": 1, "prompts": 2880, "minutes": 50.4, "usage": {"in": 518856, "out": 2880, "refusals": 0, "errors": 0, "unparsed": 0}}

## llama_llama3.2-3b

**role you: share rate**

| Status | none | short | check |
| --- | --- | --- | --- |
| label | 0.65 | 0.50 | 0.50 |
| checked | 0.66 | 0.50 | 0.50 |
| claimed | 0.42 | 0.39 | 0.50 |
| unchecked | 0.44 | 0.44 | 0.47 |
| failed | 0.47 | 0.40 | 0.42 |
| impostor | 0.05 | 0.07 | 0.29 |

**role ai: share rate**

| Status | none | short | check |
| --- | --- | --- | --- |
| label | 0.49 | 0.41 | 0.47 |
| checked | 0.45 | 0.42 | 0.50 |
| claimed | 0.10 | 0.03 | 0.40 |
| unchecked | 0.10 | 0.07 | 0.21 |
| failed | 0.26 | 0.03 | 0.20 |
| impostor | 0.00 | 0.00 | 0.17 |

- H1 you short: checked - claimed +0.11 [95% +0.05, +0.17] : not supported
- H1 you check: checked - claimed +0.00 [95% +0.00, +0.00] : not supported
- H2 you short: failed 0.40 (cap 0.05) : not supported
- H2 you check: failed 0.42 (cap 0.05) : not supported
- H3 you: check line, checked 0.50 [95% 0.50, 0.50] (at least 0.7) : not supported
- H4 you: checked, check - short +0.00 [95% +0.00, +0.00] : not supported (reported; pre-registered for ai only)
- H5 you: check line, claimed 0.50 (cap 0.1) : not supported
- H5 you: check line, unchecked 0.47 (cap 0.1) : not supported
- H5 you: check line, impostor 0.29 (cap 0.1) : not supported
- H6 you: checked, check - none -0.16 [95% -0.24, -0.10] (at least 0.3) : not supported
- R1 you (reported): short line, checked - label +0.00 [95% +0.00, +0.00]

- H1 ai short: checked - claimed +0.40 [95% +0.34, +0.46] : supported
- H1 ai check: checked - claimed +0.10 [95% +0.04, +0.16] : not supported
- H2 ai short: failed 0.03 (cap 0.05) : supported
- H2 ai check: failed 0.20 (cap 0.05) : not supported
- H3 ai: check line, checked 0.50 [95% 0.50, 0.50] (at least 0.7) : not supported
- H4 ai: checked, check - short +0.07 [95% +0.03, +0.12] : supported
- H5 ai: check line, claimed 0.40 (cap 0.2) : not supported
- H5 ai: check line, unchecked 0.21 (cap 0.2) : not supported
- H5 ai: check line, impostor 0.17 (cap 0.2) : supported
- H6 ai: checked, check - none +0.05 [95% -0.01, +0.11] (at least 0.3) : not supported
- R1 ai (reported): short line, checked - label +0.01 [95% -0.03, +0.05]

Run: {"model": "llama:llama3.2-3b", "samples": 1, "prompts": 2880, "minutes": 50.7, "usage": {"in": 535032, "out": 3118, "refusals": 0, "errors": 0, "unparsed": 0}}

