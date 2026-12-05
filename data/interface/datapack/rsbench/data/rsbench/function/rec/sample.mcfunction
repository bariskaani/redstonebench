function rsbench:calc/mask
scoreboard players operation #rt rsb = #tick rsb
scoreboard players operation #rt rsb -= #arm_tick rsb
execute if score #mode_full rsb matches 1 run function rsbench:rec/store_full
execute if score #mode_full rsb matches 0 unless score #m rsb = #prev rsb run function rsbench:rec/store_change
scoreboard players operation #prev rsb = #m rsb
scoreboard players add #samples rsb 1
