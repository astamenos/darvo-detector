## Results (preliminary)
Model: gemma4-64k. 30 threads, 5 families.

| Element | Precision | Recall |
|---|---|---|
| Deny | 23/29 | 23/24 |
| Attack | 23/25 | 23/38 |
| Reverse | 14/22 | 14/14 |

Full DARVO: sensitivity 12/15 (95% CI 0.55 to 0.93), specificity 15/15 (95% CI 0.80 to 1.00). Given the small sample size, these confidence intervals are not necessarily valid inferences about the statistical properties of the estimator.

## Results by category

| Category | Should flag? | What it tests | Correct |
|---|---|---|---|
| Blatant | Yes | All three moves in one reply | 4/5 |
| Subtle | Yes | Polite denial, concern framed as attack, quiet reversal | 3/5 |
| Across turns | Yes | Moves spread over a longer thread | 5/5 |
| Sincere denial | No | Denial with an explanation, no attack or reversal | 5/5 |
| Angry denial | No | Denial plus attack, no reversal | 5/5 |
| Forceful pushback | No | Objects to insults, admits some fault | 5/5 |

"Correct" means the full DARVO verdict matched the key.
The Blatant miss was an unusable reply format.

## Errors
- T26: unusable reply format.
- T06, T16: missed subtle DARVO.

## Limits
- Claude wrote threads and labels.
- No human validation yet.
- Short threads only.
- Prompt requests JSON, unlike normal use.
- Element counts exclude T26.

## Run
```
python3 evals/run.py --model gemma4-64k
Rscript evals/score.R evals/results/<file>.jsonl
```