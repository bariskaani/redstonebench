### Duplicate-coordinate sensitivity check on the development station

This unofficial check re-evaluated answers rejected for duplicate coordinates. One repair dropped exact repeats. The other kept the final entry at each coordinate. Neither repair produced a passing circuit in this set.

| Label | Answers rejected for a duplicate coordinate | Only exact repeats | Pass after dropping exact repeats | Pass with the last entry kept | Built but wrong with the last entry kept | Invalid for another reason with the last entry kept |
|---|---|---|---|---|---|---|
| deepseek-v4.1-flash | 12 | 5 | 0 | 0 | 7 | 5 |
| gemma-4-31b | 46 | 25 | 0 | 0 | 32 | 14 |
| gemma-4-31b-think | 69 | 23 | 0 | 0 | 13 | 56 |
| glm-5.3 | 1 | 1 | 0 | 0 | 1 | 0 |
| qwen3-vl-30b | 1 | 0 | 0 | 0 | 1 | 0 |
| qwen3-vl-30b-64k | 2 | 0 | 0 | 0 | 0 | 2 |
| qwen3.8-flash-next | 42 | 8 | 0 | 0 | 10 | 32 |
