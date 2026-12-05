function rsbench:calc/mask
function rsbench:calc/analog
function rsbench:calc/lamps
data modify storage rsbench:probe snap set value [0,0,0,0]
execute store result storage rsbench:probe snap[0] int 1 run scoreboard players get #m rsb
execute store result storage rsbench:probe snap[1] int 1 run scoreboard players get #a_lo rsb
execute store result storage rsbench:probe snap[2] int 1 run scoreboard players get #a_hi rsb
execute store result storage rsbench:probe snap[3] int 1 run scoreboard players get #l rsb
