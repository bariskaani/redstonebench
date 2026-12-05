# ACTUAL is derived from the eight sense cells and from nothing else.
function rsbench:calc/dmask
scoreboard players operation #ar rsb = #dm rsb
scoreboard players operation #ar rsb %= #16 rsb
scoreboard players operation #af rsb = #dm rsb
scoreboard players operation #af rsb /= #16 rsb
scoreboard players operation #t rsb = #af rsb
scoreboard players operation #f0 rsb = #t rsb
scoreboard players operation #f0 rsb %= #2 rsb
scoreboard players operation #t rsb /= #2 rsb
scoreboard players operation #f1 rsb = #t rsb
scoreboard players operation #f1 rsb %= #2 rsb
scoreboard players operation #t rsb /= #2 rsb
scoreboard players operation #f2 rsb = #t rsb
scoreboard players operation #f2 rsb %= #2 rsb
scoreboard players operation #t rsb /= #2 rsb
scoreboard players operation #f3 rsb = #t rsb
scoreboard players operation #f3 rsb %= #2 rsb
scoreboard players operation #t rsb /= #2 rsb
execute store result storage rsbench:disp a int 1 run scoreboard players get #in_a rsb
execute store result storage rsbench:disp b int 1 run scoreboard players get #in_b rsb
execute store result storage rsbench:disp c int 1 run scoreboard players get #in_c rsb
execute store result storage rsbench:disp d int 1 run scoreboard players get #in_d rsb
execute store result storage rsbench:disp en int 1 run scoreboard players get #c_en rsb
execute store result storage rsbench:disp clk int 1 run scoreboard players get #c_clk rsb
execute store result storage rsbench:disp load int 1 run scoreboard players get #c_load rsb
execute store result storage rsbench:disp start int 1 run scoreboard players get #c_start rsb
execute store result storage rsbench:disp reset int 1 run scoreboard players get #c_reset rsb
execute store result storage rsbench:disp m0 int 1 run scoreboard players get #c_m0 rsb
execute store result storage rsbench:disp m1 int 1 run scoreboard players get #c_m1 rsb
execute store result storage rsbench:disp ar int 1 run scoreboard players get #ar rsb
execute store result storage rsbench:disp f0 int 1 run scoreboard players get #f0 rsb
execute store result storage rsbench:disp f1 int 1 run scoreboard players get #f1 rsb
execute store result storage rsbench:disp f2 int 1 run scoreboard players get #f2 rsb
execute store result storage rsbench:disp f3 int 1 run scoreboard players get #f3 rsb
function rsbench:display/render with storage rsbench:disp
