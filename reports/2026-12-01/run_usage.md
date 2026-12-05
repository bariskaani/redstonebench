### Tokens, time and cut-off answers per label

| Label | Condition | Tracks | Items | Answers | Input tokens | Output tokens | of which reasoning | Median output | Median time (s) | 90th pct. time (s) | Cut off at the ceiling |
|---|---|---|---|---|---|---|---|---|---|---|---|
| evren-deepseek-v4.1-flash | primary | CORE | 50 | 150 | 569,820 | 463,142 | 0 | 2,266 | 47.5 | 177.0 | 3 |
| evren-deepseek-v4.1-flash | primary | TWIN | 50 | 150 | 191,139 | 96,980 | 0 | 417 | 12.2 | 40.6 | 0 |
| evren-deepseek-v4.1-flash | primary | READ | 40 | 120 | 695,373 | 255,038 | 0 | 306 | 10.2 | 372.6 | 8 |
| evren-deepseek-v4.1-flash | primary | LOCATE | 22 | 66 | 289,995 | 44,665 | 0 | 35 | 6.5 | 100.8 | 0 |
| evren-deepseek-v4.1-flash | card-off | CORE | 50 | 50 | 121,940 | 172,261 | 0 | 2,131 | 34.0 | 160.3 | 2 |
| evren-deepseek-v4.1-flash | card-off | READ | 40 | 40 | 177,391 | 35,285 | 0 | 108 | 4.4 | 69.4 | 0 |
| evren-deepseek-v4.1-flash | card-off | LOCATE | 22 | 22 | 66,745 | 14,357 | 0 | 35 | 4.6 | 76.0 | 0 |
| evren-deepseek-v4.1-flash-think | primary | CORE | 3 | 3 | 9,826 | 60,875 | 55,727 | 22,451 | 1032.1 | 1419.4 | 0 |
| evren-deepseek-v4.1-flash-think-low | primary | CORE | 46 | 46 | 173,893 | 1,391,825 | 1,352,339 | 26,645 | 652.9 | 1568.7 | 7 |
| evren-deepseek-v4.1-flash-think-low | primary | TWIN | 50 | 50 | 65,013 | 87,501 | 54,642 | 617 | 19.5 | 127.6 | 0 |
| evren-gemma-4-31b | primary | CORE | 50 | 150 | 580,257 | 396,438 | 0 | 2,577 | 30.0 | 124.3 | 0 |
| evren-gemma-4-31b | primary | TWIN | 50 | 150 | 214,263 | 120,679 | 0 | 497 | 20.6 | 94.5 | 0 |
| evren-gemma-4-31b | primary | READ | 40 | 120 | 704,118 | 44,330 | 0 | 313 | 26.2 | 101.7 | 0 |
| evren-gemma-4-31b | primary | LOCATE | 22 | 66 | 293,157 | 12,512 | 2 | 30 | 13.7 | 66.1 | 0 |
| evren-gemma-4-31b | card-off | CORE | 50 | 50 | 124,469 | 133,030 | 0 | 2,306 | 148.1 | 256.8 | 0 |
| evren-gemma-4-31b | card-off | READ | 40 | 40 | 179,546 | 15,359 | 0 | 313 | 4.4 | 52.2 | 0 |
| evren-gemma-4-31b | card-off | LOCATE | 22 | 22 | 67,381 | 2,722 | 0 | 30 | 1.8 | 13.3 | 0 |
| evren-gemma-4-31b-think | primary | CORE | 50 | 150 | 580,707 | 1,208,664 | 826,557 | 8,311 | 100.7 | 279.2 | 0 |
| evren-gemma-4-31b-think | primary | TWIN | 50 | 50 | 71,571 | 155,944 | 116,347 | 1,778 | 120.8 | 325.3 | 1 |
| evren-gemma-4-31b-think | card-off | CORE | 50 | 50 | 124,619 | 413,197 | 296,198 | 7,913 | 336.3 | 592.9 | 0 |
| evren-glm-5.3 | primary | CORE | 49 | 49 | 180,211 | 420,765 | 0 | 7,753 | 475.7 | 1178.9 | 18 |
| evren-glm-5.3 | primary | TWIN | 50 | 50 | 64,562 | 36,036 | 0 | 420 | 13.6 | 48.9 | 0 |
| evren-glm-5.3 | primary | READ | 40 | 40 | 212,423 | 101,141 | 0 | 161 | 12.1 | 651.2 | 6 |
| evren-glm-5.3 | primary | LOCATE | 22 | 22 | 90,198 | 12,316 | 0 | 35 | 4.1 | 30.4 | 0 |
| evren-qwen3-vl-30b | primary | CORE | 50 | 50 | 187,639 | 625,797 | 0 | 16,000 | 154.4 | 187.1 | 38 |
| evren-qwen3-vl-30b | primary | TWIN | 50 | 150 | 203,400 | 137,921 | 0 | 427 | 3.3 | 14.6 | 0 |
| evren-qwen3-vl-30b | primary | READ | 40 | 120 | 659,370 | 18,701 | 0 | 110 | 1.4 | 4.4 | 0 |
| evren-qwen3-vl-30b | primary | LOCATE | 22 | 66 | 278,532 | 1,838 | 0 | 28 | 0.7 | 1.1 | 0 |
| evren-qwen3-vl-30b | card-off | READ | 40 | 40 | 164,510 | 6,215 | 0 | 110 | 2.2 | 5.6 | 0 |
| evren-qwen3-vl-30b | card-off | LOCATE | 22 | 22 | 62,440 | 614 | 0 | 28 | 0.8 | 0.9 | 0 |
| evren-qwen3-vl-30b-64k | primary | CORE | 26 | 26 | 92,029 | 1,194,750 | 0 | 64,000 | 607.2 | 855.5 | 16 |
| evren-qwen3.8-flash-next | primary | CORE | 50 | 150 | 571,473 | 1,125,114 | 0 | 7,202 | 189.7 | 428.2 | 8 |
| evren-qwen3.8-flash-next | primary | TWIN | 50 | 150 | 214,107 | 189,870 | 0 | 496 | 8.4 | 58.9 | 0 |
| evren-qwen3.8-flash-next | primary | READ | 40 | 120 | 666,510 | 1,009,379 | 0 | 8,936 | 133.9 | 181.0 | 0 |
| evren-qwen3.8-flash-next | primary | LOCATE | 22 | 66 | 281,556 | 479,909 | 0 | 7,913 | 125.9 | 208.4 | 0 |
| evren-qwen3.8-flash-next | card-off | CORE | 50 | 50 | 120,641 | 355,225 | 0 | 6,730 | 110.7 | 213.8 | 2 |
| evren-qwen3.8-flash-next | card-off | READ | 40 | 40 | 166,290 | 350,414 | 0 | 9,131 | 108.6 | 134.9 | 0 |
| evren-qwen3.8-flash-next | card-off | LOCATE | 22 | 22 | 63,118 | 168,492 | 0 | 8,009 | 96.2 | 121.1 | 0 |
| evren-qwen3.8-flash-next-think | primary | CORE | 6 | 6 | 20,349 | 96,000 | 96,000 | 16,000 | 658.0 | 680.8 | 6 |
| evren-qwen3.8-flash-next-think-64k | primary | CORE | 47 | 47 | 181,813 | 2,513,721 | 2,502,076 | 64,000 | 1238.1 | 1597.4 | 31 |
| evren-qwen3.8-flash-next-think-low | primary | CORE | 13 | 13 | 46,632 | 188,734 | 185,905 | 16,000 | 355.6 | 447.6 | 10 |

The 2,844 archived answers used 23,986,782 tokens (9,829,026 input and 14,157,756 output). The envelopes recorded 0.00 USD in the dollar-cost field. The paid phase used about 20 CR of account credit.

### Requests that failed after all retries

| Label | HTTP status | Provider code | Failed requests |
|---|---|---|---|
| evren-deepseek-v4.1-flash | 429 | fair_share_limit_exceeded | 16 |
| evren-deepseek-v4.1-flash-think-low-256k | 500 | HttpStatusError | 1 |
| evren-gemma-4-31b | 429 | fair_share_limit_exceeded | 4 |
| evren-gemma-4-31b-think | 429 | fair_share_limit_exceeded | 4 |
| evren-glm-5.3 | 503 | model_capacity_exhausted | 40 |
| evren-glm-5.3 | 429 | fair_share_limit_exceeded | 28 |
| evren-qwen3.8-flash-next-think-256k | 500 | HttpStatusError | 1 |

Each entry counts a request that exhausted its retries without producing an answer. A request can involve several HTTP attempts. Later requests for the same item are distinct.
