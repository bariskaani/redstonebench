execute if score #lock rsb matches 1 run return run tellraw @a {text:"[RedstoneBench] inputs are locked: an automated evaluation is running",color:"red"}
scoreboard players remove #in_b rsb 1
execute if score #in_b rsb matches ..-1 run scoreboard players set #in_b rsb 15
function rsbench:io/apply
