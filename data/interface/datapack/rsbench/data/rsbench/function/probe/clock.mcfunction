# Writes [datapack tick counter, game time, lock flag, armed flag] for one cheap consistency read.
data modify storage rsbench:probe clock set value [0,0,0,0]
execute store result storage rsbench:probe clock[0] int 1 run scoreboard players get #tick rsb
execute store result storage rsbench:probe clock[1] int 1 run time query gametime
execute store result storage rsbench:probe clock[2] int 1 run scoreboard players get #lock rsb
execute store result storage rsbench:probe clock[3] int 1 run scoreboard players get #armed rsb
