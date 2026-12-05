execute if score #lock rsb matches 1 run return run tellraw @a {text:"[RedstoneBench] inputs are locked: an automated evaluation is running",color:"red"}
scoreboard players add #in_b rsb 1
execute if score #in_b rsb matches 16.. run scoreboard players set #in_b rsb 0
function rsbench:io/apply
