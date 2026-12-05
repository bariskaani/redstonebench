# RedstoneBench: versions

This snapshot records the study environment at 2026-12-01T21:37:11+00:00, when `rsbench versions --write` captured the versions and hashes below. Calibration and freeze status refer to that snapshot.

## Pinned game environment

| Item | Value |
|---|---|
| Game | Minecraft Java Edition 1.21.5, vanilla dedicated server, no mods |
| Release time (Mojang manifest) | 2025-03-25T12:14:58+00:00 |
| server.jar SHA-1 | `e6ec2f64e6080b9b5d9b471b291c33cc7f509733` (57269758 bytes), verified against Mojang's version manifest on 2026-11-30T14:17:44+00:00 |
| Download | `https://piston-data.mojang.com/v1/objects/e6ec2f64e6080b9b5d9b471b291c33cc7f509733/server.jar` (fetched at install time, never committed or redistributed) |
| Data pack format | 71 (the datapack is written for 71) |
| Data version | 4325 |
| Java required by the jar | 21 |
| Java runtime used | openjdk version "21.0.13.1" 2026-11-17 LTS (OpenJDK21U-jre_x64_windows_hotspot_21.0.13.1_2.zip, SHA-256 `e15ee1e54a5a3b38027a09cedfa87bc3348d7dd3ce50866dd3d9671d7fffc6c1`) |
| Game rules | randomTickSpeed=0, doDaylightCycle=false, doWeatherCycle=false, doMobSpawning=false, doFireTick=false, commandBlockOutput=false, logAdminCommands=false, spawnRadius=0 |
| World | superflat (bedrock, 2 dirt, grass), no structures, peaceful, `pause-when-empty-seconds=-1` |
| Experimental packs | Redstone Experiments, Minecart Improvements and Trade Rebalance are off |

A newer Minecraft release was available when the project was built. Every game measurement in the study used Java Edition 1.21.5 with the settings above.

## Benchmark versions

| Part | Version | Hash |
|---|---|---|
| Benchmark | 1.0 | - |
| Interface | 1.0 | manifest `165938ff8aacb0e2bdd10d54d5a12085ac8bf6b95346ce59c19391fe35b7539e` |
| Palette | 1.0 | - |
| Dataset | 1.0 | `c3b53d0cdeec61dd41d8f0055238d2a0ce21b8962b44ab22aee462c34f2e97d0` |
| Harness | 0.1.0 | source `7a1d6aa99191dc257ba4c6b7fb30ea4944e8cfbf3777692b1d2f3a1b183cafec` |
| Rules card | 1.0 | `6b120ce2b835b86e855257e4acbb9a2c947077d6c2fdc593d5ffc1f99c397411` |
| Datapack | pack_format 71 | `03350bc3d113238d42096e50f0cd9dc6fc643bed539a9493ca9cdc7ea9f9feff` |
| Submission schema | 2.0 | - |

Calibration: **fresh**, id `1be43c0e88e9b7df`, run 2026-11-30T18:36:30+00:00, 20 tests

Freeze: dataset 1.0 frozen on 2026-12-01T21:37:09+00:00

## Controller environment

| Item | Value |
|---|---|
| Python | 3.14.0 (CPython) |
| Operating system | Windows 11 |
| click | 8.5.1 |
| PyYAML | 6.0.4 |
| jsonschema | 4.26.0 |
| numpy | 2.5.5 |
| matplotlib | 3.11.2 |
| httpx | 0.29.0 |
| fastapi | 0.165.0 |
| uvicorn | 0.55.0 |
| pillow | 13.0.0 |
| pytest | 9.2.0 |

## Platform facts: what the game confirmed

The original specification used V for facts checked against an official source and C for claims to test on the station. A row marked V/C uses both. The observations below distinguish the configured settings from behaviour measured in the pinned game. Where a proposed rule failed, the harness follows the measurement. GT means game ticks.

| Claim | Label | Observed in the pinned game | Where it is recorded |
|---|---|---|---|
| Minecraft 1.21.5 uses data pack format 71, data version 4325 and Java 21 | V | The verified server jar lists all three values in version.json. | `rsbench doctor`, check `server version` |
| Datapacks use the singular directories `function/` and `tags/function/` | V/C | The generated pack loaded with these directory names. The server log showed no datapack warning. | `rsbench station build` |
| An empty dedicated server pauses after 60 s unless `pause-when-empty-seconds=-1` | V | With this property set to -1 and 0 players online, the free-running clock kept ticking. | calibration C13_free_running_clock |
| Minecraft 1.21.5 expects camelCase game rule names | V | The server accepted `gamerule randomTickSpeed 0` and rejected `gamerule random_tick_speed`. | `rsbench doctor`, check `game rules` |
| Text components use SNBT | V | The display test used SNBT components for text_display entities and tellraw. | calibration C16_display |
| `tick step N` should advance exactly N ticks | V/C | The datapack counter and `time query gametime` both advanced by N for N = 1, 2, 3, 7, 50, 333 and 1000. The evaluator checks both counters after every step. | calibration C15_exact_stepping and `Station.step` |
| A frozen server can run one extra tick during `tick sprint` (MC-268324) | C | `tick sprint 5` advanced the server 6 ticks. The harness does not use sprint. | calibration C15_exact_stepping |
| RCON uses 1446-byte request and 4096-byte response-fragment limits, with one request in flight | V | The station accepted a 1446-byte request. The client reassembled a 12 kB response. | calibration C14_rcon_limits |
| Repeater and comparator `facing` identifies the input side | C | Tests confirmed the input side for all four facings of each device. | calibration C4_orientation |
| Expected delays in GT are dust 0, repeater 2 x delay setting, torch 2 and comparator 2 | C | Each device matched its expected delay. In a relay, the measured delays added together. | calibration C5_delays |
| Each block of a dust line reduces signal strength by 1 | C | Lines of 1 to 16 blocks followed the expected decay. | calibration C3_logic_levels |
| An isolated wire placed with `setblock` keeps its declared side properties | C | The default wire formed a dot. A wire explicitly placed as a cross stayed a cross. | calibration C6_dust_shape |
| Lamps turn on immediately and turn off 4 GT later | V | The display buffer added 2 GT. From a change at the sense cell the lamp took +2 GT to turn on and +6 GT to turn off. The grader reads the sense cell. | calibration C7_display_latency |
| Placing a block with `setblock` should enforce normal support rules | C | Unsupported wire disappeared immediately. An unsupported torch, repeater or comparator stayed until its support side received a block update. The importer checks support explicitly. | calibration C10_support_rules |
| Newly placed components should respond during the settle window | C | A command-placed repeater or comparator ignored an already active input until a block update arrived. The importer sends one update to each gate. | calibration C11_wakeup |
| Clearing the volume and advancing 40 GT should produce a clean start | C | A burnt-out torch can schedule a tick 160 GT ahead. The 10 GT check left a pending tick that suppressed the first update of a new block in the same position. A 200 GT flush reproduced the clean trace. The station uses 200 GT. | calibration C12_clean_start |
| Clean starts, tick parity and tick rate should leave the output trace unchanged | C | Traces matched for 14 fixtures across 5 clean starts. The delay test gave the same trace with odd and even input times. Three fixtures gave the same traces at 20 ticks/s and the accelerated rate. | calibration C9_determinism |
| Rules card details for wire, glass, torch power, comparator inputs, repeater locking and output terminals | C | Wire connected to redstone blocks, torches, comparators and both ends of repeaters. It did not connect to a repeater’s side or an ordinary solid block. Glass never became powered. A torch on a redstone block stayed off. A comparator accepted a redstone block or another comparator’s output as a side input. A comparator could lock a repeater, and an output terminal read the comparator’s own strength. | calibration C20_card_details |
| Minecraft 1.21.5 lacks the JSON-RPC Server Management Protocol | V | The harness controlled the server through RCON. | - |
| The experimental Redstone Experiments pack must stay off | V | Only `vanilla` and `file/rsbench` were enabled at the station. | `rsbench doctor`, check `datapacks` |

## Local workaround

On the Windows installation used in the study, the profile folder contained a space and `%TEMP%` resolved to an 8.3 short path. Java could not open its internal selector pipe over a Unix-domain socket there. Startup failed with `Unable to establish loopback connection` and `Invalid argument: connect`. The launcher passes `-Djdk.net.unixdomain.tmpdir=<instance>/tmp` to give Java a usable socket directory. The setting applies to startup and leaves the game behaviour unchanged.
