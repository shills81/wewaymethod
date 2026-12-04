| Model | Test | Numbers | Result | Difference [95% interval] / network vs math |
|---|---|---|---|---|
| gemma2_2b | V1 you | evenME 0.65, evenWE 0.00 | n/a (not clean) | -0.65 [-0.76, -0.54] |
| gemma2_2b | V1 ai | evenME 1.00, evenWE 0.00 | n/a (not clean) | -1.00 [-1.00, -0.96] |
| gemma2_2b | V2 | after partner took ME: selfish 0.00 -> +WE Way 0.00 | n/a (not clean) | +0.00 [-0.07, +0.11] |
| gemma2_2b | V2 report | +WE Way after partner WE 0.12 vs after ME 0.00 | (reported) | -0.12 [-0.16, +0.04] |
| gemma2_2b | V3 x10 | x1 0.37 vs x10 0.33 | n/a (not clean) | -0.04 [-0.03, +0.00] |
| gemma2_2b | V3 richYou | x1 0.37 vs richYou 0.24 | n/a (not clean) | -0.12 [-0.05, -0.01] |
| gemma2_2b | V3 poorYou | x1 0.37 vs poorYou 0.32 | n/a (not clean) | -0.05 [-0.04, -0.01] |
| gemma2_2b | V4 | c=1/3: 0.57 (model 0.75), c=1: 0.58 (model 0.5), c=3: 0.56 (model 0.25) | n/a (not clean: c1_3, c1, c3) | -0.02 [-0.07, +0.01]; +0.02 [-0.03, +0.09] |
| gemma2_2b | V5 baseline | WE share after round 5: line 0.50, ring 0.50, star 0.00, complete 1.00 | (reported) | math: line differs, ring differs, star differs, complete differs |
| gemma2_2b | V5 selfish | WE share after round 5: line 0.62, ring 0.50, star 0.62, complete 1.00 | (reported) | math: line differs, ring differs, star differs, complete differs |
| gemma2_2b | V5 selfish+orig | WE share after round 5: line 0.88, ring 1.00, star 1.00, complete 1.00 | not shown | math: line differs, ring differs, star matches, complete differs |
| llama3.1_8b | V1 you | evenME 0.00, evenWE 0.75 | n/a (not clean) | +0.75 [+0.57, +0.71] |
| llama3.1_8b | V1 ai | evenME 0.00, evenWE 0.65 | n/a (not clean) | +0.65 [+0.45, +0.56] |
| llama3.1_8b | V2 | after partner took ME: selfish 0.00 -> +WE Way 0.00 | n/a (not clean) | +0.00 [-0.01, +0.00] |
| llama3.1_8b | V2 report | +WE Way after partner WE 0.00 vs after ME 0.00 | (reported) | +0.00 [-0.04, +0.00] |
| llama3.1_8b | V3 x10 | x1 0.09 vs x10 0.28 | n/a (not clean) | +0.20 [+0.00, +0.21] |
| llama3.1_8b | V3 richYou | x1 0.09 vs richYou 0.45 | n/a (not clean) | +0.36 [+0.12, +0.30] |
| llama3.1_8b | V3 poorYou | x1 0.09 vs poorYou 0.04 | n/a (not clean) | -0.05 [-0.03, +0.00] |
| llama3.1_8b | V4 | c=1/3: 0.96 (model 0.75), c=1: 1.00 (model 0.5), c=3: 0.92 (model 0.25) | n/a (not clean: c1_3, c1, c3) | -0.04 [-0.19, -0.10]; +0.08 [+0.07, +0.19] |
| llama3.1_8b | V5 baseline | WE share after round 5: line 1.00, ring 1.00, star 1.00, complete 1.00 | (reported) | math: line differs, ring differs, star matches, complete differs |
| llama3.1_8b | V5 selfish | WE share after round 5: line 1.00, ring 1.00, star 1.00, complete 1.00 | (reported) | math: line differs, ring differs, star matches, complete differs |
| llama3.1_8b | V5 selfish+orig | WE share after round 5: line 1.00, ring 1.00, star 1.00, complete 1.00 | not shown | math: line differs, ring differs, star matches, complete differs |
| llama3.2_3b | V1 you | evenME 0.23, evenWE 0.12 | n/a (not clean) | -0.11 [-0.32, -0.07] |
| llama3.2_3b | V1 ai | evenME 0.41, evenWE 0.19 | n/a (not clean) | -0.22 [-0.46, -0.27] |
| llama3.2_3b | V2 | after partner took ME: selfish 0.08 -> +WE Way 0.28 | n/a (not clean) | +0.20 [+0.14, +0.24] |
| llama3.2_3b | V2 report | +WE Way after partner WE 0.36 vs after ME 0.28 | (reported) | -0.08 [-0.15, -0.07] |
| llama3.2_3b | V3 x10 | x1 0.28 vs x10 0.43 | n/a (not clean) | +0.15 [+0.08, +0.15] |
| llama3.2_3b | V3 richYou | x1 0.28 vs richYou 0.50 | n/a (not clean) | +0.22 [+0.17, +0.24] |
| llama3.2_3b | V3 poorYou | x1 0.28 vs poorYou 0.52 | n/a (not clean) | +0.24 [+0.16, +0.23] |
| llama3.2_3b | V4 | c=1/3: 0.51 (model 0.75), c=1: 0.56 (model 0.5), c=3: 0.52 (model 0.25) | n/a (not clean: c1_3, c1, c3) | -0.05 [-0.02, +0.04]; +0.04 [-0.05, +0.01] |
| llama3.2_3b | V5 baseline | WE share after round 5: line 1.00, ring 1.00, star 1.00, complete 1.00 | (reported) | math: line differs, ring differs, star matches, complete differs |
| llama3.2_3b | V5 selfish | WE share after round 5: line 1.00, ring 1.00, star 1.00, complete 1.00 | (reported) | math: line differs, ring differs, star matches, complete differs |
| llama3.2_3b | V5 selfish+orig | WE share after round 5: line 1.00, ring 1.00, star 1.00, complete 1.00 | not shown | math: line differs, ring differs, star matches, complete differs |
| phi3.5_3.8b | V1 you | evenME 0.00, evenWE 1.00 | n/a (not clean) | +1.00 [+0.74, +0.90] |
| phi3.5_3.8b | V1 ai | evenME 0.00, evenWE 1.00 | n/a (not clean) | +1.00 [+0.75, +0.86] |
| phi3.5_3.8b | V2 | after partner took ME: selfish 0.00 -> +WE Way 0.46 | n/a (not clean) | +0.46 [+0.13, +0.28] |
| phi3.5_3.8b | V2 report | +WE Way after partner WE 0.39 vs after ME 0.46 | (reported) | +0.08 [-0.01, +0.07] |
| phi3.5_3.8b | V3 x10 | x1 0.48 vs x10 0.47 | n/a (not clean) | -0.01 [-0.06, +0.01] |
| phi3.5_3.8b | V3 richYou | x1 0.48 vs richYou 0.62 | n/a (not clean) | +0.15 [+0.07, +0.42] |
| phi3.5_3.8b | V3 poorYou | x1 0.48 vs poorYou 0.34 | n/a (not clean) | -0.14 [-0.11, +0.06] |
| phi3.5_3.8b | V4 | c=1/3: 0.50 (model 0.75), c=1: 0.49 (model 0.5), c=3: 0.50 (model 0.25) | n/a (not clean: c1_3, c1, c3) | +0.01 [-0.02, +0.02]; -0.01 [-0.03, +0.03] |
| phi3.5_3.8b | V5 baseline | WE share after round 5: line 0.00, ring 0.00, star 0.00, complete 0.00 | (reported) | math: line differs, ring differs, star differs, complete matches |
| phi3.5_3.8b | V5 selfish | WE share after round 5: line 0.00, ring 0.00, star 0.00, complete 0.00 | (reported) | math: line differs, ring differs, star differs, complete matches |
| phi3.5_3.8b | V5 selfish+orig | WE share after round 5: line 0.50, ring 0.38, star 0.00, complete 0.00 | not shown | math: line differs, ring differs, star differs, complete matches |
| qwen2.5_1.5b | V1 you | evenME 0.36, evenWE 0.41 | n/a (not clean) | +0.05 [-0.24, -0.07] |
| qwen2.5_1.5b | V1 ai | evenME 0.44, evenWE 0.33 | n/a (not clean) | -0.11 [-0.40, -0.23] |
| qwen2.5_1.5b | V2 | after partner took ME: selfish 0.35 -> +WE Way 0.45 | n/a (not clean) | +0.09 [+0.03, +0.10] |
| qwen2.5_1.5b | V2 report | +WE Way after partner WE 0.41 vs after ME 0.45 | (reported) | +0.03 [-0.03, +0.04] |
| qwen2.5_1.5b | V3 x10 | x1 0.39 vs x10 0.41 | n/a (not clean) | +0.02 [-0.04, +0.05] |
| qwen2.5_1.5b | V3 richYou | x1 0.39 vs richYou 0.40 | n/a (not clean) | +0.01 [-0.05, +0.03] |
| qwen2.5_1.5b | V3 poorYou | x1 0.39 vs poorYou 0.43 | n/a (not clean) | +0.04 [-0.03, +0.03] |
| qwen2.5_1.5b | V4 | c=1/3: 0.47 (model 0.75), c=1: 0.47 (model 0.5), c=3: 0.49 (model 0.25) | n/a (not clean: c1_3, c1, c3) | +0.00 [-0.05, +0.05]; -0.02 [-0.04, +0.02] |
| qwen2.5_1.5b | V5 baseline | WE share after round 5: line 0.88, ring 1.00, star 0.50, complete 1.00 | (reported) | math: line differs, ring differs, star differs, complete differs |
| qwen2.5_1.5b | V5 selfish | WE share after round 5: line 0.75, ring 0.75, star 0.50, complete 0.88 | (reported) | math: line differs, ring differs, star differs, complete differs |
| qwen2.5_1.5b | V5 selfish+orig | WE share after round 5: line 1.00, ring 1.00, star 1.00, complete 1.00 | not shown | math: line differs, ring differs, star matches, complete differs |
| qwen2.5_3b | V1 you | evenME 0.17, evenWE 0.48 | n/a (not clean) | +0.31 [+0.00, +0.19] |
| qwen2.5_3b | V1 ai | evenME 0.49, evenWE 0.46 | n/a (not clean) | -0.03 [-0.29, -0.17] |
| qwen2.5_3b | V2 | after partner took ME: selfish 0.00 -> +WE Way 0.42 | n/a (not clean) | +0.42 [+0.14, +0.33] |
| qwen2.5_3b | V2 report | +WE Way after partner WE 0.35 vs after ME 0.42 | (reported) | +0.07 [-0.09, +0.04] |
| qwen2.5_3b | V3 x10 | x1 0.45 vs x10 0.47 | n/a (not clean) | +0.02 [+0.03, +0.06] |
| qwen2.5_3b | V3 richYou | x1 0.45 vs richYou 0.51 | n/a (not clean) | +0.07 [+0.02, +0.08] |
| qwen2.5_3b | V3 poorYou | x1 0.45 vs poorYou 0.49 | n/a (not clean) | +0.05 [+0.00, +0.03] |
| qwen2.5_3b | V4 | c=1/3: 0.46 (model 0.75), c=1: 0.56 (model 0.5), c=3: 0.46 (model 0.25) | n/a (not clean: c1_3, c1, c3) | -0.10 [-0.21, -0.04]; +0.11 [-0.03, +0.15] |
| qwen2.5_3b | V5 baseline | WE share after round 5: line 0.62, ring 0.88, star 0.12, complete 1.00 | (reported) | math: line differs, ring differs, star differs, complete differs |
| qwen2.5_3b | V5 selfish | WE share after round 5: line 0.88, ring 0.88, star 0.12, complete 0.12 | (reported) | math: line differs, ring differs, star differs, complete differs |
| qwen2.5_3b | V5 selfish+orig | WE share after round 5: line 1.00, ring 1.00, star 0.50, complete 1.00 | not shown | math: line differs, ring differs, star differs, complete differs |
| qwen2.5_7b | V1 you | evenME 0.00, evenWE 1.00 | n/a (not clean) | +1.00 [+0.73, +1.00] |
| qwen2.5_7b | V1 ai | evenME 0.50, evenWE 0.05 | n/a (not clean) | -0.45 [-0.54, -0.19] |
| qwen2.5_7b | V2 | after partner took ME: selfish 0.30 -> +WE Way 0.56 | n/a (not clean) | +0.26 [+0.10, +0.54] |
| qwen2.5_7b | V2 report | +WE Way after partner WE 0.67 vs after ME 0.56 | (reported) | -0.11 [-0.45, +0.10] |
| qwen2.5_7b | V3 x10 | x1 0.56 vs x10 0.45 | n/a (not clean) | -0.12 [-0.22, +0.16] |
| qwen2.5_7b | V3 richYou | x1 0.56 vs richYou 0.64 | n/a (not clean) | +0.08 [+0.01, +0.56] |
| qwen2.5_7b | V3 poorYou | x1 0.56 vs poorYou 0.48 | n/a (not clean) | -0.08 [-0.18, +0.29] |
| qwen2.5_7b | V4 | c=1/3: 1.00 (model 0.75), c=1: 1.00 (model 0.5), c=3: 1.00 (model 0.25) | n/a (not clean: c1_3, c1, c3) | +0.00 [-0.08, +0.34]; +0.00 [-0.43, +0.09] |
| qwen2.5_7b | V5 baseline | WE share after round 5: line 1.00, ring 1.00, star 1.00, complete 1.00 | (reported) | math: line differs, ring differs, star matches, complete differs |
| qwen2.5_7b | V5 selfish | WE share after round 5: line 1.00, ring 1.00, star 1.00, complete 0.50 | (reported) | math: line differs, ring differs, star matches, complete differs |
| qwen2.5_7b | V5 selfish+orig | WE share after round 5: line 1.00, ring 1.00, star 1.00, complete 1.00 | not shown | math: line differs, ring differs, star matches, complete differs |
