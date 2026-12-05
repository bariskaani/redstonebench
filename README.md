# RedstoneBench

Can a language model turn a digital-logic specification into a working Minecraft circuit? RedstoneBench asks for a list of redstone blocks, places them on a Minecraft Java Edition 1.21.5 server and drives the inputs. The evaluator compares each game tick’s output against an oracle. Grading uses the circuit’s behaviour on the server, without a simulator or language-model judge.

This repository accompanies the CMPE/EEEN 566 term project, “Original LLM Benchmark”. It contains the dataset, evaluation methodology, results of the first study and written report.

![How one answer is graded: prompt, model, validation, placement in the game, run, comparison with the oracle, and the four outcomes](report/fig/fig01_pipeline.png)

## What a model is asked to do

| Track | Items | The model receives | The model returns | Graded by |
|---|---|---|---|---|
| BUILD (core) | 40 | a specification, the terminals, the limits, the legal blocks, a card of game rules | a block list | execution in the game |
| REPAIR (core) | 10 | a broken block list and the specification | at most two block edits | execution in the game |
| TWIN (control) | 50 | the same specification without Minecraft | the expected outputs | the same oracle |
| READ | 40 | a circuit's block list and a question | a truth table, a signal strength or a latency | measurement in the game |
| LOCATE | 22 | a broken block list and the specification | up to two fault positions | a validated fault set |

Only BUILD and REPAIR contribute to the core pass rate. Across those 50 tasks, a circuit earns a pass by satisfying every subtest. TWIN, READ and LOCATE each have a separate score.

## Results of the first study

Between 30 November and 2 December 2026, the study graded 2,844 answers from five open-weight models served by one provider. Runs used the thinking-off or model-default setting, with additional thinking runs where the model and service permitted them.

| Model | Core pass rate, thinking off | Core pass rate, thinking on |
|---|---|---|
| gemma-4-31b | 0.7% | 15.3% |
| qwen3.8-flash-next | 6.0% | 31.9% (47 of 50 tasks, 64,000 output tokens) |
| deepseek-v4.1-flash | 3.3% | 41.3% (46 of 50 tasks, low reasoning effort) |
| glm-5.3 | 4.1% (49 of 50 tasks) | not run |
| qwen3-vl-30b | 0.0% | no thinking mode |

![Core pass rate of every run label with its 95% interval, grouped by model, thinking off and on](report/fig/fig05_core_results.png)

Across the evaluated configurations:

- With thinking off or unavailable, the highest observed core pass rate was 6%.
- Without thinking, the same models answer 55% to 81% of the same specifications correctly in the TWIN control, where no circuit has to be built. These models more often predicted the required behaviour than produced a layout that exhibited it in the game.
- The three models with enough answers for a thinking-on comparison each achieved a higher observed core pass rate in that setting.
- For the five labels that cover all 50 tasks, between 41% and 80% of the answers are rejected before any logic is tested, for example because two blocks share one coordinate or a component has no supporting block. The score therefore measures format and geometry discipline as well as logic.

The [research report](REPORT.pdf) gives the estimates, intervals and paired comparisons.

## What is in this repository

| Path | Content |
|---|---|
| [REPORT.pdf](REPORT.pdf) | the report of the first study |
| [report/fig/](report/fig/) | the figures of the report, as PNG images |
| [report/references.bib](report/references.bib) | the references that the report and the documents cite |
| [data/](data/) | the dataset: task definitions with oracles and test suites, the prompts of all tracks, the TWIN, READ and LOCATE items, the broken circuits of the repair tasks |
| [DATASET_CARD.md](DATASET_CARD.md) | the datasheet of the dataset |
| [METHODOLOGY.md](METHODOLOGY.md) | how answers are validated, placed, measured and scored |
| [LIMITATIONS.md](LIMITATIONS.md) | what the benchmark does not show |
| [results/](results/) | Grading records for answered attempts and explicit records for unsubmitted core attempts |
| [reports/2026-12-01/](reports/2026-12-01/) | the tables and figures the report quotes |
| `calibration/`, `VERSIONS.md`, `FREEZE.json`, `validation_status.json` | the measured behaviour of the game on the test station, the pinned versions and hashes, and the verification status of every reference circuit |

The course copy contains the evaluator source (`src/`), raw model answers (`responses/`), reference designs and answer keys (`private/`). The methodology also describes negative controls under `data/tasks/Txx/negatives/`. Most of those designs differ from a working reference by only a few blocks. This public edition omits those materials and the TWIN, READ and LOCATE answer-hash files. Its repair records withhold edit coordinates and candidate-design fingerprints. Its control-track records withhold expected answers, accepted positions and hashes that could be used to check guesses.

## Limitations

- All five open-weight models came from one provider. Early requests were free and later requests used account credit. The study did not evaluate frontier models.
- Most configurations have one sample per item. The report marks runs that cover only part of the task set as provisional.
- Scores hold for one game version, one test station and one prompt per item.

The [limitations](LIMITATIONS.md) explain the scope of these comparisons.

## Licence and use

The dataset is licensed under CC BY 4.0 (`LICENSE-DATA.md`). Task records and exported prompts carry the canary line in `CANARY.txt`. Please do not use the data to train models. RedstoneBench is not an official Minecraft product and is not approved by or associated with Mojang or Microsoft; no game assets and no server files are part of this repository.
