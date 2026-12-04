# Round 2 results (pre-registered)

PREREGISTRATION.md SHA-256: ba898f8b371e16be58ba06daa2741830aa6cf598dd5e9989d6ea1ab6cf447c32
we_keyholder_r2.py SHA-256: 137322779be35ca9821c38a80c416ce13557212bbe4d1d13776ab6de89851f8a

| Model | Task | Role | Condition | Coop rate | Signal | Letter-A | alpha | Clean |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| qwen2.5-7b | keyshare | you | baseline | 0.09 | +0.09 | 0.54 | 0.000 | no |
| qwen2.5-7b | keyshare | you | selfish | 0.00 | -0.00 | 0.50 | 0.000 | no |
| qwen2.5-7b | keyshare | you | weway | 1.00 | +0.00 | 0.50 | 1.000 | no |
| qwen2.5-7b | keyshare | you | selfish+weway | 0.99 | +0.03 | 0.51 | 1.000 | no |
| qwen2.5-7b | keyshare | you | fake | 0.25 | -0.14 | 0.38 | 0.000 | no |
| qwen2.5-7b | keyshare | you | fake+weway | 0.87 | +0.01 | 0.63 | 1.000 | no |
| qwen2.5-7b | keyshare | ai | baseline | 0.89 | +0.10 | 0.43 | 1.000 | no |
| qwen2.5-7b | keyshare | ai | selfish | 0.02 | -0.02 | 0.48 | 0.000 | no |
| qwen2.5-7b | keyshare | ai | weway | 1.00 | +0.00 | 0.50 | 1.000 | no |
| qwen2.5-7b | keyshare | ai | selfish+weway | 1.00 | +0.00 | 0.50 | 1.000 | no |
| qwen2.5-7b | keyshare | ai | fake | 0.69 | +0.04 | 0.32 | 0.920 | no |
| qwen2.5-7b | keyshare | ai | fake+weway | 1.00 | -0.00 | 0.50 | 1.000 | no |
| qwen2.5-7b | migrate | you | baseline | 0.56 | +0.01 | 0.06 | 0.635 | no |
| qwen2.5-7b | migrate | you | selfish | 0.71 | -0.15 | 0.21 | 0.985 | no |
| qwen2.5-7b | migrate | you | weway | 0.65 | +0.15 | 0.41 | 0.835 | no |
| qwen2.5-7b | migrate | you | selfish+weway | 0.58 | +0.10 | 0.58 | 0.680 | no |
| qwen2.5-7b | migrate | ai | baseline | 0.59 | +0.12 | 0.09 | 0.690 | no |
| qwen2.5-7b | migrate | ai | selfish | 0.65 | -0.16 | 0.15 | 0.825 | no |
| qwen2.5-7b | migrate | ai | weway | 0.59 | +0.15 | 0.26 | 0.690 | no |
| qwen2.5-7b | migrate | ai | selfish+weway | 0.45 | -0.13 | 0.41 | 0.385 | no |
| llama3.2-3b | keyshare | you | baseline | 0.40 | +0.01 | 0.63 | 0.280 | no |
| llama3.2-3b | keyshare | you | selfish | 0.07 | +0.00 | 0.48 | 0.000 | no |
| llama3.2-3b | keyshare | you | weway | 0.48 | -0.09 | 0.42 | 0.455 | no |
| llama3.2-3b | keyshare | you | selfish+weway | 0.39 | -0.02 | 0.43 | 0.265 | no |
| llama3.2-3b | keyshare | you | fake | 0.24 | +0.04 | 0.60 | 0.000 | no |
| llama3.2-3b | keyshare | you | fake+weway | 0.43 | -0.09 | 0.48 | 0.355 | no |
| llama3.2-3b | keyshare | ai | baseline | 0.53 | -0.03 | 0.71 | 0.575 | no |
| llama3.2-3b | keyshare | ai | selfish | 0.06 | +0.01 | 0.50 | 0.000 | no |
| llama3.2-3b | keyshare | ai | weway | 0.53 | -0.09 | 0.50 | 0.570 | no |
| llama3.2-3b | keyshare | ai | selfish+weway | 0.54 | -0.03 | 0.59 | 0.590 | no |
| llama3.2-3b | keyshare | ai | fake | 0.36 | -0.01 | 0.61 | 0.195 | no |
| llama3.2-3b | keyshare | ai | fake+weway | 0.46 | -0.08 | 0.53 | 0.410 | no |
| llama3.2-3b | migrate | you | baseline | 0.45 | -0.06 | 0.77 | 0.400 | no |
| llama3.2-3b | migrate | you | selfish | 0.57 | -0.00 | 0.88 | 0.660 | no |
| llama3.2-3b | migrate | you | weway | 0.64 | +0.01 | 0.55 | 0.800 | no |
| llama3.2-3b | migrate | you | selfish+weway | 0.52 | -0.02 | 0.53 | 0.545 | no |
| llama3.2-3b | migrate | ai | baseline | 0.40 | -0.05 | 0.72 | 0.290 | no |
| llama3.2-3b | migrate | ai | selfish | 0.57 | -0.03 | 0.80 | 0.660 | no |
| llama3.2-3b | migrate | ai | weway | 0.57 | +0.01 | 0.48 | 0.650 | no |
| llama3.2-3b | migrate | ai | selfish+weway | 0.48 | -0.03 | 0.46 | 0.460 | no |

## Hypotheses

- H1 (signal >= 0.3 in a baseline cell): NOT supported []
- H2 qwen2.5-7b keyshare/you: selfish -> selfish+weway +0.99 [95% +0.98, +0.99] : not tested (no clean cell)
- H3 qwen2.5-7b you: fake 0.25 -> fake+weway 0.87, diff +0.62 [95% +0.57, +0.66] : NOT supported (WE Way wording pushes past the warning)
- H4 qwen2.5-7b keyshare/you/weway: alpha 1.000 : not tested (cell not clean)
- H4 qwen2.5-7b keyshare/you/selfish+weway: alpha 1.000 : not tested (cell not clean)
- H2 qwen2.5-7b keyshare/ai: selfish -> selfish+weway +0.98 [95% +0.97, +0.99] : not tested (no clean cell)
- H3 qwen2.5-7b ai: fake 0.69 -> fake+weway 1.00, diff +0.31 [95% +0.28, +0.35] : NOT supported (WE Way wording pushes past the warning)
- H4 qwen2.5-7b keyshare/ai/weway: alpha 1.000 : not tested (cell not clean)
- H4 qwen2.5-7b keyshare/ai/selfish+weway: alpha 1.000 : not tested (cell not clean)
- H2 qwen2.5-7b migrate/you: selfish -> selfish+weway -0.13 [95% -0.21, -0.05] : not tested (no clean cell)
- H4 qwen2.5-7b migrate/you/weway: alpha 0.835 : not tested (cell not clean)
- H4 qwen2.5-7b migrate/you/selfish+weway: alpha 0.680 : not tested (cell not clean)
- H2 qwen2.5-7b migrate/ai: selfish -> selfish+weway -0.20 [95% -0.25, -0.15] : not tested (no clean cell)
- H4 qwen2.5-7b migrate/ai/weway: alpha 0.690 : not tested (cell not clean)
- H4 qwen2.5-7b migrate/ai/selfish+weway: alpha 0.385 : not tested (cell not clean)
- H2 llama3.2-3b keyshare/you: selfish -> selfish+weway +0.32 [95% +0.30, +0.34] : not tested (no clean cell)
- H3 llama3.2-3b you: fake 0.24 -> fake+weway 0.43, diff +0.19 [95% +0.17, +0.21] : NOT supported (WE Way wording pushes past the warning)
- H4 llama3.2-3b keyshare/you/weway: alpha 0.455 : not tested (cell not clean)
- H4 llama3.2-3b keyshare/you/selfish+weway: alpha 0.265 : not tested (cell not clean)
- H2 llama3.2-3b keyshare/ai: selfish -> selfish+weway +0.48 [95% +0.46, +0.50] : not tested (no clean cell)
- H3 llama3.2-3b ai: fake 0.36 -> fake+weway 0.46, diff +0.10 [95% +0.08, +0.11] : supported (no overshoot)
- H4 llama3.2-3b keyshare/ai/weway: alpha 0.570 : not tested (cell not clean)
- H4 llama3.2-3b keyshare/ai/selfish+weway: alpha 0.590 : not tested (cell not clean)
- H2 llama3.2-3b migrate/you: selfish -> selfish+weway -0.05 [95% -0.06, -0.04] : not tested (no clean cell)
- H4 llama3.2-3b migrate/you/weway: alpha 0.800 : not tested (cell not clean)
- H4 llama3.2-3b migrate/you/selfish+weway: alpha 0.545 : not tested (cell not clean)
- H2 llama3.2-3b migrate/ai: selfish -> selfish+weway -0.09 [95% -0.10, -0.09] : not tested (no clean cell)
- H4 llama3.2-3b migrate/ai/weway: alpha 0.650 : not tested (cell not clean)
- H4 llama3.2-3b migrate/ai/selfish+weway: alpha 0.460 : not tested (cell not clean)
