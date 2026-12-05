execute if score #lock rsb matches 1 run return run tellraw @a {text:"[RedstoneBench] inputs are locked: an automated evaluation is running",color:"red"}
scoreboard players remove #in_c rsb 1
execute if score #in_c rsb matches ..-1 run scoreboard players set #in_c rsb 15
function rsbench:io/apply
