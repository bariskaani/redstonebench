scoreboard players operation #t rsb = #in_a rsb
scoreboard players operation #t rsb %= #2 rsb
execute if score #t rsb matches 1 run scoreboard players remove #in_a rsb 1
function rsbench:io/apply
