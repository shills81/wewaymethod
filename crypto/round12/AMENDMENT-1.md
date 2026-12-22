# Round 12, amendment 1: the models run in stages

December 22, 2026, before any round-12 answer was collected. AI-drafted by Claude.

The frozen plan (`PREREGISTRATION.md`) is unchanged: same four models, prompts, scenarios, answer counts, tests and analysis. Only the timing changes, because of the API budget.

1. Claude Haiku 5.5 runs first.
2. Claude Sonnet 5.5, Sonnet 5.6 and Opus 5.6 run later, as the budget allows.

Each model's 42 tests are judged on that model alone. Results from an earlier stage will not be used to change the prompts, tests or cutoffs for a later one. Each report will name the models that have not run yet. If a model is dropped, that will be recorded here with the reason.

The workflow now runs only the models listed in `crypto/round12/RUN`.

## Added the same day, still before any answer: where it runs

The plan said the runs go through GitHub Actions. Claude Haiku 5.5 may instead be run on Shills' own laptop with the same script, `we_sign_r12.py`, and the same settings (`claude-haiku-5-5 3 5`), because the saved API key is there. The report will say where each model ran.
