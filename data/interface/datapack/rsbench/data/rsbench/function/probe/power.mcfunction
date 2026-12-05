# Macro: {x:<world x>,y:<world y>,z:<world z>}. Returns the wire's power, or -1 if it is not a wire.
$execute if block $(x) $(y) $(z) minecraft:redstone_wire[power=0] run return 0
$execute if block $(x) $(y) $(z) minecraft:redstone_wire[power=1] run return 1
$execute if block $(x) $(y) $(z) minecraft:redstone_wire[power=2] run return 2
$execute if block $(x) $(y) $(z) minecraft:redstone_wire[power=3] run return 3
$execute if block $(x) $(y) $(z) minecraft:redstone_wire[power=4] run return 4
$execute if block $(x) $(y) $(z) minecraft:redstone_wire[power=5] run return 5
$execute if block $(x) $(y) $(z) minecraft:redstone_wire[power=6] run return 6
$execute if block $(x) $(y) $(z) minecraft:redstone_wire[power=7] run return 7
$execute if block $(x) $(y) $(z) minecraft:redstone_wire[power=8] run return 8
$execute if block $(x) $(y) $(z) minecraft:redstone_wire[power=9] run return 9
$execute if block $(x) $(y) $(z) minecraft:redstone_wire[power=10] run return 10
$execute if block $(x) $(y) $(z) minecraft:redstone_wire[power=11] run return 11
$execute if block $(x) $(y) $(z) minecraft:redstone_wire[power=12] run return 12
$execute if block $(x) $(y) $(z) minecraft:redstone_wire[power=13] run return 13
$execute if block $(x) $(y) $(z) minecraft:redstone_wire[power=14] run return 14
$execute if block $(x) $(y) $(z) minecraft:redstone_wire[power=15] run return 15
return -1
