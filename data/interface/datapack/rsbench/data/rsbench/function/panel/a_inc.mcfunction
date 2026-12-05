execute if score #lock rsb matches 1 run return run tellraw @a {text:"[RedstoneBench] inputs are locked: an automated evaluation is running",color:"red"}
scoreboard players add #in_a rsb 1
execute if score #in_a rsb matches 16.. run scoreboard players set #in_a rsb 0
function rsbench:io/apply
