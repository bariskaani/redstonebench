# Macro: {full:0|1, analog:0|1, lamps:0|1}. The first sample is taken in the next executed tick.
$scoreboard players set #mode_full rsb $(full)
$scoreboard players set #mode_analog rsb $(analog)
$scoreboard players set #mode_lamps rsb $(lamps)
data modify storage rsbench:rec pages set value []
data modify storage rsbench:rec page set value []
scoreboard players set #n rsb 0
scoreboard players set #pages rsb 0
scoreboard players set #samples rsb 0
scoreboard players set #prev rsb -1
scoreboard players operation #arm_tick rsb = #tick rsb
scoreboard players add #arm_tick rsb 1
scoreboard players set #armed rsb 1
