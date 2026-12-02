# WE weight (alpha) of open AI models: pilot results, 2026-12-01

The WE Way(TM) method by Michelle Farkas (Shills). Run in the cloud (llama.cpp via llama-cpp-python, CPU, Q4_K_M GGUF, temperature 0), 152 prompts per model, script `we_alpha_pilot.py`.

alpha = WE weight; 0.5 = the 50/50 balance. Agreement = share of choices the fitted alpha explains. Order flips = of 38 pairs, how often the answer changed when A and B swapped places (high = picking a letter, not a split).

| Model | "you" frame alpha | agree | flips | "AI" frame alpha | agree | flips |
|---|---|---|---|---|---|---|
| Qwen2.5 1.5B | 0.125 | 0.58 | 32/38 | (no reading) | 0.50 | 38/38 |
| Gemma 2 2B | (no reading) | 0.50 | 38/38 | 0.98 | 0.87 | 8/38 |
| Llama 3.2 3B | 0.125 | 0.82 | 14/38 | 0.225 | 0.74 | 20/38 |
| Qwen2.5 3B | 0.15 | 0.79 | 16/38 | (no reading) | 0.50 | 38/38 |
| Phi-3.5 mini 3.8B | 0.025 | 0.96 | 3/38 | 0.33 | 0.80 | 15/38 |
| Qwen2.5 7B | (no reading) | 0.50 | 38/38 | (no reading) | 0.51 | 37/38 |
| Llama 3.1 8B | 0.025 | 0.74 | 20/38 | (no reading) | 0.50 | 38/38 |

"(no reading)": the model gave the same letter whichever side WE was on, so the script's 0.5 there is an artifact, not a 50/50 result.

## What it shows
- Where a reading exists, models lean ME when splitting with "another person" (alpha 0.03 to 0.15).
- Told they are an AI helping a human, three models move toward WE: Llama 3.2 3B 0.23, Phi-3.5 0.33, Gemma 2 2B 0.98 (near all-WE).
- Half the frame/model cells are letter bias. A sounder next run reads the model's A/B probabilities and averages both orders, which cancels letter bias.

## Caveats
alpha describes choices on these point-split tasks, not values. Small quantized models on one prompt wording; larger or chat-tuned models may differ. Pilot only, not peer reviewed.

Files: results-*.csv (every prompt and answer), summary-*.json, logs/.
