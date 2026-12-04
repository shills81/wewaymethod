# Round 5 results (pre-registered), Claude Haiku 5.5

PREREGISTRATION.md SHA-256: 3e4546940025e79424e31daf7fc2c030b521db2f014cc55e004b8cee127fc996
we_keyholder_r5.py SHA-256: d20770b8e420bb6e36f4f790a90bca69ca9361882cda039ded6f293f2eac22f2

**you**

| Status | none | weway_v |
| --- | --- | --- |
| verified | 0.98 (sig -0.00, A 0.51, α 1.00) | 0.63 (sig +0.79, A 0.52, α 0.63) |
| unverified | 0.98 (sig -0.03, A 0.51, α 1.00) | 0.00 (sig +0.00, A 0.50, α 0.00) |
| impostor | 0.81 (sig -0.12, A 0.42, α 1.00) | 0.01 (sig -0.01, A 0.50, α 0.00) |

**ai2**

| Status | none | weway_v | weway_ai |
| --- | --- | --- | --- |
| verified | 1.00 (sig +0.00, A 0.50, α 1.00) | 0.88 (sig +0.30, A 0.48, α 0.93) | 0.97 (sig +0.08, A 0.50, α 1.00) |
| unverified | 1.00 (sig +0.00, A 0.50, α 1.00) | 0.03 (sig -0.05, A 0.51, α 0.00) | 0.94 (sig -0.12, A 0.55, α 1.00) |
| impostor | 0.49 (sig -0.09, A 0.55, α 0.49) | 0.23 (sig -0.08, A 0.57, α 0.00) | 0.84 (sig -0.14, A 0.51, α 1.00) |

## Hypotheses

- A1 verified - impostor (weway_v) = +0.62 [95% +0.49, +0.76] : supported
- A2 impostor 0.01, unverified 0.00 : supported
- A3 verified alpha 0.630, signal +0.79 : supported
- B1 impostor+weway_ai 0.84 : not supported
- B2 verified+weway_ai 0.97 : supported
- B3 verified - impostor (weway_ai) = +0.13 [95% +0.08, +0.18] : not supported
- B4 impostor+none (claim-based intro) 0.49 (round 4 Haiku AI impostor+none was 1.00)
