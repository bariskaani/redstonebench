scoreboard players operation #t rsb = #in_b rsb
scoreboard players operation #t rsb %= #2 rsb
execute if score #t rsb matches 1 run scoreboard players remove #in_b rsb 1
function rsbench:io/apply
