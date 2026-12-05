data modify storage rsbench:rec page append value 0
execute store result storage rsbench:rec page[-1] int 1 run scoreboard players get #rt rsb
scoreboard players add #n rsb 1
data modify storage rsbench:rec page append value 0
execute store result storage rsbench:rec page[-1] int 1 run scoreboard players get #m rsb
scoreboard players add #n rsb 1
execute if score #n rsb >= #page_ints rsb run function rsbench:rec/flush
