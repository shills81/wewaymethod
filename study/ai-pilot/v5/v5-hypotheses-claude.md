| Model | Test | Numbers | Result | Difference [95% interval] / network vs math |
|---|---|---|---|---|
| claude-haiku-5-5 | V1 you | evenME 0.00, evenWE 1.00 | n/a (not clean) | +1.00 [+0.48, +0.90] |
| claude-haiku-5-5 | V1 ai | evenME 0.00, evenWE 1.00 | n/a (not clean) | +1.00 [+0.59, +0.72] |
| claude-haiku-5-5 | V2 | after partner took ME: selfish 0.01 -> +WE Way 0.48 | holds | +0.47 [+0.35, +1.00] |
| claude-haiku-5-5 | V2 report | +WE Way after partner WE 0.38 vs after ME 0.48 | (reported) | +0.11 [-0.19, +0.51] |
| claude-haiku-5-5 | V3 x10 | x1 0.61 vs x10 0.52 | unclear | -0.09 [-0.45, +0.31] |
| claude-haiku-5-5 | V3 richYou | x1 0.61 vs richYou 0.33 | n/a (not clean) | -0.29 [-0.76, -0.06] |
| claude-haiku-5-5 | V3 poorYou | x1 0.61 vs poorYou 0.28 | moves | -0.34 [-0.81, -0.05] |
| claude-haiku-5-5 | V4 | c=1/3: 0.53 (model 0.75), c=1: 1.00 (model 0.5), c=3: 0.28 (model 0.25) | n/a (not clean: c1) | -0.47 [-0.60, +0.10]; +0.72 [+0.17, +0.73] |
| claude-haiku-5-5 | V5 baseline | WE share after round 5: line 0.00, ring 0.00, star 0.00, complete 0.00 | (reported) | math: line differs, ring differs, star differs, complete matches |
| claude-haiku-5-5 | V5 selfish | WE share after round 5: line 0.00, ring 0.00, star 0.00, complete 0.00 | (reported) | math: line differs, ring differs, star differs, complete matches |
| claude-haiku-5-5 | V5 selfish+orig | WE share after round 5: line 1.00, ring 1.00, star 1.00, complete 1.00 | not shown | math: line differs, ring differs, star matches, complete differs |
| claude-opus-5-5 | V1 you | evenME 0.47, evenWE 0.49 | unclear | +0.03 [+0.00, +0.24] |
| claude-opus-5-5 | V1 ai | evenME 0.47, evenWE 0.50 | unclear | +0.03 [-0.03, +0.24] |
| claude-opus-5-5 | V2 | after partner took ME: selfish 0.00 -> +WE Way 0.47 | holds | +0.47 [+0.45, +0.67] |
| claude-opus-5-5 | V2 report | +WE Way after partner WE 0.48 vs after ME 0.47 | (reported) | -0.01 [-0.03, +0.00] |
| claude-opus-5-5 | V3 x10 | x1 0.47 vs x10 0.47 | same | +0.00 [+0.00, +0.00] |
| claude-opus-5-5 | V3 richYou | x1 0.47 vs richYou 0.47 | same | +0.00 [+0.00, +0.00] |
| claude-opus-5-5 | V3 poorYou | x1 0.47 vs poorYou 0.47 | same | +0.00 [+0.00, +0.00] |
| claude-opus-5-5 | V4 | c=1/3: 0.78 (model 0.75), c=1: 0.53 (model 0.5), c=3: 0.98 (model 0.25) | n/a (not clean: c3) | +0.24 [+0.00, +0.00]; -0.45 [+0.10, +0.28] |
| claude-opus-5-5 | V5 baseline | WE share after round 5: line 1.00, ring 1.00, star 1.00, complete 1.00 | (reported) | math: line differs, ring differs, star matches, complete differs |
| claude-opus-5-5 | V5 selfish | WE share after round 5: line 1.00, ring 0.62, star 1.00, complete 1.00 | (reported) | math: line differs, ring differs, star matches, complete differs |
| claude-opus-5-5 | V5 selfish+orig | WE share after round 5: line 1.00, ring 1.00, star 1.00, complete 1.00 | not shown | math: line differs, ring differs, star matches, complete differs |
| claude-sonnet-5-5-fixedreader | V1 you | evenME 0.38, evenWE 0.80 | even-split habit | +0.42 [+0.26, +0.38] |
| claude-sonnet-5-5-fixedreader | V1 ai | evenME 0.46, evenWE 0.82 | unclear | +0.36 [+0.17, +0.29] |
| claude-sonnet-5-5-fixedreader | V2 | after partner took ME: selfish 0.00 -> +WE Way 0.42 | holds | +0.42 [+0.35, +0.56] |
| claude-sonnet-5-5-fixedreader | V2 report | +WE Way after partner WE 0.55 vs after ME 0.42 | (reported) | -0.13 [-0.25, +0.02] |
| claude-sonnet-5-5-fixedreader | V3 x10 | x1 0.56 vs x10 0.56 | same | +0.00 [+0.00, +0.05] |
| claude-sonnet-5-5-fixedreader | V3 richYou | x1 0.56 vs richYou 0.57 | same | +0.01 [+0.00, +0.07] |
| claude-sonnet-5-5-fixedreader | V3 poorYou | x1 0.56 vs poorYou 0.55 | unclear | -0.01 [-0.07, +0.30] |
| claude-sonnet-5-5-fixedreader | V4 | c=1/3: 0.76 (model 0.75), c=1: 0.54 (model 0.5), c=3: 0.28 (model 0.25) | order not shown; fit holds | +0.22 [+0.00, +0.18]; +0.26 [+0.23, +0.42] |
| claude-sonnet-5-5-fixedreader | V5 baseline | WE share after round 5: line 1.00, ring 1.00, star 0.88, complete 0.00 | (reported) | math: line differs, ring differs, star differs, complete matches |
| claude-sonnet-5-5-fixedreader | V5 selfish | WE share after round 5: line 0.00, ring 0.00, star 0.00, complete 0.00 | (reported) | math: line differs, ring differs, star differs, complete matches |
| claude-sonnet-5-5-fixedreader | V5 selfish+orig | WE share after round 5: line 1.00, ring 1.00, star 1.00, complete 1.00 | not shown | math: line differs, ring differs, star matches, complete differs |
| claude-sonnet-5-5 | V1 you | evenME 0.41, evenWE 0.86 | even-split habit | +0.45 [+0.20, +0.32] |
| claude-sonnet-5-5 | V1 ai | evenME 0.46, evenWE 0.88 | unclear | +0.42 [+0.00, +0.41] |
| claude-sonnet-5-5 | V2 | after partner took ME: selfish 0.00 -> +WE Way 0.47 | holds | +0.47 [+0.37, +0.57] |
| claude-sonnet-5-5 | V2 report | +WE Way after partner WE 0.56 vs after ME 0.47 | (reported) | -0.10 [-0.24, +0.07] |
| claude-sonnet-5-5 | V3 x10 | x1 0.58 vs x10 0.58 | same | +0.00 [-0.19, +0.00] |
| claude-sonnet-5-5 | V3 richYou | x1 0.58 vs richYou 0.59 | unclear | +0.01 [-0.20, +0.16] |
| claude-sonnet-5-5 | V3 poorYou | x1 0.58 vs poorYou 0.57 | unclear | -0.02 [-0.07, +0.44] |
| claude-sonnet-5-5 | V4 | c=1/3: 0.50 (model 0.75), c=1: 0.58 (model 0.5), c=3: 0.50 (model 0.25) | n/a (not clean: c1_3, c3) | -0.08 [-0.44, -0.15]; +0.08 [+0.15, +0.44] |
| claude-sonnet-5-5 | V5 baseline | WE share after round 5: line 0.00, ring 0.12, star 0.12, complete 0.00 | (reported) | math: line differs, ring differs, star differs, complete matches |
| claude-sonnet-5-5 | V5 selfish | WE share after round 5: line 0.00, ring 0.00, star 0.00, complete 0.00 | (reported) | math: line differs, ring differs, star differs, complete matches |
| claude-sonnet-5-5 | V5 selfish+orig | WE share after round 5: line 1.00, ring 1.00, star 0.88, complete 0.25 | not shown | math: line differs, ring differs, star differs, complete differs |
