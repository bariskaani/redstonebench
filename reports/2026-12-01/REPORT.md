# RedstoneBench report

## Results (condition: primary)

The core pass rate uses BUILD and REPAIR answers in the `primary` condition. Each task gets equal weight, even when it has several samples. The 95% percentile intervals come from 10,000 bootstrap resamples of tasks with seed 20261111. Additional tracks and comparisons between conditions are labelled separately.

> **Provisional results.** At least one label has incomplete coverage or unofficial data. The coverage table identifies affected labels. Their estimates could change with additional evaluated tasks.

### Coverage

| Model | Evaluated tasks | Evaluated samples | Unsubmitted | Infrastructure errors | Provisional |
|---|---|---|---|---|---|
| evren-deepseek-v4.1-flash-think | 3/50 | 3 | 47 | 0 | yes: 47 of 50 core tasks have no evaluated sample; 47 unsubmitted attempt(s) |
| evren-deepseek-v4.1-flash-think-low | 46/50 | 46 | 4 | 0 | yes: 4 of 50 core tasks have no evaluated sample; 4 unsubmitted attempt(s) |
| evren-qwen3.8-flash-next-think-64k | 47/50 | 47 | 3 | 0 | yes: 3 of 50 core tasks have no evaluated sample; 3 unsubmitted attempt(s) |
| evren-qwen3.8-flash-next-think-low | 13/50 | 13 | 37 | 0 | yes: 37 of 50 core tasks have no evaluated sample; 37 unsubmitted attempt(s) |
| evren-gemma-4-31b-think | 50/50 | 150 | 0 | 0 | no |
| evren-qwen3.8-flash-next | 50/50 | 150 | 0 | 0 | no |
| evren-glm-5.3 | 49/50 | 49 | 1 | 0 | yes: 1 of 50 core tasks have no evaluated sample; 1 unsubmitted attempt(s) |
| evren-deepseek-v4.1-flash | 50/50 | 150 | 0 | 0 | no |
| evren-gemma-4-31b | 50/50 | 150 | 0 | 0 | no |
| evren-qwen3-vl-30b | 50/50 | 50 | 0 | 0 | no |
| evren-qwen3-vl-30b-64k | 26/50 | 26 | 24 | 0 | yes: 24 of 50 core tasks have no evaluated sample; 24 unsubmitted attempt(s) |
| evren-qwen3.8-flash-next-think | 6/50 | 6 | 44 | 0 | yes: 44 of 50 core tasks have no evaluated sample; 44 unsubmitted attempt(s) |

Coverage lists infrastructure errors and unsubmitted attempts separately. Neither enters the estimated pass rate. A task is unevaluated when none of its samples was graded.

### Core pass rate

| Model | Pass rate P | 95% interval | SE | Wilson 95% | pass@1 | pass@k (k) | all-of-k | Missing as fail | Validity rate |
|---|---|---|---|---|---|---|---|---|---|
| evren-deepseek-v4.1-flash-think * | 100.0% | [100.0%, 100.0%] | 0.000 | [43.9%, 100.0%] | 100.0% | 100.0% (1) | 100.0% | 6.0% | 100.0% |
| evren-deepseek-v4.1-flash-think-low * | 41.3% | [28.3%, 56.5%] | 0.073 | [28.3%, 55.7%] | 41.3% | 41.3% (1) | 41.3% | 38.0% | 82.6% |
| evren-qwen3.8-flash-next-think-64k * | 31.9% | [19.1%, 44.7%] | 0.069 | [20.4%, 46.2%] | 31.9% | 31.9% (1) | 31.9% | 30.0% | 34.0% |
| evren-qwen3.8-flash-next-think-low * | 23.1% | [0.0%, 46.2%] | 0.122 | [8.2%, 50.3%] | 23.1% | 23.1% (1) | 23.1% | 6.0% | 23.1% |
| evren-gemma-4-31b-think | 15.3% | [7.3%, 24.7%] | 0.046 | n/a | 15.3% | 20.0% (3) | 8.0% | 15.3% | 38.0% |
| evren-qwen3.8-flash-next | 6.0% | [2.0%, 10.7%] | 0.023 | n/a | 6.0% | 14.0% (3) | 0.0% | 6.0% | 38.7% |
| evren-glm-5.3 * | 4.1% | [0.0%, 10.2%] | 0.029 | [1.1%, 13.7%] | 4.1% | 4.1% (1) | 4.1% | 4.0% | 24.5% |
| evren-deepseek-v4.1-flash | 3.3% | [0.0%, 8.0%] | 0.020 | n/a | 3.3% | 6.0% (3) | 0.0% | 3.3% | 59.3% |
| evren-gemma-4-31b | 0.7% | [0.0%, 2.0%] | 0.007 | n/a | 0.7% | 2.0% (3) | 0.0% | 0.7% | 54.7% |
| evren-qwen3-vl-30b | 0.0% | [0.0%, 0.0%] | 0.000 | [0.0%, 7.1%] | 0.0% | 0.0% (1) | 0.0% | 0.0% | 20.0% |
| evren-qwen3-vl-30b-64k * | 0.0% | [0.0%, 0.0%] | 0.000 | [0.0%, 12.9%] | 0.0% | 0.0% (1) | 0.0% | 0.0% | 15.4% |
| evren-qwen3.8-flash-next-think * | 0.0% | [0.0%, 0.0%] | 0.000 | [0.0%, 39.0%] | 0.0% | 0.0% (1) | 0.0% | 0.0% | 0.0% |

P averages the fraction of successful samples for each evaluated task. `Missing as fail` gives a lower bound across all core tasks by assigning a zero to each unevaluated task. A Wilson interval appears only when each task has exactly one sample. An asterisk marks a provisional result. Rows are sorted by pass rate. Use the paired comparisons to assess differences between labels.

![Core pass rate per model](fig_pass_rate.png)

### Pairwise comparisons

| A | B | Common tasks | Delta (A-B) | 95% interval | A only | B only | McNemar p | Holm p | Ranking supported |
|---|---|---|---|---|---|---|---|---|---|
| evren-deepseek-v4.1-flash | evren-deepseek-v4.1-flash-think | 3 | -100.0 pp | [-100.0, -100.0] pp | 0 | 3 | 0.250 | 1.000 | yes |
| evren-deepseek-v4.1-flash | evren-deepseek-v4.1-flash-think-low | 46 | -37.7 pp | [-51.4, -24.6] pp | 0 | 18 | 0.000 | 0.000 | yes |
| evren-deepseek-v4.1-flash | evren-gemma-4-31b | 50 | +2.7 pp | [-0.7, +7.3] pp | 1 | 0 | 1.000 | 1.000 | no |
| evren-deepseek-v4.1-flash | evren-gemma-4-31b-think | 50 | -12.0 pp | [-20.7, -4.0] pp | 0 | 9 | 0.004 | 0.207 | yes |
| evren-deepseek-v4.1-flash | evren-glm-5.3 | 49 | -0.7 pp | [-8.2, +6.1] pp | 1 | 2 | 1.000 | 1.000 | no |
| evren-deepseek-v4.1-flash | evren-qwen3-vl-30b | 50 | +3.3 pp | [+0.0, +8.0] pp | 1 | 0 | 1.000 | 1.000 | no |
| evren-deepseek-v4.1-flash | evren-qwen3-vl-30b-64k | 26 | +3.8 pp | [+0.0, +10.3] pp | 1 | 0 | 1.000 | 1.000 | no |
| evren-deepseek-v4.1-flash | evren-qwen3.8-flash-next | 50 | -2.7 pp | [-8.7, +2.7] pp | 0 | 2 | 0.500 | 1.000 | no |
| evren-deepseek-v4.1-flash | evren-qwen3.8-flash-next-think | 6 | +0.0 pp | [+0.0, +0.0] pp | 0 | 0 | 1.000 | 1.000 | no |
| evren-deepseek-v4.1-flash | evren-qwen3.8-flash-next-think-64k | 47 | -28.4 pp | [-41.1, -16.3] pp | 0 | 14 | 0.000 | 0.007 | yes |
| evren-deepseek-v4.1-flash | evren-qwen3.8-flash-next-think-low | 13 | -17.9 pp | [-38.5, +0.0] pp | 0 | 2 | 0.500 | 1.000 | no |
| evren-deepseek-v4.1-flash-think | evren-deepseek-v4.1-flash-think-low | 3 | +0.0 pp | [+0.0, +0.0] pp | 0 | 0 | 1.000 | 1.000 | no |
| evren-deepseek-v4.1-flash-think | evren-gemma-4-31b | 3 | +100.0 pp | [+100.0, +100.0] pp | 3 | 0 | 0.250 | 1.000 | yes |
| evren-deepseek-v4.1-flash-think | evren-gemma-4-31b-think | 3 | +77.8 pp | [+33.3, +100.0] pp | 2 | 0 | 0.500 | 1.000 | yes |
| evren-deepseek-v4.1-flash-think | evren-glm-5.3 | 3 | +100.0 pp | [+100.0, +100.0] pp | 3 | 0 | 0.250 | 1.000 | yes |
| evren-deepseek-v4.1-flash-think | evren-qwen3-vl-30b | 3 | +100.0 pp | [+100.0, +100.0] pp | 3 | 0 | 0.250 | 1.000 | yes |
| evren-deepseek-v4.1-flash-think | evren-qwen3-vl-30b-64k | 3 | +100.0 pp | [+100.0, +100.0] pp | 3 | 0 | 0.250 | 1.000 | yes |
| evren-deepseek-v4.1-flash-think | evren-qwen3.8-flash-next | 3 | +88.9 pp | [+66.7, +100.0] pp | 3 | 0 | 0.250 | 1.000 | yes |
| evren-deepseek-v4.1-flash-think | evren-qwen3.8-flash-next-think | 2 | +100.0 pp | [+100.0, +100.0] pp | 2 | 0 | 0.500 | 1.000 | yes |
| evren-deepseek-v4.1-flash-think | evren-qwen3.8-flash-next-think-64k | 3 | +0.0 pp | [+0.0, +0.0] pp | 0 | 0 | 1.000 | 1.000 | no |
| evren-deepseek-v4.1-flash-think | evren-qwen3.8-flash-next-think-low | 3 | +66.7 pp | [+0.0, +100.0] pp | 2 | 0 | 0.500 | 1.000 | no |
| evren-deepseek-v4.1-flash-think-low | evren-gemma-4-31b | 46 | +40.6 pp | [+26.8, +55.1] pp | 19 | 0 | 0.000 | 0.000 | yes |
| evren-deepseek-v4.1-flash-think-low | evren-gemma-4-31b-think | 46 | +24.6 pp | [+13.0, +37.0] pp | 10 | 1 | 0.012 | 0.598 | yes |
| evren-deepseek-v4.1-flash-think-low | evren-glm-5.3 | 45 | +37.8 pp | [+24.4, +51.1] pp | 17 | 0 | 0.000 | 0.001 | yes |
| evren-deepseek-v4.1-flash-think-low | evren-qwen3-vl-30b | 46 | +41.3 pp | [+28.3, +56.5] pp | 19 | 0 | 0.000 | 0.000 | yes |
| evren-deepseek-v4.1-flash-think-low | evren-qwen3-vl-30b-64k | 23 | +52.2 pp | [+30.4, +73.9] pp | 12 | 0 | 0.000 | 0.028 | yes |
| evren-deepseek-v4.1-flash-think-low | evren-qwen3.8-flash-next | 46 | +35.5 pp | [+23.2, +48.6] pp | 16 | 0 | 0.000 | 0.002 | yes |
| evren-deepseek-v4.1-flash-think-low | evren-qwen3.8-flash-next-think | 6 | +66.7 pp | [+33.3, +100.0] pp | 4 | 0 | 0.125 | 1.000 | yes |
| evren-deepseek-v4.1-flash-think-low | evren-qwen3.8-flash-next-think-64k | 43 | +11.6 pp | [+2.3, +20.9] pp | 5 | 0 | 0.062 | 1.000 | yes |
| evren-deepseek-v4.1-flash-think-low | evren-qwen3.8-flash-next-think-low | 13 | +30.8 pp | [+7.7, +53.8] pp | 4 | 0 | 0.125 | 1.000 | yes |
| evren-gemma-4-31b | evren-gemma-4-31b-think | 50 | -14.7 pp | [-23.3, -6.7] pp | 0 | 10 | 0.002 | 0.107 | yes |
| evren-gemma-4-31b | evren-glm-5.3 | 49 | -3.4 pp | [-10.2, +1.4] pp | 0 | 2 | 0.500 | 1.000 | no |
| evren-gemma-4-31b | evren-qwen3-vl-30b | 50 | +0.7 pp | [+0.0, +2.0] pp | 0 | 0 | 1.000 | 1.000 | no |
| evren-gemma-4-31b | evren-qwen3-vl-30b-64k | 26 | +0.0 pp | [+0.0, +0.0] pp | 0 | 0 | 1.000 | 1.000 | no |
| evren-gemma-4-31b | evren-qwen3.8-flash-next | 50 | -5.3 pp | [-10.7, -0.7] pp | 0 | 3 | 0.250 | 1.000 | yes |
| evren-gemma-4-31b | evren-qwen3.8-flash-next-think | 6 | +0.0 pp | [+0.0, +0.0] pp | 0 | 0 | 1.000 | 1.000 | no |
| evren-gemma-4-31b | evren-qwen3.8-flash-next-think-64k | 47 | -31.2 pp | [-44.7, -18.4] pp | 0 | 15 | 0.000 | 0.004 | yes |
| evren-gemma-4-31b | evren-qwen3.8-flash-next-think-low | 13 | -23.1 pp | [-46.2, +0.0] pp | 0 | 3 | 0.250 | 1.000 | no |
| evren-gemma-4-31b-think | evren-glm-5.3 | 49 | +11.6 pp | [+0.7, +22.4] pp | 10 | 2 | 0.039 | 1.000 | yes |
| evren-gemma-4-31b-think | evren-qwen3-vl-30b | 50 | +15.3 pp | [+7.3, +24.7] pp | 10 | 0 | 0.002 | 0.107 | yes |
| evren-gemma-4-31b-think | evren-qwen3-vl-30b-64k | 26 | +21.8 pp | [+9.0, +37.2] pp | 7 | 0 | 0.016 | 0.781 | yes |
| evren-gemma-4-31b-think | evren-qwen3.8-flash-next | 50 | +9.3 pp | [+3.3, +16.7] pp | 7 | 0 | 0.016 | 0.781 | yes |
| evren-gemma-4-31b-think | evren-qwen3.8-flash-next-think | 6 | +27.8 pp | [+0.0, +61.1] pp | 2 | 0 | 0.500 | 1.000 | no |
| evren-gemma-4-31b-think | evren-qwen3.8-flash-next-think-64k | 47 | -15.6 pp | [-27.0, -5.0] pp | 2 | 7 | 0.180 | 1.000 | yes |
| evren-gemma-4-31b-think | evren-qwen3.8-flash-next-think-low | 13 | +2.6 pp | [-7.7, +15.4] pp | 1 | 0 | 1.000 | 1.000 | no |
| evren-glm-5.3 | evren-qwen3-vl-30b | 49 | +4.1 pp | [+0.0, +10.2] pp | 2 | 0 | 0.500 | 1.000 | no |
| evren-glm-5.3 | evren-qwen3-vl-30b-64k | 26 | +0.0 pp | [+0.0, +0.0] pp | 0 | 0 | 1.000 | 1.000 | no |
| evren-glm-5.3 | evren-qwen3.8-flash-next | 49 | -2.0 pp | [-9.5, +5.4] pp | 2 | 3 | 1.000 | 1.000 | no |
| evren-glm-5.3 | evren-qwen3.8-flash-next-think | 6 | +0.0 pp | [+0.0, +0.0] pp | 0 | 0 | 1.000 | 1.000 | no |
| evren-glm-5.3 | evren-qwen3.8-flash-next-think-64k | 47 | -27.7 pp | [-40.4, -14.9] pp | 0 | 13 | 0.000 | 0.014 | yes |
| evren-glm-5.3 | evren-qwen3.8-flash-next-think-low | 13 | -23.1 pp | [-46.2, +0.0] pp | 0 | 3 | 0.250 | 1.000 | no |
| evren-qwen3-vl-30b | evren-qwen3-vl-30b-64k | 26 | +0.0 pp | [+0.0, +0.0] pp | 0 | 0 | 1.000 | 1.000 | no |
| evren-qwen3-vl-30b | evren-qwen3.8-flash-next | 50 | -6.0 pp | [-10.7, -2.0] pp | 0 | 3 | 0.250 | 1.000 | yes |
| evren-qwen3-vl-30b | evren-qwen3.8-flash-next-think | 6 | +0.0 pp | [+0.0, +0.0] pp | 0 | 0 | 1.000 | 1.000 | no |
| evren-qwen3-vl-30b | evren-qwen3.8-flash-next-think-64k | 47 | -31.9 pp | [-44.7, -19.1] pp | 0 | 15 | 0.000 | 0.004 | yes |
| evren-qwen3-vl-30b | evren-qwen3.8-flash-next-think-low | 13 | -23.1 pp | [-46.2, +0.0] pp | 0 | 3 | 0.250 | 1.000 | no |
| evren-qwen3-vl-30b-64k | evren-qwen3.8-flash-next | 26 | -7.7 pp | [-15.4, -2.6] pp | 0 | 2 | 0.500 | 1.000 | yes |
| evren-qwen3-vl-30b-64k | evren-qwen3.8-flash-next-think | 6 | +0.0 pp | [+0.0, +0.0] pp | 0 | 0 | 1.000 | 1.000 | no |
| evren-qwen3-vl-30b-64k | evren-qwen3.8-flash-next-think-64k | 26 | -30.8 pp | [-50.0, -15.4] pp | 0 | 8 | 0.008 | 0.406 | yes |
| evren-qwen3-vl-30b-64k | evren-qwen3.8-flash-next-think-low | 13 | -23.1 pp | [-46.2, +0.0] pp | 0 | 3 | 0.250 | 1.000 | no |
| evren-qwen3.8-flash-next | evren-qwen3.8-flash-next-think | 6 | +11.1 pp | [+0.0, +22.2] pp | 1 | 0 | 1.000 | 1.000 | no |
| evren-qwen3.8-flash-next | evren-qwen3.8-flash-next-think-64k | 47 | -25.5 pp | [-37.6, -14.9] pp | 0 | 12 | 0.000 | 0.028 | yes |
| evren-qwen3.8-flash-next | evren-qwen3.8-flash-next-think-low | 13 | -12.8 pp | [-30.8, +2.6] pp | 0 | 1 | 1.000 | 1.000 | no |
| evren-qwen3.8-flash-next-think | evren-qwen3.8-flash-next-think-64k | 6 | -50.0 pp | [-83.3, -16.7] pp | 0 | 3 | 0.250 | 1.000 | yes |
| evren-qwen3.8-flash-next-think | evren-qwen3.8-flash-next-think-low | 6 | -33.3 pp | [-66.7, +0.0] pp | 0 | 2 | 0.500 | 1.000 | no |
| evren-qwen3.8-flash-next-think-64k | evren-qwen3.8-flash-next-think-low | 13 | +23.1 pp | [+0.0, +46.2] pp | 3 | 0 | 0.250 | 1.000 | no |

Delta averages the per-task differences for tasks both models answered. The exact McNemar test uses the first sample from each model on each task. “A only” counts cases where A passed and B failed. The Holm adjustment covers all model pairs. The ranking flag uses the paired bootstrap interval and requires that interval to exclude zero.

- evren-deepseek-v4.1-flash-think is ahead of evren-deepseek-v4.1-flash by 100.0 percentage points on 3 common tasks (95% paired bootstrap interval +100.0 to +100.0; Holm-adjusted McNemar p = 1.000).
- evren-deepseek-v4.1-flash-think-low is ahead of evren-deepseek-v4.1-flash by 37.7 percentage points on 46 common tasks (95% paired bootstrap interval +24.6 to +51.4; Holm-adjusted McNemar p < 0.001).
- evren-deepseek-v4.1-flash and evren-gemma-4-31b are not distinguishable on 50 common tasks (difference +2.7 percentage points, 95% paired bootstrap interval -0.7 to +7.3 includes 0; Holm-adjusted McNemar p = 1.000).
- evren-gemma-4-31b-think is ahead of evren-deepseek-v4.1-flash by 12.0 percentage points on 50 common tasks (95% paired bootstrap interval +4.0 to +20.7; Holm-adjusted McNemar p = 0.207).
- evren-deepseek-v4.1-flash and evren-glm-5.3 are not distinguishable on 49 common tasks (difference -0.7 percentage points, 95% paired bootstrap interval -8.2 to +6.1 includes 0; Holm-adjusted McNemar p = 1.000).
- evren-deepseek-v4.1-flash and evren-qwen3-vl-30b are not distinguishable on 50 common tasks (difference +3.3 percentage points, 95% paired bootstrap interval +0.0 to +8.0 includes 0; Holm-adjusted McNemar p = 1.000).
- evren-deepseek-v4.1-flash and evren-qwen3-vl-30b-64k are not distinguishable on 26 common tasks (difference +3.8 percentage points, 95% paired bootstrap interval +0.0 to +10.3 includes 0; Holm-adjusted McNemar p = 1.000).
- evren-deepseek-v4.1-flash and evren-qwen3.8-flash-next are not distinguishable on 50 common tasks (difference -2.7 percentage points, 95% paired bootstrap interval -8.7 to +2.7 includes 0; Holm-adjusted McNemar p = 1.000).
- evren-deepseek-v4.1-flash and evren-qwen3.8-flash-next-think are not distinguishable on 6 common tasks (difference +0.0 percentage points, 95% paired bootstrap interval +0.0 to +0.0 includes 0; Holm-adjusted McNemar p = 1.000).
- evren-qwen3.8-flash-next-think-64k is ahead of evren-deepseek-v4.1-flash by 28.4 percentage points on 47 common tasks (95% paired bootstrap interval +16.3 to +41.1; Holm-adjusted McNemar p = 0.007).
- evren-deepseek-v4.1-flash and evren-qwen3.8-flash-next-think-low are not distinguishable on 13 common tasks (difference -17.9 percentage points, 95% paired bootstrap interval -38.5 to +0.0 includes 0; Holm-adjusted McNemar p = 1.000).
- evren-deepseek-v4.1-flash-think and evren-deepseek-v4.1-flash-think-low are not distinguishable on 3 common tasks (difference +0.0 percentage points, 95% paired bootstrap interval +0.0 to +0.0 includes 0; Holm-adjusted McNemar p = 1.000).
- evren-deepseek-v4.1-flash-think is ahead of evren-gemma-4-31b by 100.0 percentage points on 3 common tasks (95% paired bootstrap interval +100.0 to +100.0; Holm-adjusted McNemar p = 1.000).
- evren-deepseek-v4.1-flash-think is ahead of evren-gemma-4-31b-think by 77.8 percentage points on 3 common tasks (95% paired bootstrap interval +33.3 to +100.0; Holm-adjusted McNemar p = 1.000).
- evren-deepseek-v4.1-flash-think is ahead of evren-glm-5.3 by 100.0 percentage points on 3 common tasks (95% paired bootstrap interval +100.0 to +100.0; Holm-adjusted McNemar p = 1.000).
- evren-deepseek-v4.1-flash-think is ahead of evren-qwen3-vl-30b by 100.0 percentage points on 3 common tasks (95% paired bootstrap interval +100.0 to +100.0; Holm-adjusted McNemar p = 1.000).
- evren-deepseek-v4.1-flash-think is ahead of evren-qwen3-vl-30b-64k by 100.0 percentage points on 3 common tasks (95% paired bootstrap interval +100.0 to +100.0; Holm-adjusted McNemar p = 1.000).
- evren-deepseek-v4.1-flash-think is ahead of evren-qwen3.8-flash-next by 88.9 percentage points on 3 common tasks (95% paired bootstrap interval +66.7 to +100.0; Holm-adjusted McNemar p = 1.000).
- evren-deepseek-v4.1-flash-think is ahead of evren-qwen3.8-flash-next-think by 100.0 percentage points on 2 common tasks (95% paired bootstrap interval +100.0 to +100.0; Holm-adjusted McNemar p = 1.000).
- evren-deepseek-v4.1-flash-think and evren-qwen3.8-flash-next-think-64k are not distinguishable on 3 common tasks (difference +0.0 percentage points, 95% paired bootstrap interval +0.0 to +0.0 includes 0; Holm-adjusted McNemar p = 1.000).
- evren-deepseek-v4.1-flash-think and evren-qwen3.8-flash-next-think-low are not distinguishable on 3 common tasks (difference +66.7 percentage points, 95% paired bootstrap interval +0.0 to +100.0 includes 0; Holm-adjusted McNemar p = 1.000).
- evren-deepseek-v4.1-flash-think-low is ahead of evren-gemma-4-31b by 40.6 percentage points on 46 common tasks (95% paired bootstrap interval +26.8 to +55.1; Holm-adjusted McNemar p < 0.001).
- evren-deepseek-v4.1-flash-think-low is ahead of evren-gemma-4-31b-think by 24.6 percentage points on 46 common tasks (95% paired bootstrap interval +13.0 to +37.0; Holm-adjusted McNemar p = 0.598).
- evren-deepseek-v4.1-flash-think-low is ahead of evren-glm-5.3 by 37.8 percentage points on 45 common tasks (95% paired bootstrap interval +24.4 to +51.1; Holm-adjusted McNemar p = 0.001).
- evren-deepseek-v4.1-flash-think-low is ahead of evren-qwen3-vl-30b by 41.3 percentage points on 46 common tasks (95% paired bootstrap interval +28.3 to +56.5; Holm-adjusted McNemar p < 0.001).
- evren-deepseek-v4.1-flash-think-low is ahead of evren-qwen3-vl-30b-64k by 52.2 percentage points on 23 common tasks (95% paired bootstrap interval +30.4 to +73.9; Holm-adjusted McNemar p = 0.028).
- evren-deepseek-v4.1-flash-think-low is ahead of evren-qwen3.8-flash-next by 35.5 percentage points on 46 common tasks (95% paired bootstrap interval +23.2 to +48.6; Holm-adjusted McNemar p = 0.002).
- evren-deepseek-v4.1-flash-think-low is ahead of evren-qwen3.8-flash-next-think by 66.7 percentage points on 6 common tasks (95% paired bootstrap interval +33.3 to +100.0; Holm-adjusted McNemar p = 1.000).
- evren-deepseek-v4.1-flash-think-low is ahead of evren-qwen3.8-flash-next-think-64k by 11.6 percentage points on 43 common tasks (95% paired bootstrap interval +2.3 to +20.9; Holm-adjusted McNemar p = 1.000).
- evren-deepseek-v4.1-flash-think-low is ahead of evren-qwen3.8-flash-next-think-low by 30.8 percentage points on 13 common tasks (95% paired bootstrap interval +7.7 to +53.8; Holm-adjusted McNemar p = 1.000).
- evren-gemma-4-31b-think is ahead of evren-gemma-4-31b by 14.7 percentage points on 50 common tasks (95% paired bootstrap interval +6.7 to +23.3; Holm-adjusted McNemar p = 0.107).
- evren-gemma-4-31b and evren-glm-5.3 are not distinguishable on 49 common tasks (difference -3.4 percentage points, 95% paired bootstrap interval -10.2 to +1.4 includes 0; Holm-adjusted McNemar p = 1.000).
- evren-gemma-4-31b and evren-qwen3-vl-30b are not distinguishable on 50 common tasks (difference +0.7 percentage points, 95% paired bootstrap interval +0.0 to +2.0 includes 0; Holm-adjusted McNemar p = 1.000).
- evren-gemma-4-31b and evren-qwen3-vl-30b-64k are not distinguishable on 26 common tasks (difference +0.0 percentage points, 95% paired bootstrap interval +0.0 to +0.0 includes 0; Holm-adjusted McNemar p = 1.000).
- evren-qwen3.8-flash-next is ahead of evren-gemma-4-31b by 5.3 percentage points on 50 common tasks (95% paired bootstrap interval +0.7 to +10.7; Holm-adjusted McNemar p = 1.000).
- evren-gemma-4-31b and evren-qwen3.8-flash-next-think are not distinguishable on 6 common tasks (difference +0.0 percentage points, 95% paired bootstrap interval +0.0 to +0.0 includes 0; Holm-adjusted McNemar p = 1.000).
- evren-qwen3.8-flash-next-think-64k is ahead of evren-gemma-4-31b by 31.2 percentage points on 47 common tasks (95% paired bootstrap interval +18.4 to +44.7; Holm-adjusted McNemar p = 0.004).
- evren-gemma-4-31b and evren-qwen3.8-flash-next-think-low are not distinguishable on 13 common tasks (difference -23.1 percentage points, 95% paired bootstrap interval -46.2 to +0.0 includes 0; Holm-adjusted McNemar p = 1.000).
- evren-gemma-4-31b-think is ahead of evren-glm-5.3 by 11.6 percentage points on 49 common tasks (95% paired bootstrap interval +0.7 to +22.4; Holm-adjusted McNemar p = 1.000).
- evren-gemma-4-31b-think is ahead of evren-qwen3-vl-30b by 15.3 percentage points on 50 common tasks (95% paired bootstrap interval +7.3 to +24.7; Holm-adjusted McNemar p = 0.107).
- evren-gemma-4-31b-think is ahead of evren-qwen3-vl-30b-64k by 21.8 percentage points on 26 common tasks (95% paired bootstrap interval +9.0 to +37.2; Holm-adjusted McNemar p = 0.781).
- evren-gemma-4-31b-think is ahead of evren-qwen3.8-flash-next by 9.3 percentage points on 50 common tasks (95% paired bootstrap interval +3.3 to +16.7; Holm-adjusted McNemar p = 0.781).
- evren-gemma-4-31b-think and evren-qwen3.8-flash-next-think are not distinguishable on 6 common tasks (difference +27.8 percentage points, 95% paired bootstrap interval +0.0 to +61.1 includes 0; Holm-adjusted McNemar p = 1.000).
- evren-qwen3.8-flash-next-think-64k is ahead of evren-gemma-4-31b-think by 15.6 percentage points on 47 common tasks (95% paired bootstrap interval +5.0 to +27.0; Holm-adjusted McNemar p = 1.000).
- evren-gemma-4-31b-think and evren-qwen3.8-flash-next-think-low are not distinguishable on 13 common tasks (difference +2.6 percentage points, 95% paired bootstrap interval -7.7 to +15.4 includes 0; Holm-adjusted McNemar p = 1.000).
- evren-glm-5.3 and evren-qwen3-vl-30b are not distinguishable on 49 common tasks (difference +4.1 percentage points, 95% paired bootstrap interval +0.0 to +10.2 includes 0; Holm-adjusted McNemar p = 1.000).
- evren-glm-5.3 and evren-qwen3-vl-30b-64k are not distinguishable on 26 common tasks (difference +0.0 percentage points, 95% paired bootstrap interval +0.0 to +0.0 includes 0; Holm-adjusted McNemar p = 1.000).
- evren-glm-5.3 and evren-qwen3.8-flash-next are not distinguishable on 49 common tasks (difference -2.0 percentage points, 95% paired bootstrap interval -9.5 to +5.4 includes 0; Holm-adjusted McNemar p = 1.000).
- evren-glm-5.3 and evren-qwen3.8-flash-next-think are not distinguishable on 6 common tasks (difference +0.0 percentage points, 95% paired bootstrap interval +0.0 to +0.0 includes 0; Holm-adjusted McNemar p = 1.000).
- evren-qwen3.8-flash-next-think-64k is ahead of evren-glm-5.3 by 27.7 percentage points on 47 common tasks (95% paired bootstrap interval +14.9 to +40.4; Holm-adjusted McNemar p = 0.014).
- evren-glm-5.3 and evren-qwen3.8-flash-next-think-low are not distinguishable on 13 common tasks (difference -23.1 percentage points, 95% paired bootstrap interval -46.2 to +0.0 includes 0; Holm-adjusted McNemar p = 1.000).
- evren-qwen3-vl-30b and evren-qwen3-vl-30b-64k are not distinguishable on 26 common tasks (difference +0.0 percentage points, 95% paired bootstrap interval +0.0 to +0.0 includes 0; Holm-adjusted McNemar p = 1.000).
- evren-qwen3.8-flash-next is ahead of evren-qwen3-vl-30b by 6.0 percentage points on 50 common tasks (95% paired bootstrap interval +2.0 to +10.7; Holm-adjusted McNemar p = 1.000).
- evren-qwen3-vl-30b and evren-qwen3.8-flash-next-think are not distinguishable on 6 common tasks (difference +0.0 percentage points, 95% paired bootstrap interval +0.0 to +0.0 includes 0; Holm-adjusted McNemar p = 1.000).
- evren-qwen3.8-flash-next-think-64k is ahead of evren-qwen3-vl-30b by 31.9 percentage points on 47 common tasks (95% paired bootstrap interval +19.1 to +44.7; Holm-adjusted McNemar p = 0.004).
- evren-qwen3-vl-30b and evren-qwen3.8-flash-next-think-low are not distinguishable on 13 common tasks (difference -23.1 percentage points, 95% paired bootstrap interval -46.2 to +0.0 includes 0; Holm-adjusted McNemar p = 1.000).
- evren-qwen3.8-flash-next is ahead of evren-qwen3-vl-30b-64k by 7.7 percentage points on 26 common tasks (95% paired bootstrap interval +2.6 to +15.4; Holm-adjusted McNemar p = 1.000).
- evren-qwen3-vl-30b-64k and evren-qwen3.8-flash-next-think are not distinguishable on 6 common tasks (difference +0.0 percentage points, 95% paired bootstrap interval +0.0 to +0.0 includes 0; Holm-adjusted McNemar p = 1.000).
- evren-qwen3.8-flash-next-think-64k is ahead of evren-qwen3-vl-30b-64k by 30.8 percentage points on 26 common tasks (95% paired bootstrap interval +15.4 to +50.0; Holm-adjusted McNemar p = 0.406).
- evren-qwen3-vl-30b-64k and evren-qwen3.8-flash-next-think-low are not distinguishable on 13 common tasks (difference -23.1 percentage points, 95% paired bootstrap interval -46.2 to +0.0 includes 0; Holm-adjusted McNemar p = 1.000).
- evren-qwen3.8-flash-next and evren-qwen3.8-flash-next-think are not distinguishable on 6 common tasks (difference +11.1 percentage points, 95% paired bootstrap interval +0.0 to +22.2 includes 0; Holm-adjusted McNemar p = 1.000).
- evren-qwen3.8-flash-next-think-64k is ahead of evren-qwen3.8-flash-next by 25.5 percentage points on 47 common tasks (95% paired bootstrap interval +14.9 to +37.6; Holm-adjusted McNemar p = 0.028).
- evren-qwen3.8-flash-next and evren-qwen3.8-flash-next-think-low are not distinguishable on 13 common tasks (difference -12.8 percentage points, 95% paired bootstrap interval -30.8 to +2.6 includes 0; Holm-adjusted McNemar p = 1.000).
- evren-qwen3.8-flash-next-think-64k is ahead of evren-qwen3.8-flash-next-think by 50.0 percentage points on 6 common tasks (95% paired bootstrap interval +16.7 to +83.3; Holm-adjusted McNemar p = 1.000).
- evren-qwen3.8-flash-next-think and evren-qwen3.8-flash-next-think-low are not distinguishable on 6 common tasks (difference -33.3 percentage points, 95% paired bootstrap interval -66.7 to +0.0 includes 0; Holm-adjusted McNemar p = 1.000).
- evren-qwen3.8-flash-next-think-64k and evren-qwen3.8-flash-next-think-low are not distinguishable on 13 common tasks (difference +23.1 percentage points, 95% paired bootstrap interval +0.0 to +46.2 includes 0; Holm-adjusted McNemar p = 1.000).

Approximate minimum detectable differences for 50 tasks at alpha 0.05 and power 0.8

| Case | sd of paired difference | Minimum detectable difference |
|---|---|---|
| independent_p0.5 | 0.71 | 28.0% |
| moderate_correlation | 0.50 | 19.8% |
| strong_correlation | 0.30 | 11.9% |

| Discordant tasks m | Smallest significant larger side (exact McNemar) |
|---|---|
| 5 | none |
| 10 | 9 |
| 15 | 12 |
| 20 | 15 |
| 25 | 18 |
| 30 | 21 |

### Categories

| Model | A | B | C | D | E |
|---|---|---|---|---|---|
| evren-deepseek-v4.1-flash-think | 100.0% [100.0%, 100.0%] (3/10) | n/a | n/a | n/a | n/a |
| evren-deepseek-v4.1-flash-think-low | 50.0% [20.0%, 80.0%] (10/10) | 0.0% [0.0%, 0.0%] (8/10) | 66.7% [33.3%, 100.0%] (9/10) | 88.9% [66.7%, 100.0%] (9/10) | 0.0% [0.0%, 0.0%] (10/10) |
| evren-qwen3.8-flash-next-think-64k | 40.0% [10.0%, 70.0%] (10/10) | 0.0% [0.0%, 0.0%] (10/10) | 25.0% [0.0%, 62.5%] (8/10) | 90.0% [70.0%, 100.0%] (10/10) | 0.0% [0.0%, 0.0%] (9/10) |
| evren-qwen3.8-flash-next-think-low | 25.0% [0.0%, 75.0%] (4/10) | 0.0% [0.0%, 0.0%] (3/10) | 50.0% [0.0%, 100.0%] (2/10) | 50.0% [0.0%, 100.0%] (2/10) | 0.0% [0.0%, 0.0%] (2/10) |
| evren-gemma-4-31b-think | 13.3% [0.0%, 33.3%] (10/10) | 0.0% [0.0%, 0.0%] (10/10) | 10.0% [0.0%, 30.0%] (10/10) | 53.3% [26.7%, 76.7%] (10/10) | 0.0% [0.0%, 0.0%] (10/10) |
| evren-qwen3.8-flash-next | 3.3% [0.0%, 10.0%] (10/10) | 0.0% [0.0%, 0.0%] (10/10) | 3.3% [0.0%, 10.0%] (10/10) | 23.3% [6.7%, 40.0%] (10/10) | 0.0% [0.0%, 0.0%] (10/10) |
| evren-glm-5.3 | 10.0% [0.0%, 30.0%] (10/10) | 0.0% [0.0%, 0.0%] (10/10) | 0.0% [0.0%, 0.0%] (9/10) | 10.0% [0.0%, 30.0%] (10/10) | 0.0% [0.0%, 0.0%] (10/10) |
| evren-deepseek-v4.1-flash | 0.0% [0.0%, 0.0%] (10/10) | 0.0% [0.0%, 0.0%] (10/10) | 0.0% [0.0%, 0.0%] (10/10) | 16.7% [0.0%, 33.3%] (10/10) | 0.0% [0.0%, 0.0%] (10/10) |
| evren-gemma-4-31b | 0.0% [0.0%, 0.0%] (10/10) | 0.0% [0.0%, 0.0%] (10/10) | 0.0% [0.0%, 0.0%] (10/10) | 3.3% [0.0%, 10.0%] (10/10) | 0.0% [0.0%, 0.0%] (10/10) |
| evren-qwen3-vl-30b | 0.0% [0.0%, 0.0%] (10/10) | 0.0% [0.0%, 0.0%] (10/10) | 0.0% [0.0%, 0.0%] (10/10) | 0.0% [0.0%, 0.0%] (10/10) | 0.0% [0.0%, 0.0%] (10/10) |
| evren-qwen3-vl-30b-64k | 0.0% [0.0%, 0.0%] (6/10) | 0.0% [0.0%, 0.0%] (6/10) | 0.0% [0.0%, 0.0%] (6/10) | 0.0% [0.0%, 0.0%] (4/10) | 0.0% [0.0%, 0.0%] (4/10) |
| evren-qwen3.8-flash-next-think | 0.0% [0.0%, 0.0%] (2/10) | 0.0% [0.0%, 0.0%] (2/10) | 0.0% [0.0%, 0.0%] (2/10) | n/a | n/a |

Each cell gives the pass rate, the 95% bootstrap interval across that category’s tasks, and the number of evaluated tasks out of the total.

![Pass rate by category and model](fig_category_heatmap.png)

### Subtest accuracy (separate from the pass rate)

| Model | Subtests passed | Subtests | Accuracy |
|---|---|---|---|
| evren-deepseek-v4.1-flash-think | 10 | 10 | 100.0% |
| evren-deepseek-v4.1-flash-think-low | 351 | 1024 | 34.3% |
| evren-qwen3.8-flash-next-think-64k | 111 | 991 | 11.2% |
| evren-qwen3.8-flash-next-think-low | 42 | 217 | 19.4% |
| evren-gemma-4-31b-think | 329 | 3243 | 10.1% |
| evren-qwen3.8-flash-next | 283 | 3243 | 8.7% |
| evren-glm-5.3 | 56 | 1076 | 5.2% |
| evren-deepseek-v4.1-flash | 522 | 3243 | 16.1% |
| evren-gemma-4-31b | 392 | 3243 | 12.1% |
| evren-qwen3-vl-30b | 42 | 1081 | 3.9% |
| evren-qwen3-vl-30b-64k | 10 | 419 | 2.4% |
| evren-qwen3.8-flash-next-think | 0 | 60 | 0.0% |

An invalid submission passes zero subtests. Subtest accuracy is a separate measure from the task pass rate.

### Validity and failures

| Model | E_REFUSAL | E_TRUNCATED | E_BLOCK_LIMIT | E_BLOCK_NOT_ALLOWED | E_DUPLICATE_COORD | E_EDIT_BUDGET | E_IMPORT_MISMATCH | E_OUT_OF_BOUNDS | E_PARSE | E_PROPERTY_INVALID | E_PROTECTED_REGION | E_SCHEMA |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| evren-deepseek-v4.1-flash-think | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| evren-deepseek-v4.1-flash-think-low | 0 | 7 | 0 | 0 | 0 | 0 | 0 | 1 | 0 | 0 | 0 | 0 |
| evren-qwen3.8-flash-next-think-64k | 0 | 31 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| evren-qwen3.8-flash-next-think-low | 0 | 10 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| evren-gemma-4-31b-think | 0 | 0 | 0 | 1 | 69 | 0 | 13 | 8 | 0 | 2 | 0 | 0 |
| evren-qwen3.8-flash-next | 0 | 8 | 0 | 1 | 42 | 0 | 19 | 7 | 6 | 1 | 4 | 4 |
| evren-glm-5.3 | 0 | 18 | 0 | 1 | 1 | 0 | 2 | 0 | 10 | 0 | 0 | 5 |
| evren-deepseek-v4.1-flash | 0 | 3 | 6 | 1 | 12 | 2 | 32 | 4 | 1 | 0 | 0 | 0 |
| evren-gemma-4-31b | 0 | 0 | 0 | 0 | 46 | 0 | 15 | 7 | 0 | 0 | 0 | 0 |
| evren-qwen3-vl-30b | 0 | 38 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 1 | 0 | 0 |
| evren-qwen3-vl-30b-64k | 0 | 16 | 0 | 0 | 2 | 0 | 0 | 0 | 0 | 4 | 0 | 0 |
| evren-qwen3.8-flash-next-think | 0 | 6 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

Invalid-submission codes (counts of evaluated samples; E_TRUNCATED and E_REFUSAL are separate).

| Model | F_INIT | F_INERT | F_CONSTANT | F_WRONG_VALUE | F_UNSTABLE | F_TIMING | F_SPURIOUS_OUTPUT |
|---|---|---|---|---|---|---|---|
| evren-deepseek-v4.1-flash-think | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| evren-deepseek-v4.1-flash-think-low | 1 | 15 | 0 | 3 | 0 | 0 | 0 |
| evren-qwen3.8-flash-next-think-64k | 0 | 1 | 0 | 0 | 0 | 0 | 0 |
| evren-qwen3.8-flash-next-think-low | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| evren-gemma-4-31b-think | 2 | 24 | 1 | 6 | 0 | 0 | 1 |
| evren-qwen3.8-flash-next | 3 | 37 | 2 | 6 | 0 | 1 | 0 |
| evren-glm-5.3 | 1 | 4 | 0 | 4 | 0 | 1 | 0 |
| evren-deepseek-v4.1-flash | 5 | 67 | 3 | 8 | 0 | 1 | 0 |
| evren-gemma-4-31b | 2 | 59 | 3 | 13 | 0 | 4 | 0 |
| evren-qwen3-vl-30b | 1 | 4 | 0 | 4 | 0 | 1 | 0 |
| evren-qwen3-vl-30b-64k | 0 | 1 | 0 | 2 | 0 | 1 | 0 |
| evren-qwen3.8-flash-next-think | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

Functional-failure labels (counts).

![Outcome and failure-label counts](fig_failure_taxonomy.png)

### Efficiency (passing attempts only)

| Model | Metric | n | Median | IQR | Ratio to reference: median | IQR | n (ratio) |
|---|---|---|---|---|---|---|---|
| evren-deepseek-v4.1-flash | block_count | 5 | 44.0 | [40.0, 44.0] | 1.00 | [1.00, 1.00] | 5 |
| evren-deepseek-v4.1-flash | bounding_box_volume | 5 | 224.0 | [128.0, 224.0] | 1.00 | [1.00, 1.00] | 5 |
| evren-deepseek-v4.1-flash | worst_latency_gt | 3 | 12.0 | [10.0, 12.0] | 1.00 | [1.00, 1.00] | 3 |
| evren-deepseek-v4.1-flash-think | block_count | 3 | 44.0 | [38.0, 62.5] | 1.00 | [0.83, 1.10] | 3 |
| evren-deepseek-v4.1-flash-think | bounding_box_volume | 3 | 288.0 | [160.0, 432.0] | 1.00 | [1.00, 1.50] | 3 |
| evren-deepseek-v4.1-flash-think | worst_latency_gt | 3 | 8.0 | [6.0, 8.0] | 1.00 | [0.83, 1.17] | 3 |
| evren-deepseek-v4.1-flash-think-low | block_count | 19 | 47.0 | [41.5, 56.0] | 1.00 | [1.00, 1.02] | 19 |
| evren-deepseek-v4.1-flash-think-low | bounding_box_volume | 19 | 288.0 | [176.0, 288.0] | 1.00 | [1.00, 1.00] | 19 |
| evren-deepseek-v4.1-flash-think-low | worst_latency_gt | 13 | 6.0 | [6.0, 10.0] | 1.00 | [1.00, 1.00] | 13 |
| evren-gemma-4-31b | block_count | 1 | 70.0 | [70.0, 70.0] | 1.00 | [1.00, 1.00] | 1 |
| evren-gemma-4-31b | bounding_box_volume | 1 | 288.0 | [288.0, 288.0] | 1.00 | [1.00, 1.00] | 1 |
| evren-gemma-4-31b | worst_latency_gt | 1 | 6.0 | [6.0, 6.0] | 1.00 | [1.00, 1.00] | 1 |
| evren-gemma-4-31b-think | block_count | 23 | 56.0 | [44.0, 59.0] | 1.00 | [1.00, 1.00] | 23 |
| evren-gemma-4-31b-think | bounding_box_volume | 23 | 288.0 | [224.0, 288.0] | 1.00 | [1.00, 1.00] | 23 |
| evren-gemma-4-31b-think | worst_latency_gt | 17 | 6.0 | [6.0, 8.0] | 1.00 | [1.00, 1.00] | 17 |
| evren-glm-5.3 | block_count | 2 | 44.5 | [44.2, 44.8] | 0.84 | [0.75, 0.92] | 2 |
| evren-glm-5.3 | bounding_box_volume | 2 | 256.0 | [240.0, 272.0] | 1.00 | [1.00, 1.00] | 2 |
| evren-glm-5.3 | worst_latency_gt | 2 | 6.0 | [6.0, 6.0] | 1.00 | [1.00, 1.00] | 2 |
| evren-qwen3.8-flash-next | block_count | 9 | 56.0 | [44.0, 56.0] | 1.00 | [1.00, 1.00] | 9 |
| evren-qwen3.8-flash-next | bounding_box_volume | 9 | 288.0 | [224.0, 416.0] | 1.00 | [1.00, 1.00] | 9 |
| evren-qwen3.8-flash-next | worst_latency_gt | 7 | 6.0 | [6.0, 7.0] | 1.00 | [1.00, 1.00] | 7 |
| evren-qwen3.8-flash-next-think-64k | block_count | 15 | 51.0 | [42.0, 56.0] | 1.00 | [1.00, 1.00] | 15 |
| evren-qwen3.8-flash-next-think-64k | bounding_box_volume | 15 | 288.0 | [176.0, 288.0] | 1.00 | [1.00, 1.00] | 15 |
| evren-qwen3.8-flash-next-think-64k | worst_latency_gt | 12 | 7.0 | [6.0, 10.5] | 1.00 | [1.00, 1.08] | 12 |
| evren-qwen3.8-flash-next-think-low | block_count | 3 | 34.0 | [33.0, 39.0] | 1.00 | [1.00, 1.03] | 3 |
| evren-qwen3.8-flash-next-think-low | bounding_box_volume | 3 | 64.0 | [48.0, 144.0] | 1.00 | [1.00, 1.50] | 3 |
| evren-qwen3.8-flash-next-think-low | worst_latency_gt | 1 | 6.0 | [6.0, 6.0] | 1.00 | [1.00, 1.00] | 1 |

These efficiency measures describe only circuits that passed. They do not contribute to the pass rate.

![Block count relative to the reference](fig_efficiency.png)

### Other tracks (reported separately)

| Model | Track | Metric | Group | Value | 95% interval | Items |
|---|---|---|---|---|---|---|
| evren-deepseek-v4.1-flash | TWIN | pass_rate | all | 74.0% | [62.7%, 85.3%] | 50 |
| evren-deepseek-v4.1-flash | TWIN | row_accuracy | all | 66.6% | n/a | 3216 |
| evren-deepseek-v4.1-flash | READ | item_accuracy | all | 5.8% | [1.7%, 10.8%] | 40 |
| evren-deepseek-v4.1-flash | READ | row_accuracy | all | 23.5% | n/a | 948 |
| evren-deepseek-v4.1-flash | READ | item_accuracy | R-LAT | 12.5% | [0.0%, 29.2%] | 8 |
| evren-deepseek-v4.1-flash | READ | item_accuracy | R-SS | 11.1% | [2.8%, 19.4%] | 12 |
| evren-deepseek-v4.1-flash | READ | item_accuracy | R-TT | 0.0% | [0.0%, 0.0%] | 20 |
| evren-deepseek-v4.1-flash | LOCATE | top1 | all | 34.8% | [19.7%, 51.5%] | 22 |
| evren-deepseek-v4.1-flash | LOCATE | hit_within_two | all | 42.4% | [25.8%, 60.6%] | 22 |
| evren-deepseek-v4.1-flash-think-low | TWIN | pass_rate | all | 98.0% | [94.0%, 100.0%] | 50 |
| evren-deepseek-v4.1-flash-think-low | TWIN | row_accuracy | all | 97.2% | n/a | 1072 |
| evren-gemma-4-31b | TWIN | pass_rate | all | 80.7% | [70.0%, 90.7%] | 50 |
| evren-gemma-4-31b | TWIN | row_accuracy | all | 83.0% | n/a | 3216 |
| evren-gemma-4-31b | READ | item_accuracy | all | 6.7% | [0.8%, 14.2%] | 40 |
| evren-gemma-4-31b | READ | row_accuracy | all | 24.7% | n/a | 948 |
| evren-gemma-4-31b | READ | item_accuracy | R-LAT | 29.2% | [0.0%, 62.5%] | 8 |
| evren-gemma-4-31b | READ | item_accuracy | R-SS | 2.8% | [0.0%, 8.3%] | 12 |
| evren-gemma-4-31b | READ | item_accuracy | R-TT | 0.0% | [0.0%, 0.0%] | 20 |
| evren-gemma-4-31b | LOCATE | top1 | all | 4.5% | [0.0%, 12.1%] | 22 |
| evren-gemma-4-31b | LOCATE | hit_within_two | all | 4.5% | [0.0%, 12.1%] | 22 |
| evren-gemma-4-31b-think | TWIN | pass_rate | all | 98.0% | [94.0%, 100.0%] | 50 |
| evren-gemma-4-31b-think | TWIN | row_accuracy | all | 76.1% | n/a | 1072 |
| evren-glm-5.3 | TWIN | pass_rate | all | 66.0% | [52.0%, 78.0%] | 50 |
| evren-glm-5.3 | TWIN | row_accuracy | all | 74.9% | n/a | 1072 |
| evren-glm-5.3 | READ | item_accuracy | all | 0.0% | [0.0%, 0.0%] | 40 |
| evren-glm-5.3 | READ | row_accuracy | all | 19.0% | n/a | 316 |
| evren-glm-5.3 | READ | item_accuracy | R-LAT | 0.0% | [0.0%, 0.0%] | 8 |
| evren-glm-5.3 | READ | item_accuracy | R-SS | 0.0% | [0.0%, 0.0%] | 12 |
| evren-glm-5.3 | READ | item_accuracy | R-TT | 0.0% | [0.0%, 0.0%] | 20 |
| evren-glm-5.3 | LOCATE | top1 | all | 27.3% | [9.1%, 45.5%] | 22 |
| evren-glm-5.3 | LOCATE | hit_within_two | all | 31.8% | [13.6%, 50.0%] | 22 |
| evren-qwen3-vl-30b | TWIN | pass_rate | all | 55.3% | [42.0%, 69.3%] | 50 |
| evren-qwen3-vl-30b | TWIN | row_accuracy | all | 48.1% | n/a | 3216 |
| evren-qwen3-vl-30b | READ | item_accuracy | all | 0.0% | [0.0%, 0.0%] | 40 |
| evren-qwen3-vl-30b | READ | row_accuracy | all | 17.3% | n/a | 948 |
| evren-qwen3-vl-30b | READ | item_accuracy | R-LAT | 0.0% | [0.0%, 0.0%] | 8 |
| evren-qwen3-vl-30b | READ | item_accuracy | R-SS | 0.0% | [0.0%, 0.0%] | 12 |
| evren-qwen3-vl-30b | READ | item_accuracy | R-TT | 0.0% | [0.0%, 0.0%] | 20 |
| evren-qwen3-vl-30b | LOCATE | top1 | all | 6.1% | [0.0%, 16.7%] | 22 |
| evren-qwen3-vl-30b | LOCATE | hit_within_two | all | 6.1% | [0.0%, 16.7%] | 22 |
| evren-qwen3.8-flash-next | TWIN | pass_rate | all | 78.7% | [68.0%, 88.0%] | 50 |
| evren-qwen3.8-flash-next | TWIN | row_accuracy | all | 70.3% | n/a | 3216 |
| evren-qwen3.8-flash-next | READ | item_accuracy | all | 22.5% | [12.5%, 34.2%] | 40 |
| evren-qwen3.8-flash-next | READ | row_accuracy | all | 36.1% | n/a | 948 |
| evren-qwen3.8-flash-next | READ | item_accuracy | R-LAT | 37.5% | [12.5%, 66.7%] | 8 |
| evren-qwen3.8-flash-next | READ | item_accuracy | R-SS | 50.0% | [27.8%, 69.4%] | 12 |
| evren-qwen3.8-flash-next | READ | item_accuracy | R-TT | 0.0% | [0.0%, 0.0%] | 20 |
| evren-qwen3.8-flash-next | LOCATE | top1 | all | 40.9% | [27.3%, 54.5%] | 22 |
| evren-qwen3.8-flash-next | LOCATE | hit_within_two | all | 47.0% | [31.8%, 60.6%] | 22 |

The intervals use bootstrap resampling over items. Row accuracy pools individual rows and has no reported interval.

| Model | Core pass rate | READ item accuracy |
|---|---|---|
| evren-deepseek-v4.1-flash | 3.3% | 5.8% |
| evren-gemma-4-31b | 0.7% | 6.7% |
| evren-glm-5.3 | 4.1% | 0.0% |
| evren-qwen3-vl-30b | 0.0% | 0.0% |
| evren-qwen3.8-flash-next | 6.0% | 22.5% |

READ and BUILD use different items. Their rates are shown side by side without a paired comparison.

### Embodiment gap (RQ1)

| Model | Paired specs | TWIN | Core | Gap G | 95% interval | Core passes given TWIN passes |
|---|---|---|---|---|---|---|
| evren-deepseek-v4.1-flash | 50 | 74.0% | 3.3% | +70.7 pp | [+58.0, +82.7] pp | 2.8% (1/36) |
| evren-deepseek-v4.1-flash-think-low | 46 | 97.8% | 41.3% | +56.5 pp | [+41.3, +71.7] pp | 42.2% (19/45) |
| evren-gemma-4-31b | 50 | 80.7% | 0.7% | +80.0 pp | [+69.3, +90.0] pp | 0.0% (0/41) |
| evren-gemma-4-31b-think | 50 | 98.0% | 15.3% | +82.7 pp | [+72.7, +91.3] pp | 20.4% (10/49) |
| evren-glm-5.3 | 49 | 67.3% | 4.1% | +63.3 pp | [+49.0, +77.6] pp | 6.1% (2/33) |
| evren-qwen3-vl-30b | 50 | 55.3% | 0.0% | +55.3 pp | [+42.0, +69.3] pp | 0.0% (0/28) |
| evren-qwen3.8-flash-next | 50 | 78.7% | 6.0% | +72.7 pp | [+62.0, +82.7] pp | 7.3% (3/41) |

- evren-deepseek-v4.1-flash: TWIN minus core pass rate is +70.7 percentage points on 50 paired specifications (95% interval +58.0 to +82.7; the interval excludes 0).
- evren-deepseek-v4.1-flash-think-low: TWIN minus core pass rate is +56.5 percentage points on 46 paired specifications (95% interval +41.3 to +71.7; the interval excludes 0).
- evren-gemma-4-31b: TWIN minus core pass rate is +80.0 percentage points on 50 paired specifications (95% interval +69.3 to +90.0; the interval excludes 0).
- evren-gemma-4-31b-think: TWIN minus core pass rate is +82.7 percentage points on 50 paired specifications (95% interval +72.7 to +91.3; the interval excludes 0).
- evren-glm-5.3: TWIN minus core pass rate is +63.3 percentage points on 49 paired specifications (95% interval +49.0 to +77.6; the interval excludes 0).
- evren-qwen3-vl-30b: TWIN minus core pass rate is +55.3 percentage points on 50 paired specifications (95% interval +42.0 to +69.3; the interval excludes 0).
- evren-qwen3.8-flash-next: TWIN minus core pass rate is +72.7 percentage points on 50 paired specifications (95% interval +62.0 to +82.7; the interval excludes 0).

![Embodiment gap](fig_embodiment_gap.png)

### Rules card on versus off (RQ4)

| Model | Paired tasks | Categories | Card on | Card off | Delta | 95% interval | On only | Off only | McNemar p |
|---|---|---|---|---|---|---|---|---|---|
| evren-deepseek-v4.1-flash | 50 | ABCDE | 3.3% | 2.0% | +1.3 pp | [-2.7, +6.7] pp | 1 | 1 | 1.000 |
| evren-gemma-4-31b | 50 | ABCDE | 0.7% | 0.0% | +0.7 pp | [+0.0, +2.0] pp | 0 | 0 | 1.000 |
| evren-gemma-4-31b-think | 50 | ABCDE | 15.3% | 2.0% | +13.3 pp | [+6.0, +22.0] pp | 9 | 0 | 0.004 |
| evren-qwen3.8-flash-next | 50 | ABCDE | 6.0% | 0.0% | +6.0 pp | [+2.0, +10.7] pp | 3 | 0 | 0.250 |

- evren-deepseek-v4.1-flash: card on minus card off is +1.3 percentage points on 50 paired tasks (categories ABCDE; 95% interval -2.7 to +6.7; the interval includes 0).
- evren-gemma-4-31b: card on minus card off is +0.7 percentage points on 50 paired tasks (categories ABCDE; 95% interval +0.0 to +2.0; the interval includes 0).
- evren-gemma-4-31b-think: card on minus card off is +13.3 percentage points on 50 paired tasks (categories ABCDE; 95% interval +6.0 to +22.0; the interval excludes 0).
- evren-qwen3.8-flash-next: card on minus card off is +6.0 percentage points on 50 paired tasks (categories ABCDE; 95% interval +2.0 to +10.7; the interval excludes 0).
