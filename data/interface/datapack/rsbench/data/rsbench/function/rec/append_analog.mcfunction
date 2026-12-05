function rsbench:calc/analog
data modify storage rsbench:rec page append value 0
execute store result storage rsbench:rec page[-1] int 1 run scoreboard players get #a_lo rsb
scoreboard players add #n rsb 1
data modify storage rsbench:rec page append value 0
execute store result storage rsbench:rec page[-1] int 1 run scoreboard players get #a_hi rsb
scoreboard players add #n rsb 1
