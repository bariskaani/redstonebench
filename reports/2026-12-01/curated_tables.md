### Table 1. Labels: model, thinking setting, answer budget and samples per item

| Label | Model id sent | Thinking | Parameter sent | max_tokens | k: core / TWIN / READ / LOCATE | Card-off answers |
|---|---|---|---|---|---|---|
| gemma-4-31b | `gemma-4-31b` | off | `thinking: false` | 16000 | 3 / 3 / 3 / 3 | core, READ, LOCATE |
| gemma-4-31b-think | `gemma-4-31b` | on | nothing (platform default) | 16000 | 3 / 1 / n/a / n/a | core |
| qwen3.8-flash-next | `qwen3.8-flash-next` | off | `thinking: false` | 16000 | 3 / 3 / 3 / 3 | core, READ, LOCATE |
| qwen3.8-flash-next-think | `qwen3.8-flash-next` | on | nothing (platform default) | 16000 | 1 / n/a / n/a / n/a | none |
| qwen3.8-flash-next-think-64k | `qwen3.8-flash-next` | on | nothing (platform default) | 64000 | 1 / n/a / n/a / n/a | none |
| qwen3.8-flash-next-think-low | `qwen3.8-flash-next` | on, effort low | `reasoning_effort: low` | 16000 | 1 / n/a / n/a / n/a | none |
| deepseek-v4.1-flash | `deepseek-v4.1-flash` | off | `thinking: false` | 16000 | 3 / 3 / 3 / 3 | core, READ, LOCATE |
| deepseek-v4.1-flash-think | `deepseek-v4.1-flash` | on | nothing (platform default) | 64000 | 1 / n/a / n/a / n/a | none |
| deepseek-v4.1-flash-think-low | `deepseek-v4.1-flash` | on, effort low | `reasoning_effort: low` | 64000 | 1 / 1 / n/a / n/a | none |
| glm-5.3 | `glm-5.3` | off | `thinking: false` | 16000 | 1 / 1 / 1 / 1 | none |
| qwen3-vl-30b | `qwen3-vl-30b` | none | nothing (platform default) | 16000 | 1 / 3 / 3 / 3 | READ, LOCATE |
| qwen3-vl-30b-64k | `qwen3-vl-30b` | none | nothing (platform default) | 64000 | 1 / n/a / n/a / n/a | none |

k: samples per task or item in the condition primary (n/a: no answers on that track); "1 to 3" means that some tasks have fewer samples than others. Card-off answers: tracks that were also run without the rules card.

### Table 2. Core tracks (BUILD and REPAIR, 50 tasks), condition primary

| Label | Thinking | Tasks | k | Pass rate P | 95% interval | Valid | Subtests | A logic | B arith. | C memory | D repair | E machines |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| gemma-4-31b | off | 50/50 | 3 | 0.7% | [0.0, 2.0] | 55% | 12.1% | 0% | 0% | 0% | 3% | 0% |
| gemma-4-31b-think | on | 50/50 | 3 | 15.3% | [7.3, 24.7] | 38% | 10.1% | 13% | 0% | 10% | 53% | 0% |
| qwen3.8-flash-next | off | 50/50 | 3 | 6.0% | [2.0, 10.7] | 39% | 8.7% | 3% | 0% | 3% | 23% | 0% |
| qwen3.8-flash-next-think | on, max_tokens 16,000 | 6/50 | 1 | 0.0% | [0.0, 0.0] | 0% | 0.0% | 0% (2/10) | 0% (2/10) | 0% (2/10) | n/a | n/a |
| qwen3.8-flash-next-think-64k | on, max_tokens 64,000 | 47/50 | 1 | 31.9% | [19.1, 44.7] | 34% | 11.2% | 40% | 0% | 25% (8/10) | 90% | 0% (9/10) |
| qwen3.8-flash-next-think-low | on, effort low | 13/50 | 1 | 23.1% | [0.0, 46.2] | 23% | 19.4% | 25% (4/10) | 0% (3/10) | 50% (2/10) | 50% (2/10) | 0% (2/10) |
| deepseek-v4.1-flash | off | 50/50 | 3 | 3.3% | [0.0, 8.0] | 59% | 16.1% | 0% | 0% | 0% | 17% | 0% |
| deepseek-v4.1-flash-think | on | 3/50 | 1 | 100.0% | [100.0, 100.0] | 100% | 100.0% | 100% (3/10) | n/a | n/a | n/a | n/a |
| deepseek-v4.1-flash-think-low | on, effort low | 46/50 | 1 | 41.3% | [28.3, 56.5] | 83% | 34.3% | 50% | 0% (8/10) | 67% (9/10) | 89% (9/10) | 0% |
| glm-5.3 | off | 49/50 | 1 | 4.1% | [0.0, 10.2] | 24% | 5.2% | 10% | 0% | 0% (9/10) | 10% | 0% |
| qwen3-vl-30b | none, max_tokens 16,000 | 50/50 | 1 | 0.0% | [0.0, 0.0] | 20% | 3.9% | 0% | 0% | 0% | 0% | 0% |
| qwen3-vl-30b-64k | none, max_tokens 64,000 | 26/50 | 1 | 0.0% | [0.0, 0.0] | 15% | 2.4% | 0% (6/10) | 0% (6/10) | 0% (6/10) | 0% (4/10) | 0% (4/10) |

Tasks: core tasks with an evaluated answer. k: samples per task ("1 to 3": the sample count differs between tasks, and the harness marks the label provisional). P is the mean over the evaluated tasks of the share of a task's samples that passed, so a task with three samples counts as much as a task with one. Valid gives the fraction of all evaluated answers accepted by the validator. Subtests gives the fraction of all subtests passed, including zero passes for invalid submissions. A to E: pass rate per category of ten tasks (basic logic, small arithmetic, timing and memory, repair, combined machines), with the number of evaluated tasks when it is not ten.

### Table 3. Thinking on versus off, paired by task

| Model | Thinking setting | Track | Common tasks | k off / on | Off | On | On - off | 95% paired interval | Only off | Only on | McNemar p | Excludes 0 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| gemma-4-31b | on | core | 50 | 3 / 3 | 0.7% | 15.3% | +14.7 pp | [+6.7, +23.3] pp | 0 | 10 | 0.002 | yes |
| gemma-4-31b | on | TWIN | 50 | 3 / 1 | 80.7% | 98.0% | +17.3 pp | [+8.0, +28.0] pp | 0 | 8 | 0.008 | yes |
| qwen3.8-flash-next | on, max_tokens 16,000 | core | 6 | 3 / 1 | 11.1% | 0.0% | -11.1 pp | [-22.2, 0.0] pp | 1 | 0 | 1.000 | no |
| qwen3.8-flash-next | on, max_tokens 64,000 | core | 47 | 3 / 1 | 6.4% | 31.9% | +25.5 pp | [+14.9, +37.6] pp | 0 | 12 | 4.9e-04 | yes |
| qwen3.8-flash-next | on, effort low | core | 13 | 3 / 1 | 10.3% | 23.1% | +12.8 pp | [-2.6, +30.8] pp | 0 | 1 | 1.000 | no |
| deepseek-v4.1-flash | on | core | 3 | 3 / 1 | 0.0% | 100.0% | +100.0 pp | [+100.0, +100.0] pp | 0 | 3 | 0.250 | yes |
| deepseek-v4.1-flash | on, effort low | core | 46 | 3 / 1 | 3.6% | 41.3% | +37.7 pp | [+24.6, +51.4] pp | 0 | 18 | 7.6e-06 | yes |
| deepseek-v4.1-flash | on, effort low | TWIN | 50 | 3 / 1 | 74.0% | 98.0% | +24.0 pp | [+13.3, +35.3] pp | 0 | 13 | 2.4e-04 | yes |

Every thinking label is paired with the label of the same model without thinking (max_tokens 16,000). Pass rates include every sample for tasks answered in both settings. "Only off" and "only on" count the tasks that passed in one setting only, and the exact McNemar test uses them; both use the first sample of each task, as the generated report does. "Excludes 0": the paired interval excludes 0. Core rows are copied from the generated pairwise table; TWIN rows are computed by `scripts/report_tables.py` with the same paired bootstrap.

### Table 4. Other tracks, condition primary (never averaged into the core score)

| Label | Thinking | k: TWIN / READ / LOCATE | TWIN pass rate | READ item accuracy | READ row accuracy | READ truth table | READ signal strength | READ latency | LOCATE first position | LOCATE either position |
|---|---|---|---|---|---|---|---|---|---|---|
| gemma-4-31b | off | 3 / 3 / 3 | 80.7% [70.0, 90.7] (n=50) | 6.7% [0.8, 14.2] (n=40) | 24.7% | 0.0% [0.0, 0.0] | 2.8% [0.0, 8.3] | 29.2% [0.0, 62.5] | 4.5% [0.0, 12.1] (n=22) | 4.5% [0.0, 12.1] |
| gemma-4-31b-think | on | 1 / n/a / n/a | 98.0% [94.0, 100.0] (n=50) | n/a | n/a | n/a | n/a | n/a | n/a | n/a |
| qwen3.8-flash-next | off | 3 / 3 / 3 | 78.7% [68.0, 88.0] (n=50) | 22.5% [12.5, 34.2] (n=40) | 36.1% | 0.0% [0.0, 0.0] | 50.0% [27.8, 69.4] | 37.5% [12.5, 66.7] | 40.9% [27.3, 54.5] (n=22) | 47.0% [31.8, 60.6] |
| deepseek-v4.1-flash | off | 3 / 3 / 3 | 74.0% [62.7, 85.3] (n=50) | 5.8% [1.7, 10.8] (n=40) | 23.5% | 0.0% [0.0, 0.0] | 11.1% [2.8, 19.4] | 12.5% [0.0, 29.2] | 34.8% [19.7, 51.5] (n=22) | 42.4% [25.8, 60.6] |
| deepseek-v4.1-flash-think-low | on, effort low | 1 / n/a / n/a | 98.0% [94.0, 100.0] (n=50) | n/a | n/a | n/a | n/a | n/a | n/a | n/a |
| glm-5.3 | off | 1 / 1 / 1 | 66.0% [52.0, 78.0] (n=50) | 0.0% [0.0, 0.0] (n=40) | 19.0% | 0.0% [0.0, 0.0] | 0.0% [0.0, 0.0] | 0.0% [0.0, 0.0] | 27.3% [9.1, 45.5] (n=22) | 31.8% [13.6, 50.0] |
| qwen3-vl-30b | none, max_tokens 16,000 | 3 / 3 / 3 | 55.3% [42.0, 69.3] (n=50) | 0.0% [0.0, 0.0] (n=40) | 17.3% | 0.0% [0.0, 0.0] | 0.0% [0.0, 0.0] | 0.0% [0.0, 0.0] | 6.1% [0.0, 16.7] (n=22) | 6.1% [0.0, 16.7] |

Intervals are 95% item-cluster bootstrap intervals; n is the number of items with an evaluated answer, and a rate is the mean over items of the share of an item's samples that were right. READ item accuracy counts an answer only if every row is right; the three columns after the row accuracy split it by question type (20 truth-table, 12 signal-strength and 8 latency items). Labels without answers on these tracks are left out.

### Table 5. Embodiment gap (RQ1): the same specifications as TWIN items and as circuits

| Label | Thinking | Paired specifications | k: TWIN / core | TWIN | Core | Gap (TWIN - core) | 95% paired interval | Circuits passed among TWIN passes |
|---|---|---|---|---|---|---|---|---|
| gemma-4-31b | off | 50 | 3 / 3 | 80.7% | 0.7% | +80.0 pp | [+69.3, +90.0] pp | 0 of 41 |
| gemma-4-31b-think | on | 50 | 1 / 3 | 98.0% | 15.3% | +82.7 pp | [+72.7, +91.3] pp | 10 of 49 |
| qwen3.8-flash-next | off | 50 | 3 / 3 | 78.7% | 6.0% | +72.7 pp | [+62.0, +82.7] pp | 3 of 41 |
| deepseek-v4.1-flash | off | 50 | 3 / 3 | 74.0% | 3.3% | +70.7 pp | [+58.0, +82.7] pp | 1 of 36 |
| deepseek-v4.1-flash-think-low | on, effort low | 46 | 1 / 1 | 97.8% | 41.3% | +56.5 pp | [+41.3, +71.7] pp | 19 of 45 |
| glm-5.3 | off | 49 | 1 / 1 | 67.3% | 4.1% | +63.3 pp | [+49.0, +77.6] pp | 2 of 33 |
| qwen3-vl-30b | none, max_tokens 16,000 | 50 | 3 / 1 | 55.3% | 0.0% | +55.3 pp | [+42.0, +69.3] pp | 0 of 28 |

The last column counts first-attempt circuit passes among the specifications with a correct first TWIN answer.

### Table 6. Rules card on versus off (RQ4), paired by task or item

| Label | Items | Pairs | Card on | Card off | Difference (on - off) | 95% paired interval | Only on passes | Only off passes | McNemar p (exact) |
|---|---|---|---|---|---|---|---|---|---|
| gemma-4-31b | core (ABCDE) | 50 | 0.7% | 0.0% | +0.7 pp | [0.0, +2.0] pp | 0 | 0 | 1.000 |
| gemma-4-31b | READ items | 40 | 6.7% | 0.0% | +6.7 pp | [+0.8, +14.2] pp | 3 | 0 | 0.250 |
| gemma-4-31b | LOCATE, either position | 22 | 4.5% | 0.0% | +4.5 pp | [0.0, +12.1] pp | 2 | 0 | 0.500 |
| gemma-4-31b-think | core (ABCDE) | 50 | 15.3% | 2.0% | +13.3 pp | [+6.0, +22.0] pp | 9 | 0 | 0.004 |
| qwen3.8-flash-next | core (ABCDE) | 50 | 6.0% | 0.0% | +6.0 pp | [+2.0, +10.7] pp | 3 | 0 | 0.250 |
| qwen3.8-flash-next | READ items | 40 | 22.5% | 0.0% | +22.5 pp | [+12.5, +34.2] pp | 10 | 0 | 0.002 |
| qwen3.8-flash-next | LOCATE, either position | 22 | 47.0% | 27.3% | +19.7 pp | [-1.5, +40.9] pp | 6 | 3 | 0.508 |
| deepseek-v4.1-flash | core (ABCDE) | 50 | 3.3% | 2.0% | +1.3 pp | [-2.7, +6.7] pp | 1 | 1 | 1.000 |
| deepseek-v4.1-flash | READ items | 40 | 5.8% | 0.0% | +5.8 pp | [+1.7, +10.8] pp | 1 | 0 | 1.000 |
| deepseek-v4.1-flash | LOCATE, either position | 22 | 42.4% | 27.3% | +15.2 pp | [-3.0, +34.8] pp | 6 | 2 | 0.289 |
| qwen3-vl-30b | READ items | 40 | 0.0% | 0.0% | 0.0 pp | [0.0, 0.0] pp | 0 | 0 | 1.000 |
| qwen3-vl-30b | LOCATE, either position | 22 | 6.1% | 13.6% | -7.6 pp | [-22.7, +3.0] pp | 0 | 2 | 0.500 |

The card-off condition has one sample per item. Card-on rates use every sample of the condition primary; the "only ... passes" counts and the exact McNemar test use first samples. Core rows are copied from the generated report; READ and LOCATE rows are computed by `scripts/report_tables.py`.

### Table 7. Outcomes of all evaluated core answers, the pass rate among valid answers, and the most frequent reasons

| Label | Thinking | Pass | Built but wrong | Invalid answer | Passes among valid answers | Most frequent invalid codes | Most frequent failure labels |
|---|---|---|---|---|---|---|---|
| gemma-4-31b | off | 1 | 81 | 68 | 1 of 82 (1.2%) | E_DUPLICATE_COORD 46, E_IMPORT_MISMATCH 15, E_OUT_OF_BOUNDS 7 | F_INERT 59, F_WRONG_VALUE 13, F_TIMING 4 |
| gemma-4-31b-think | on | 23 | 34 | 93 | 23 of 57 (40.4%) | E_DUPLICATE_COORD 69, E_IMPORT_MISMATCH 13, E_OUT_OF_BOUNDS 8, E_PROPERTY_INVALID 2 | F_INERT 24, F_WRONG_VALUE 6, F_INIT 2 |
| qwen3.8-flash-next | off | 9 | 49 | 92 | 9 of 58 (15.5%) | E_DUPLICATE_COORD 42, E_IMPORT_MISMATCH 19, E_TRUNCATED 8, E_OUT_OF_BOUNDS 7 | F_INERT 37, F_WRONG_VALUE 6, F_INIT 3 |
| qwen3.8-flash-next-think | on, max_tokens 16,000 | 0 | 0 | 6 | no valid answer | E_TRUNCATED 6 | none |
| qwen3.8-flash-next-think-64k | on, max_tokens 64,000 | 15 | 1 | 31 | 15 of 16 (93.8%) | E_TRUNCATED 31 | F_INERT 1 |
| qwen3.8-flash-next-think-low | on, effort low | 3 | 0 | 10 | 3 of 3 (100.0%) | E_TRUNCATED 10 | none |
| deepseek-v4.1-flash | off | 5 | 84 | 61 | 5 of 89 (5.6%) | E_IMPORT_MISMATCH 32, E_DUPLICATE_COORD 12, E_BLOCK_LIMIT 6, E_OUT_OF_BOUNDS 4 | F_INERT 67, F_WRONG_VALUE 8, F_INIT 5 |
| deepseek-v4.1-flash-think | on | 3 | 0 | 0 | 3 of 3 (100.0%) | none | none |
| deepseek-v4.1-flash-think-low | on, effort low | 19 | 19 | 8 | 19 of 38 (50.0%) | E_TRUNCATED 7, E_OUT_OF_BOUNDS 1 | F_INERT 15, F_WRONG_VALUE 3, F_INIT 1 |
| glm-5.3 | off | 2 | 10 | 37 | 2 of 12 (16.7%) | E_TRUNCATED 18, E_PARSE 10, E_SCHEMA 5, E_IMPORT_MISMATCH 2 | F_INERT 4, F_WRONG_VALUE 4, F_INIT 1 |
| qwen3-vl-30b | none, max_tokens 16,000 | 0 | 10 | 40 | 0 of 10 (0.0%) | E_TRUNCATED 38, E_DUPLICATE_COORD 1, E_PROPERTY_INVALID 1 | F_INERT 4, F_WRONG_VALUE 4, F_INIT 1 |
| qwen3-vl-30b-64k | none, max_tokens 64,000 | 0 | 4 | 22 | 0 of 4 (0.0%) | E_TRUNCATED 16, E_PROPERTY_INVALID 4, E_DUPLICATE_COORD 2 | F_WRONG_VALUE 2, F_INERT 1, F_TIMING 1 |

Every sample counts as one answer here. The pass rate among valid answers divides passes by all circuits that were accepted and built, including those that failed the functional tests.

### Table 8. Answers, tokens and time per label (all tracks and conditions; the last four columns are for core answers)

| Label | max_tokens | Answers | Input tokens | Output tokens | Reasoning tokens (part of output) | Median output tokens | Median time (s) | 90th percentile time (s) | Cut off at max_tokens |
|---|---|---|---|---|---|---|---|---|---|
| gemma-4-31b | 16000 | 598 | 2,163,191 | 725,070 | 2 | 2577 | 30.0 | 124.3 | 0 of 150 |
| gemma-4-31b-think | 16000 | 250 | 776,897 | 1,777,805 | 1,239,102 | 8311 | 100.7 | 279.2 | 0 of 150 |
| qwen3.8-flash-next | 16000 | 598 | 2,083,695 | 3,678,403 | 0 | 7202 | 189.7 | 428.2 | 8 of 150 |
| qwen3.8-flash-next-think | 16000 | 6 | 20,349 | 96,000 | 96,000 | 16000 | 658.0 | 680.8 | 6 of 6 |
| qwen3.8-flash-next-think-64k | 64000 | 47 | 181,813 | 2,513,721 | 2,502,076 | 64000 | 1238.1 | 1597.4 | 31 of 47 |
| qwen3.8-flash-next-think-low | 16000 | 13 | 46,632 | 188,734 | 185,905 | 16000 | 355.6 | 447.6 | 10 of 13 |
| deepseek-v4.1-flash | 16000 | 598 | 2,112,403 | 1,081,728 | 0 | 2266 | 47.5 | 177.0 | 3 of 150 |
| deepseek-v4.1-flash-think | 64000 | 3 | 9,826 | 60,875 | 55,727 | 22451 | 1032.1 | 1419.4 | 0 of 3 |
| deepseek-v4.1-flash-think-low | 64000 | 96 | 238,906 | 1,479,326 | 1,406,981 | 26645 | 652.9 | 1568.7 | 7 of 46 |
| glm-5.3 | 16000 | 161 | 547,394 | 570,258 | 0 | 7753 | 475.7 | 1178.9 | 18 of 49 |
| qwen3-vl-30b | 16000 | 448 | 1,555,891 | 791,086 | 0 | 16000 | 154.4 | 187.1 | 38 of 50 |
| qwen3-vl-30b-64k | 64000 | 26 | 92,029 | 1,194,750 | 0 | 64000 | 607.2 | 855.5 | 16 of 26 |

All labels together: 2,844 answers and 23,986,782 tokens (9,829,026 input, 14,157,756 output). The last four columns cover the core answers of the condition primary.
