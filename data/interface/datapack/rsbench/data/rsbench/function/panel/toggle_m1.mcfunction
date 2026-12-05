execute if score #lock rsb matches 1 run return run tellraw @a {text:"[RedstoneBench] inputs are locked: an automated evaluation is running",color:"red"}
scoreboard players add #c_m1 rsb 1
execute if score #c_m1 rsb matches 2.. run scoreboard players set #c_m1 rsb 0
function rsbench:io/apply
