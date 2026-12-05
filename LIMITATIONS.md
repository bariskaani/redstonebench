# Limitations

These limits apply to the benchmark as documented on 30 November 2026, with the results of the first study added afterward. For counts that may change, such as verified references and the sizes of READ and LOCATE, the text gives the command that reports the current number. Citation keys refer to `report/references.bib`.

## 1. What the score is, in one paragraph

A task passes when a circuit submitted in one attempt matches the oracle on every checked tick of its finite test suite. Its score contributes to the pass rate on the pinned game version and station. This protocol does not establish general Minecraft skill, redstone or digital-logic competence outside the tasks, or performance with tools or feedback.

## 2. The test environment

**One game version.** The trials used an unmodified Minecraft Java Edition 1.21.5 dedicated server with the Redstone Experiments datapack off. Redstone differs across releases and between Java and Bedrock Edition. A circuit can pass here and fail elsewhere, or work elsewhere and fail here. [VERSIONS.md](VERSIONS.md) gives the exact environment.

**One station orientation.** Every model uses the same 32 x 12 x 36 build volume at a fixed origin, with inputs on the west and north faces, outputs on the east face and `+z` pointing south. This layout provides a common basis for comparing models. The study did not test whether a design survives a change in layout or orientation. The harness has no command or module for rotating the station or transforming circuits between stations.

**One palette.** The nine permitted block types are smooth stone, white concrete, glass, redstone block, wire, torch, wall torch, repeater and comparator (`data/palette/palette.v1.json`). Tasks exclude pistons, observers, hoppers, lamps, levers and all other game components. Although `rsbench score` recognises the condition name `extended`, the project has no extended palette, prompts or answers.

**Command placement has its own behaviour.** Calibration found two differences from player placement. A command can leave an unsupported component in the world until the game updates its support. A newly placed repeater or comparator beside an active input can also miss the signal until it receives a block update (VERSIONS.md, C10 and C11). The importer checks support and delivers those updates. A candidate’s score therefore depends on the specified import procedure.

**Where the station measures output.** Lamps take time to switch off. The harness reads fixed sense wires on the east face every tick. The lamps provide a visual display for the operator.

**Repeatability of the measurements.** Evaluation uses an accelerated rate of 10000 ticks per second (`config/rsbench.toml`). Calibration compared the traces of 14 fixtures over five clean starts, checked the delay fixtures at odd and even game times, and repeated three fixtures at the normal rate of 20 ticks per second. Their traces agreed. Each reference circuit also produced identical traces over five clean starts and a further run at 20 ticks per second (see `slow_rate` in `validation_status.json`). Each model attempt gets one clean start at the accelerated rate. An effect outside the calibration tests could give a different result at normal speed. To inspect an individual answer at that speed, run `rsbench eval task T04 FILE --watch`.

**Tick stepping.** Calibration C15 found that `tick sprint` advanced one extra tick while the game was frozen, consistent with the behaviour reported in MC-268324. The harness uses `tick step` instead. The tests may miss other effects.

## 3. The test suites are finite

Each combinational suite applies all valid inputs three times, in ascending, repeated and shuffled order. The circuit stays in place throughout. After each input change the suite allows 100 game ticks (GT) for settling, then checks every tick of a 10 GT window. A glitch that ends during the settling period escapes this check.

Stateful and temporal suites use fixed, seeded sequences of events. Passing them establishes how the circuit behaved on the histories tested. Each task records its sampled cases in `suite_info.coverage` in `data/tasks/Txx/suite.json`. The table lists those cases and the documented gaps.

| Task | What the suite samples | What it does not test |
|---|---|---|
| T21, T36 | 3 runs, 17 input edges, including the minimum spacing of 40 GT and levels of 300 GT | other spacings and longer histories |
| T22 | 5 input pulses at spacings 200, 260, 200 and 340 GT | other spacings and widths |
| T23, T24 | 4 edges of the named kind and 3 of the other, levels held 110 to 260 GT | other spacings |
| T25 | six enable windows in two runs (340 to 360 GT each); EN rises at five and falls at four different points of the 20 GT cycle; at least ten cycles checked in each window | shorter windows, the other points of the cycle |
| T26 | all four control combinations from both stored states and every change of a single input from every reachable state (21 held levels), plus 5 pulses | simultaneous release of START and RESET |
| T27, T40 | 16 single-input changes; both values stored and held | A and EN never change on the same tick, so simultaneous changes are not tested |
| T28 | 6 pulses, two 400 GT holds, RESET from both states | other histories |
| T29, T39 | 9 pulses with wrap-around, one 400 GT hold, RESET from every reachable count | other pulse spacings |
| T30 | 4 START pulses at spacings 200, 240 and 220 GT | other spacings |
| T43 | 16 captures by LOAD pulses, so that every pair of A and B is captured at least once; one 400 GT LOAD hold; RESET after two captures | other orders of the captures |
| T45 | 27 additions by LOAD pulses (23 of the 64 combinations of total and A; every total 0 to 15 is shown; two wrap-arounds), one 400 GT LOAD hold, RESET from the totals 6, 1 and 15 | the other 41 combinations of total and A |
| T46 | 87 presses in 10 runs; RESET with every progress count and with the lock open | simultaneous A and B presses (outside the input contract); wrong locks that need more than five internal states to pass (the audit enumerated all machines up to five states) |
| T47 | 26 events in 6 runs | RESET during a dispense pulse, because the pulse may start anywhere within 100 GT |
| T48 | 20 clock events, two 400 GT holds, RESET from every count 0 to 3 | longer histories |
| T49 | 3 + 2 + 17 + 1 complete runs and 17 + 1 cancellations: RESET offsets 20 to 180 GT in steps of 10 with the next START 320 GT later, and one RESET at offset 20 with the next START 40 GT later | a first stage that ends less than 20 GT after START rises is not interrupted in stage 1; a RESET less than 30 GT before the end of a run cannot tell a cancelled run from a finished one; in the busy test the second START comes 30 GT after the first only; the quick restart after a RESET is tested at one point only |

The right-hand column names specific gaps where the coverage record identifies them. Other rows leave behaviour outside their listed samples open. The suites for T31 through T35, T37 and T38 are exhaustive, as are the combinational tasks in A, B and E (T01 through T20, T41, T42, T44 and T50). The `timing` block in each `task.json` sets the permitted tolerance in GT. Crossing that bound causes an otherwise correct circuit to fail. A faulty circuit can pass if its observed timing falls within the bound.

**Gaps found by testing the suites themselves.** After reference verification, the stateful suites were tested against 156 correct variants and 500 deliberately wrong designs. For five tasks the audit also enumerated every small state machine (`tests/unit/test_suite_adversaries.py`). Initially, 88 wrong designs passed. The audit added runs or steps to T25, T26, T43, T45, T46, T48 and T49, and corrected the clock check and the descriptions of T23 and T24 (METHODOLOGY.md, section 15, rows 23 and 28). The test file lists each of the 21 remaining wrong designs as an expected failure and gives its reason. A change in one of those results becomes visible on the next test run. The six groups are listed below.

- **A short pulse on an unused output during settling** (11 designs, one per level-checked stateful task: T26 to T29, T39, T40, T43, T45 to T48). The task text says that unused outputs stay 0 at all times. These suites look at all eight outputs from 100 GT after each event until the next one, as the combinational suites do, so a pulse that is over within 100 GT is not seen. The temporal tasks (T21 to T25, T30, T36, T49) do check their unused outputs on every tick.
- **State that expires** (3 designs: T46 progress or open lock, T47 balance). Events always come 200 or 240 GT apart, so a memory that forgets after a longer pause is not exposed.
- **A latch that closes late** (T27, T40): A never changes sooner than 200 GT after EN falls.
- **T25:** a clock that stops by itself after ten or more cycles while EN is still 1 (the check asks for at least ten cycles in each window).
- **T26:** START and RESET released in the same tick (a memory whose set path is slower sets itself).
- **T49** (3 designs): START accepted again as soon as the third stage has begun; a controller that ignores START for up to 250 GT after the START of a completed run (complete runs are 300 GT apart); a level-sensitive START (within the input contract it cannot be told from an edge-sensitive one).

None of the 21 designs uses fewer parts than the correct design. Several would be difficult to build accidentally with this palette. A model submission with any of these defects could still pass its suite.

Every subtest must pass for the task to earn credit. For a finer breakdown, `rsbench score --json` reports the proportion of subtests passed under `subtest_accuracy`.

## 4. References and block limits

**What a verified reference establishes.** For each task, a reference circuit is meant to pass the full suite in the game. The references were not optimised for size. A task with no passing reference is marked unverified in `validation_status.json`. Use `rsbench ref status` for individual tasks or `rsbench doctor` for the summary. If fewer than 50 are verified, the unverified suites have no known passing in-game design. In that case `rsbench freeze` requires `--allow-unverified`.

**How block limits vary by task.** The interface manifest defines `block_limit_rule` as `max(64, ceil(3 x reference block count))`, capped at 4096. An answer above its limit is invalid even if the circuit would work. A task without a measured reference size uses the global cap of 4096, so the limits can be tighter for some tasks than for others. Run `rsbench tasks list` to see them. A blank limit means the global cap applies.

**What the efficiency comparison measures.** For each passing answer, the report compares its block count with the reference circuit’s count. The ratio does not assess other qualities of a redstone design.

## 5. The prompt

**Text only.** The primary prompt gives the specification, terminals and rules in text and adds a block list for REPAIR. Visual reasoning from a rendered image is untested, while the ability to interpret coordinates can affect the result. `rsbench render` produces PNGs for human inspection. Neither the VISION nor the image-to-structure variant is implemented.

**A small rules card stands in for game knowledge.** The prompt includes a short card (`data/rules_card/rules_card.v1.md`, with its sources in `rules_card.v1.sources.json`) of rules that were measured in the benchmark's own server. It is a hint, not a course. Whether it helps is measured by the `card-off` condition (`run_models.ps1 -Conditions primary,card-off`), which doubles the number of requests. A model's score is therefore a score with this particular card. Prompt wording and format also change results (see `sclar2024sensitivity`); all models get the same prompt files, checked by hash, but the benchmark does not measure prompt sensitivity.

**One shot, no feedback.** The model sees no result from the game and cannot revise. A feedback round (condition `revision`) is not implemented: the condition name exists in the records code and in `rsbench score --condition`, but there is no prompt generator and no collection path for it.

**Models are not given equal budgets in every respect.** The model list sets a different `max_output_tokens` per model (16000 for most EVREN labels; 64000 for the thinking labels of `deepseek-v4.1-flash` and for the labels ending in `-64k` in `config/models.yaml`), and on EVREN the thinking tokens share this budget with the answer. EVREN also ends a request after about 30 minutes, so a slow model cannot use a large budget, and tasks whose answers take longer have no answer. No sampling parameters are sent. An answer cut off by the output limit is archived as truncated and counted as a failed attempt. `rsbench collect status` lists truncated, refused and empty answers per model. Differences in score between models may partly come from these settings.

## 6. Statistics

**Fifty tasks give wide intervals.** The unit of analysis is the task, not the sample: samples of the same task are not independent. `rsbench score` prints 95 percent intervals from a bootstrap over tasks (see `miller2024errorbars`) and paired comparisons with a Holm correction. `rsbench score --json` has the key `mde` with the smallest differences that 50 tasks can detect under stated assumptions, and `rsbench report` prints the same table in `REPORT.md`. They are approximations from a normal model. The support flag is computed from the paired interval for the difference between the models. If that interval includes zero, `rsbench score` reports "supported: no".

**Samples per item.** The default in `config/models.yaml` is `samples: 3`. The evaluator also accepts a single sample and flags that choice. It reports both pass@1 and pass@k because success on a single attempt and success within k attempts answer different questions.

**Provisional data.** Both `rsbench score` and the report flag a model when it has missing, failed or non-official records.

**Comparing tracks.** The core pass rate uses BUILD and REPAIR. TWIN, READ and LOCATE each have their own score. The embodiment gap compares core and TWIN performance on shared specifications. Their difficulty can differ because TWIN asks for outputs or traces, whereas the core tasks require a design or repair.

**Interpreting READ and LOCATE.** READ uses faulty variants so that the public items do not disclose working references. Some variants have degenerate behaviour, such as an output stuck at zero. READ therefore tests how well a model interprets a faulty circuit. LOCATE accepts the injected fault position and neighbouring positions where a single edit repaired the circuit in the game. Other valid repairs may exist beyond those tested, so the accepted sets can be incomplete and the scores are lower bounds. Both tracks have few items and wide intervals. Their inventories are in `data/read/index.json` and `data/locate/index.json`.

## 7. Contamination and leakage

**Possible training contamination once published.** The tasks, suites and prompts will be public. A model trained after publication may have seen them. The canary line in task records and exported prompts (`CANARY.txt`) helps to find a verbatim leak: if a model can complete the GUID, the completion is evidence of exposure and a reason to investigate training contamination (the practice comes from BIG-bench, `srivastava2023bigbench`). It does not prevent a leak, it does not detect a paraphrased one, and it only works for models whose providers filter or allow the test. Held-out parametric variants of the tasks, which would give a private split, are not implemented.

**Cross-track exposure.** The prompts of one track can contain a solution, or nearly a solution, of an item in another. A REPAIR prompt shows a circuit that differs from a working one by at most two blocks. For example, T38 shows a full-adder circuit and T12 asks for a full adder, T39 shows a modulo-4 counter and T29 asks for a two-bit counter. TWIN prompts contain the public test vectors or event sequences of the same specification. READ and LOCATE prompts show circuits that are derived from the references: every READ circuit and every LOCATE mutant is a single-fault variant that fails its source task's suite in the game, so none is a working solution, but each is one change away from one. Prompts of different tracks, and of different tasks, must therefore never share a conversation or a context. `rsbench collect run` sends every prompt as an independent request. In manual mode, which `rsbench responses import` also serves, open a new conversation for each prompt. The harness cannot check that you did.

**Salted hashes are not secure for small answer spaces.** The public self-check of TWIN answers uses `sha256(salt + canonical answer JSON)`. The salt is stored next to the hash (`data/twin/answer_hashes.json`). For a small answer space, such as the two rows of a NOT gate, anyone can enumerate the answers and match the hash. The hashes deter casual scraping and let a person check an answer without the private files. They do not protect the answers. The private expected answers of the derived tracks are under `private/answers/`, which the public release leaves out. An audit before the first publication (5 December 2026) recovered the accepted positions of all 22 LOCATE items from their hashes in seconds, and found that most negative controls of the tasks differ from the private reference circuit in one to six blocks. The public release therefore leaves out the answer-hash files and the negative controls as well.

## 8. Models and providers

**Demonstration runs.** The command `rsbench demo run` produces the reference, mixed, near-miss and empty submissions to exercise the pipeline. Their labels begin with `demo-` and the reports mark their records unofficial and display “(demo)”. The raw `demo-reference` submissions contain the private reference designs.

**Reproducing a hosted run.** A provider may update, replace or reroute a model while keeping its name. Even with the same prompt and settings, the answer can change from one day to the next. Each archived answer envelope records the configured model ID, the name returned by the provider (`response_model`), the time, usage and provider request ID. The graded record carries all but the request ID. These fields identify the recorded request as closely as the service allows. Running the same label later can still give a different result.

**Checking model IDs.** The configuration was checked against provider pages on 11 and 12 November 2026 and the EVREN fleet page on 30 November 2026. Check the IDs again on the day of a run with `rsbench collect check`. Without `--ping` it lists the available models without sending a prompt or incurring a charge.

**EVREN's free period.** EVREN's official page said, when it was checked on 30 November 2026, that inference is free until 1 December 2026, and no price for later was announced (`evren2026llm`, `evren2026credits`; re-check before you rely on it). The fleet was slow at that time. The free period ended on 2 December 2026 at 00:30 Turkish time; the answers of the first study collected after that cost about 20 CR of the account's sign-up credit (see the [study usage records](reports/2026-12-01/run_usage.md)). Later runs cost money at the platform's price list or may not be possible at all. EVREN is a government platform run by the Savunma Sanayii Baskanligi (SSB); its availability, limits and terms can change. The terms of use must be accepted once per account (`rsbench collect evren-terms`). Other providers' terms apply to other models.

**Free-tier alternatives are less certain.** The limits quoted for Google AI Studio, OpenRouter's free models and Groq come from third-party and provider pages (`openrouter2026freeapis`, `geminiratelimits`) that change often, and prompts sent to some free tiers can be used by the provider to improve its products. Check before you send benchmark prompts there.

## 9. What was not built

The following features had no corresponding command, module, dataset or run in the inspected project.

- No feedback and revision round (condition `revision`).
- No extended palette (condition `extended`).
- No held-out parametric variants and no private split.
- No VISION variants and no image-to-structure items (the renderer `rsbench render` exists, but no prompt uses its images).
- No TRANSFORM items and no rotation-robustness test.
- No GameTest regression pack.
- No run on a second machine or in a second environment. The calibration and all reference runs were made on one Windows computer. The `main` station is the only source of official results by design.
- The results in this repository come from one study: five open-weight models of one provider, run from 30 November to 2 December 2026 (`REPORT.pdf`, `reports/2026-12-01/`). No frontier model and no second provider were evaluated, and most labels have one sample per item.

## 10. Scope of the claim

The authors’ related-work search was dated 11 November 2026. Within that search, RedstoneBench’s distinguishing combination was single-attempt digital-logic synthesis and repair with execution checks in Minecraft redstone. Earlier work includes SciCrafter (`zhou2026scicrafter`), the closest match, which uses an interactive agent. The report compares the two evaluation protocols.
