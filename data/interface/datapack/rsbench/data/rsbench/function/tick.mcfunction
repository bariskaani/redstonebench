# Runs once per executed game tick, before the world update of that tick.
scoreboard players add #tick rsb 1
execute if score #armed rsb matches 1 run function rsbench:rec/sample
execute if score #lock rsb matches 0 run function rsbench:panel/tick
