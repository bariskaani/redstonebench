execute if score #lock rsb matches 1 run return run tellraw @a {text:"[RedstoneBench] inputs are locked: an automated evaluation is running",color:"red"}
scoreboard players set #c_load rsb 1
scoreboard players operation #p_load rsb = #pulse_len rsb
function rsbench:io/apply
