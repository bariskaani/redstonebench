# RedstoneBench report

## Results (condition: card-off)

The core pass rate uses BUILD and REPAIR answers in the `card-off` condition. Each task gets equal weight, even when it has several samples. The 95% percentile intervals come from 10,000 bootstrap resamples of tasks with seed 20261111. Additional tracks and comparisons between conditions are labelled separately.

> **Provisional results.** At least one label has incomplete coverage or unofficial data. The coverage table identifies affected labels. Their estimates could change with additional evaluated tasks.

### Coverage

| Model | Evaluated tasks | Evaluated samples | Unsubmitted | Infrastructure errors | Provisional |
|---|---|---|---|---|---|
| evren-deepseek-v4.1-flash | 50/50 | 50 | 0 | 0 | no |
| evren-gemma-4-31b-think | 50/50 | 50 | 0 | 0 | no |
| evren-gemma-4-31b | 50/50 | 50 | 0 | 0 | no |
| evren-qwen3.8-flash-next | 50/50 | 50 | 0 | 0 | no |
| evren-qwen3-vl-30b | 0/50 | 0 | 0 | 0 | yes: 50 of 50 core tasks have no evaluated sample |

Coverage lists infrastructure errors and unsubmitted attempts separately. Neither enters the estimated pass rate. A task is unevaluated when none of its samples was graded.

### Core pass rate

| Model | Pass rate P | 95% interval | SE | Wilson 95% | pass@1 | pass@k (k) | all-of-k | Missing as fail | Validity rate |
|---|---|---|---|---|---|---|---|---|---|
| evren-deepseek-v4.1-flash | 2.0% | [0.0%, 6.0%] | 0.020 | [0.4%, 10.5%] | 2.0% | 2.0% (1) | 2.0% | 2.0% | 52.0% |
| evren-gemma-4-31b-think | 2.0% | [0.0%, 6.0%] | 0.020 | [0.4%, 10.5%] | 2.0% | 2.0% (1) | 2.0% | 2.0% | 42.0% |
| evren-gemma-4-31b | 0.0% | [0.0%, 0.0%] | 0.000 | [0.0%, 7.1%] | 0.0% | 0.0% (1) | 0.0% | 0.0% | 54.0% |
| evren-qwen3.8-flash-next | 0.0% | [0.0%, 0.0%] | 0.000 | [0.0%, 7.1%] | 0.0% | 0.0% (1) | 0.0% | 0.0% | 36.0% |
| evren-qwen3-vl-30b * | n/a | n/a | n/a | n/a | n/a | n/a | n/a | 0.0% | n/a |

P averages the fraction of successful samples for each evaluated task. `Missing as fail` gives a lower bound across all core tasks by assigning a zero to each unevaluated task. A Wilson interval appears only when each task has exactly one sample. An asterisk marks a provisional result. Rows are sorted by pass rate. Use the paired comparisons to assess differences between labels.

![Core pass rate per model](fig_pass_rate.png)

### Pairwise comparisons

| A | B | Common tasks | Delta (A-B) | 95% interval | A only | B only | McNemar p | Holm p | Ranking supported |
|---|---|---|---|---|---|---|---|---|---|
| evren-deepseek-v4.1-flash | evren-gemma-4-31b | 50 | +2.0 pp | [+0.0, +6.0] pp | 1 | 0 | 1.000 | 1.000 | no |
| evren-deepseek-v4.1-flash | evren-gemma-4-31b-think | 50 | +0.0 pp | [-6.0, +6.0] pp | 1 | 1 | 1.000 | 1.000 | no |
| evren-deepseek-v4.1-flash | evren-qwen3.8-flash-next | 50 | +2.0 pp | [+0.0, +6.0] pp | 1 | 0 | 1.000 | 1.000 | no |
| evren-gemma-4-31b | evren-gemma-4-31b-think | 50 | -2.0 pp | [-6.0, +0.0] pp | 0 | 1 | 1.000 | 1.000 | no |
| evren-gemma-4-31b | evren-qwen3.8-flash-next | 50 | +0.0 pp | [+0.0, +0.0] pp | 0 | 0 | 1.000 | 1.000 | no |
| evren-gemma-4-31b-think | evren-qwen3.8-flash-next | 50 | +2.0 pp | [+0.0, +6.0] pp | 1 | 0 | 1.000 | 1.000 | no |

Delta averages the per-task differences for tasks both models answered. The exact McNemar test uses the first sample from each model on each task. “A only” counts cases where A passed and B failed. The Holm adjustment covers all model pairs. The ranking flag uses the paired bootstrap interval and requires that interval to exclude zero.

- evren-deepseek-v4.1-flash and evren-gemma-4-31b are not distinguishable on 50 common tasks (difference +2.0 percentage points, 95% paired bootstrap interval +0.0 to +6.0 includes 0; Holm-adjusted McNemar p = 1.000).
- evren-deepseek-v4.1-flash and evren-gemma-4-31b-think are not distinguishable on 50 common tasks (difference +0.0 percentage points, 95% paired bootstrap interval -6.0 to +6.0 includes 0; Holm-adjusted McNemar p = 1.000).
- evren-deepseek-v4.1-flash and evren-qwen3.8-flash-next are not distinguishable on 50 common tasks (difference +2.0 percentage points, 95% paired bootstrap interval +0.0 to +6.0 includes 0; Holm-adjusted McNemar p = 1.000).
- evren-gemma-4-31b and evren-gemma-4-31b-think are not distinguishable on 50 common tasks (difference -2.0 percentage points, 95% paired bootstrap interval -6.0 to +0.0 includes 0; Holm-adjusted McNemar p = 1.000).
- evren-gemma-4-31b and evren-qwen3.8-flash-next are not distinguishable on 50 common tasks (difference +0.0 percentage points, 95% paired bootstrap interval +0.0 to +0.0 includes 0; Holm-adjusted McNemar p = 1.000).
- evren-gemma-4-31b-think and evren-qwen3.8-flash-next are not distinguishable on 50 common tasks (difference +2.0 percentage points, 95% paired bootstrap interval +0.0 to +6.0 includes 0; Holm-adjusted McNemar p = 1.000).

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
| evren-deepseek-v4.1-flash | 0.0% [0.0%, 0.0%] (10/10) | 0.0% [0.0%, 0.0%] (10/10) | 0.0% [0.0%, 0.0%] (10/10) | 10.0% [0.0%, 30.0%] (10/10) | 0.0% [0.0%, 0.0%] (10/10) |
| evren-gemma-4-31b-think | 0.0% [0.0%, 0.0%] (10/10) | 0.0% [0.0%, 0.0%] (10/10) | 0.0% [0.0%, 0.0%] (10/10) | 10.0% [0.0%, 30.0%] (10/10) | 0.0% [0.0%, 0.0%] (10/10) |
| evren-gemma-4-31b | 0.0% [0.0%, 0.0%] (10/10) | 0.0% [0.0%, 0.0%] (10/10) | 0.0% [0.0%, 0.0%] (10/10) | 0.0% [0.0%, 0.0%] (10/10) | 0.0% [0.0%, 0.0%] (10/10) |
| evren-qwen3.8-flash-next | 0.0% [0.0%, 0.0%] (10/10) | 0.0% [0.0%, 0.0%] (10/10) | 0.0% [0.0%, 0.0%] (10/10) | 0.0% [0.0%, 0.0%] (10/10) | 0.0% [0.0%, 0.0%] (10/10) |
| evren-qwen3-vl-30b | n/a | n/a | n/a | n/a | n/a |

Each cell gives the pass rate, the 95% bootstrap interval across that category’s tasks, and the number of evaluated tasks out of the total.

![Pass rate by category and model](fig_category_heatmap.png)

### Subtest accuracy (separate from the pass rate)

| Model | Subtests passed | Subtests | Accuracy |
|---|---|---|---|
| evren-deepseek-v4.1-flash | 117 | 1081 | 10.8% |
| evren-gemma-4-31b-think | 63 | 1081 | 5.8% |
| evren-gemma-4-31b | 88 | 1081 | 8.1% |
| evren-qwen3.8-flash-next | 48 | 1081 | 4.4% |
| evren-qwen3-vl-30b | 0 | 0 | n/a |

An invalid submission passes zero subtests. Subtest accuracy is a separate measure from the task pass rate.

### Validity and failures

| Model | E_REFUSAL | E_TRUNCATED | E_BLOCK_NOT_ALLOWED | E_DUPLICATE_COORD | E_IMPORT_MISMATCH | E_OUT_OF_BOUNDS | E_PARSE | E_PROPERTY_INVALID | E_PROTECTED_REGION |
|---|---|---|---|---|---|---|---|---|---|
| evren-deepseek-v4.1-flash | 0 | 2 | 2 | 8 | 11 | 1 | 0 | 0 | 0 |
| evren-gemma-4-31b-think | 0 | 0 | 1 | 17 | 9 | 2 | 0 | 0 | 0 |
| evren-gemma-4-31b | 0 | 0 | 0 | 15 | 4 | 3 | 0 | 1 | 0 |
| evren-qwen3.8-flash-next | 0 | 2 | 0 | 16 | 6 | 1 | 4 | 0 | 3 |
| evren-qwen3-vl-30b | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

Invalid-submission codes (counts of evaluated samples; E_TRUNCATED and E_REFUSAL are separate).

| Model | F_INIT | F_INERT | F_CONSTANT | F_WRONG_VALUE | F_UNSTABLE | F_TIMING | F_SPURIOUS_OUTPUT |
|---|---|---|---|---|---|---|---|
| evren-deepseek-v4.1-flash | 1 | 20 | 1 | 2 | 0 | 1 | 0 |
| evren-gemma-4-31b-think | 0 | 16 | 2 | 2 | 0 | 0 | 0 |
| evren-gemma-4-31b | 1 | 24 | 0 | 2 | 0 | 0 | 0 |
| evren-qwen3.8-flash-next | 0 | 15 | 1 | 1 | 0 | 1 | 0 |
| evren-qwen3-vl-30b | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

Functional-failure labels (counts).

![Outcome and failure-label counts](fig_failure_taxonomy.png)

### Efficiency (passing attempts only)

| Model | Metric | n | Median | IQR | Ratio to reference: median | IQR | n (ratio) |
|---|---|---|---|---|---|---|---|
| evren-deepseek-v4.1-flash | block_count | 1 | 56.0 | [56.0, 56.0] | 1.00 | [1.00, 1.00] | 1 |
| evren-deepseek-v4.1-flash | bounding_box_volume | 1 | 288.0 | [288.0, 288.0] | 1.00 | [1.00, 1.00] | 1 |
| evren-deepseek-v4.1-flash | worst_latency_gt | 1 | 6.0 | [6.0, 6.0] | 0.75 | [0.75, 0.75] | 1 |
| evren-gemma-4-31b-think | block_count | 1 | 70.0 | [70.0, 70.0] | 1.00 | [1.00, 1.00] | 1 |
| evren-gemma-4-31b-think | bounding_box_volume | 1 | 288.0 | [288.0, 288.0] | 1.00 | [1.00, 1.00] | 1 |
| evren-gemma-4-31b-think | worst_latency_gt | 1 | 6.0 | [6.0, 6.0] | 1.00 | [1.00, 1.00] | 1 |

These efficiency measures describe only circuits that passed. They do not contribute to the pass rate.

![Block count relative to the reference](fig_efficiency.png)

### Other tracks (reported separately)

| Model | Track | Metric | Group | Value | 95% interval | Items |
|---|---|---|---|---|---|---|
| evren-deepseek-v4.1-flash | READ | item_accuracy | all | 0.0% | [0.0%, 0.0%] | 40 |
| evren-deepseek-v4.1-flash | READ | row_accuracy | all | 21.5% | n/a | 316 |
| evren-deepseek-v4.1-flash | READ | item_accuracy | R-LAT | 0.0% | [0.0%, 0.0%] | 8 |
| evren-deepseek-v4.1-flash | READ | item_accuracy | R-SS | 0.0% | [0.0%, 0.0%] | 12 |
| evren-deepseek-v4.1-flash | READ | item_accuracy | R-TT | 0.0% | [0.0%, 0.0%] | 20 |
| evren-deepseek-v4.1-flash | LOCATE | top1 | all | 22.7% | [9.1%, 40.9%] | 22 |
| evren-deepseek-v4.1-flash | LOCATE | hit_within_two | all | 27.3% | [9.1%, 45.5%] | 22 |
| evren-gemma-4-31b | READ | item_accuracy | all | 0.0% | [0.0%, 0.0%] | 40 |
| evren-gemma-4-31b | READ | row_accuracy | all | 20.3% | n/a | 316 |
| evren-gemma-4-31b | READ | item_accuracy | R-LAT | 0.0% | [0.0%, 0.0%] | 8 |
| evren-gemma-4-31b | READ | item_accuracy | R-SS | 0.0% | [0.0%, 0.0%] | 12 |
| evren-gemma-4-31b | READ | item_accuracy | R-TT | 0.0% | [0.0%, 0.0%] | 20 |
| evren-gemma-4-31b | LOCATE | top1 | all | 0.0% | [0.0%, 0.0%] | 22 |
| evren-gemma-4-31b | LOCATE | hit_within_two | all | 0.0% | [0.0%, 0.0%] | 22 |
| evren-qwen3-vl-30b | READ | item_accuracy | all | 0.0% | [0.0%, 0.0%] | 40 |
| evren-qwen3-vl-30b | READ | row_accuracy | all | 18.4% | n/a | 316 |
| evren-qwen3-vl-30b | READ | item_accuracy | R-LAT | 0.0% | [0.0%, 0.0%] | 8 |
| evren-qwen3-vl-30b | READ | item_accuracy | R-SS | 0.0% | [0.0%, 0.0%] | 12 |
| evren-qwen3-vl-30b | READ | item_accuracy | R-TT | 0.0% | [0.0%, 0.0%] | 20 |
| evren-qwen3-vl-30b | LOCATE | top1 | all | 13.6% | [0.0%, 27.3%] | 22 |
| evren-qwen3-vl-30b | LOCATE | hit_within_two | all | 13.6% | [0.0%, 27.3%] | 22 |
| evren-qwen3.8-flash-next | READ | item_accuracy | all | 0.0% | [0.0%, 0.0%] | 40 |
| evren-qwen3.8-flash-next | READ | row_accuracy | all | 30.7% | n/a | 316 |
| evren-qwen3.8-flash-next | READ | item_accuracy | R-LAT | 0.0% | [0.0%, 0.0%] | 8 |
| evren-qwen3.8-flash-next | READ | item_accuracy | R-SS | 0.0% | [0.0%, 0.0%] | 12 |
| evren-qwen3.8-flash-next | READ | item_accuracy | R-TT | 0.0% | [0.0%, 0.0%] | 20 |
| evren-qwen3.8-flash-next | LOCATE | top1 | all | 18.2% | [4.5%, 36.4%] | 22 |
| evren-qwen3.8-flash-next | LOCATE | hit_within_two | all | 27.3% | [9.1%, 45.5%] | 22 |

The intervals use bootstrap resampling over items. Row accuracy pools individual rows and has no reported interval.

| Model | Core pass rate | READ item accuracy |
|---|---|---|
| evren-deepseek-v4.1-flash | 2.0% | 0.0% |
| evren-gemma-4-31b | 0.0% | 0.0% |
| evren-qwen3.8-flash-next | 0.0% | 0.0% |

READ and BUILD use different items. Their rates are shown side by side without a paired comparison.

### Embodiment gap (RQ1)

No specification has both a TWIN and a core result.

### Rules card on versus off (RQ4)

No card-off records paired with primary records.
