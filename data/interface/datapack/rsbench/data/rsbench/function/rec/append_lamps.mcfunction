function rsbench:calc/lamps
data modify storage rsbench:rec page append value 0
execute store result storage rsbench:rec page[-1] int 1 run scoreboard players get #l rsb
scoreboard players add #n rsb 1
