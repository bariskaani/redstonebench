execute if score #lock rsb matches 1 run return run tellraw @a {text:"[RedstoneBench] inputs are locked: an automated evaluation is running",color:"red"}
scoreboard players remove #in_d rsb 1
execute if score #in_d rsb matches ..-1 run scoreboard players set #in_d rsb 15
function rsbench:io/apply
