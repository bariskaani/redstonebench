execute if score #lock rsb matches 1 run return run tellraw @a {text:"[RedstoneBench] inputs are locked: an automated evaluation is running",color:"red"}
scoreboard players operation #t rsb = #in_b rsb
scoreboard players operation #t rsb %= #2 rsb
execute if score #t rsb matches 0 run scoreboard players add #in_b rsb 1
scoreboard players operation #p_b rsb = #pulse_len rsb
function rsbench:io/apply
