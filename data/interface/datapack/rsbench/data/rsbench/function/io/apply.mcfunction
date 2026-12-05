# The only place where input terminals change. Reads the holders, sets the 23 source cells.
scoreboard players operation #t rsb = #in_a rsb
scoreboard players operation #b rsb = #t rsb
scoreboard players operation #b rsb %= #2 rsb
execute if score #b rsb matches 1 run setblock -1 -60 1 minecraft:redstone_block
execute if score #b rsb matches 0 run setblock -1 -60 1 minecraft:glass
scoreboard players operation #t rsb /= #2 rsb
scoreboard players operation #b rsb = #t rsb
scoreboard players operation #b rsb %= #2 rsb
execute if score #b rsb matches 1 run setblock -1 -60 3 minecraft:redstone_block
execute if score #b rsb matches 0 run setblock -1 -60 3 minecraft:glass
scoreboard players operation #t rsb /= #2 rsb
scoreboard players operation #b rsb = #t rsb
scoreboard players operation #b rsb %= #2 rsb
execute if score #b rsb matches 1 run setblock -1 -60 5 minecraft:redstone_block
execute if score #b rsb matches 0 run setblock -1 -60 5 minecraft:glass
scoreboard players operation #t rsb /= #2 rsb
scoreboard players operation #b rsb = #t rsb
scoreboard players operation #b rsb %= #2 rsb
execute if score #b rsb matches 1 run setblock -1 -60 7 minecraft:redstone_block
execute if score #b rsb matches 0 run setblock -1 -60 7 minecraft:glass
scoreboard players operation #t rsb /= #2 rsb
scoreboard players operation #t rsb = #in_b rsb
scoreboard players operation #b rsb = #t rsb
scoreboard players operation #b rsb %= #2 rsb
execute if score #b rsb matches 1 run setblock -1 -60 9 minecraft:redstone_block
execute if score #b rsb matches 0 run setblock -1 -60 9 minecraft:glass
scoreboard players operation #t rsb /= #2 rsb
scoreboard players operation #b rsb = #t rsb
scoreboard players operation #b rsb %= #2 rsb
execute if score #b rsb matches 1 run setblock -1 -60 11 minecraft:redstone_block
execute if score #b rsb matches 0 run setblock -1 -60 11 minecraft:glass
scoreboard players operation #t rsb /= #2 rsb
scoreboard players operation #b rsb = #t rsb
scoreboard players operation #b rsb %= #2 rsb
execute if score #b rsb matches 1 run setblock -1 -60 13 minecraft:redstone_block
execute if score #b rsb matches 0 run setblock -1 -60 13 minecraft:glass
scoreboard players operation #t rsb /= #2 rsb
scoreboard players operation #b rsb = #t rsb
scoreboard players operation #b rsb %= #2 rsb
execute if score #b rsb matches 1 run setblock -1 -60 15 minecraft:redstone_block
execute if score #b rsb matches 0 run setblock -1 -60 15 minecraft:glass
scoreboard players operation #t rsb /= #2 rsb
scoreboard players operation #t rsb = #in_c rsb
scoreboard players operation #b rsb = #t rsb
scoreboard players operation #b rsb %= #2 rsb
execute if score #b rsb matches 1 run setblock -1 -60 17 minecraft:redstone_block
execute if score #b rsb matches 0 run setblock -1 -60 17 minecraft:glass
scoreboard players operation #t rsb /= #2 rsb
scoreboard players operation #b rsb = #t rsb
scoreboard players operation #b rsb %= #2 rsb
execute if score #b rsb matches 1 run setblock -1 -60 19 minecraft:redstone_block
execute if score #b rsb matches 0 run setblock -1 -60 19 minecraft:glass
scoreboard players operation #t rsb /= #2 rsb
scoreboard players operation #b rsb = #t rsb
scoreboard players operation #b rsb %= #2 rsb
execute if score #b rsb matches 1 run setblock -1 -60 21 minecraft:redstone_block
execute if score #b rsb matches 0 run setblock -1 -60 21 minecraft:glass
scoreboard players operation #t rsb /= #2 rsb
scoreboard players operation #b rsb = #t rsb
scoreboard players operation #b rsb %= #2 rsb
execute if score #b rsb matches 1 run setblock -1 -60 23 minecraft:redstone_block
execute if score #b rsb matches 0 run setblock -1 -60 23 minecraft:glass
scoreboard players operation #t rsb /= #2 rsb
scoreboard players operation #t rsb = #in_d rsb
scoreboard players operation #b rsb = #t rsb
scoreboard players operation #b rsb %= #2 rsb
execute if score #b rsb matches 1 run setblock -1 -60 25 minecraft:redstone_block
execute if score #b rsb matches 0 run setblock -1 -60 25 minecraft:glass
scoreboard players operation #t rsb /= #2 rsb
scoreboard players operation #b rsb = #t rsb
scoreboard players operation #b rsb %= #2 rsb
execute if score #b rsb matches 1 run setblock -1 -60 27 minecraft:redstone_block
execute if score #b rsb matches 0 run setblock -1 -60 27 minecraft:glass
scoreboard players operation #t rsb /= #2 rsb
scoreboard players operation #b rsb = #t rsb
scoreboard players operation #b rsb %= #2 rsb
execute if score #b rsb matches 1 run setblock -1 -60 29 minecraft:redstone_block
execute if score #b rsb matches 0 run setblock -1 -60 29 minecraft:glass
scoreboard players operation #t rsb /= #2 rsb
scoreboard players operation #b rsb = #t rsb
scoreboard players operation #b rsb %= #2 rsb
execute if score #b rsb matches 1 run setblock -1 -60 31 minecraft:redstone_block
execute if score #b rsb matches 0 run setblock -1 -60 31 minecraft:glass
scoreboard players operation #t rsb /= #2 rsb
execute if score #c_en rsb matches 1 run setblock 3 -60 -1 minecraft:redstone_block
execute unless score #c_en rsb matches 1 run setblock 3 -60 -1 minecraft:glass
execute if score #c_clk rsb matches 1 run setblock 5 -60 -1 minecraft:redstone_block
execute unless score #c_clk rsb matches 1 run setblock 5 -60 -1 minecraft:glass
execute if score #c_load rsb matches 1 run setblock 7 -60 -1 minecraft:redstone_block
execute unless score #c_load rsb matches 1 run setblock 7 -60 -1 minecraft:glass
execute if score #c_start rsb matches 1 run setblock 9 -60 -1 minecraft:redstone_block
execute unless score #c_start rsb matches 1 run setblock 9 -60 -1 minecraft:glass
execute if score #c_reset rsb matches 1 run setblock 11 -60 -1 minecraft:redstone_block
execute unless score #c_reset rsb matches 1 run setblock 11 -60 -1 minecraft:glass
execute if score #c_m0 rsb matches 1 run setblock 13 -60 -1 minecraft:redstone_block
execute unless score #c_m0 rsb matches 1 run setblock 13 -60 -1 minecraft:glass
execute if score #c_m1 rsb matches 1 run setblock 15 -60 -1 minecraft:redstone_block
execute unless score #c_m1 rsb matches 1 run setblock 15 -60 -1 minecraft:glass
scoreboard players add #applies rsb 1
