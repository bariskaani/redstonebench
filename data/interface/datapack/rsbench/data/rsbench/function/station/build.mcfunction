# Generated. Builds the protected infrastructure of the test station.
forceload add -24 -24 56 60
forceload add 184 -8 232 40
forceload add 288 0 319 35
kill @e[tag=rsb_station]
fill -8 -60 -8 40 -49 44 minecraft:air
fill -8 -48 -8 40 -45 44 minecraft:air
fill -8 -61 -8 40 -61 44 minecraft:gray_concrete
fill 0 -61 0 31 -61 35 minecraft:light_gray_concrete
setblock -1 -60 1 minecraft:glass
setblock -1 -60 3 minecraft:glass
setblock -1 -60 5 minecraft:glass
setblock -1 -60 7 minecraft:glass
setblock -1 -60 9 minecraft:glass
setblock -1 -60 11 minecraft:glass
setblock -1 -60 13 minecraft:glass
setblock -1 -60 15 minecraft:glass
setblock -1 -60 17 minecraft:glass
setblock -1 -60 19 minecraft:glass
setblock -1 -60 21 minecraft:glass
setblock -1 -60 23 minecraft:glass
setblock -1 -60 25 minecraft:glass
setblock -1 -60 27 minecraft:glass
setblock -1 -60 29 minecraft:glass
setblock -1 -60 31 minecraft:glass
setblock 3 -60 -1 minecraft:glass
setblock 5 -60 -1 minecraft:glass
setblock 7 -60 -1 minecraft:glass
setblock 9 -60 -1 minecraft:glass
setblock 11 -60 -1 minecraft:glass
setblock 13 -60 -1 minecraft:glass
setblock 15 -60 -1 minecraft:glass
setblock 34 -60 1 minecraft:redstone_lamp
setblock 33 -60 1 minecraft:repeater[facing=west,delay=1]
setblock 32 -60 1 minecraft:redstone_wire
setblock 34 -60 3 minecraft:redstone_lamp
setblock 33 -60 3 minecraft:repeater[facing=west,delay=1]
setblock 32 -60 3 minecraft:redstone_wire
setblock 34 -60 5 minecraft:redstone_lamp
setblock 33 -60 5 minecraft:repeater[facing=west,delay=1]
setblock 32 -60 5 minecraft:redstone_wire
setblock 34 -60 7 minecraft:redstone_lamp
setblock 33 -60 7 minecraft:repeater[facing=west,delay=1]
setblock 32 -60 7 minecraft:redstone_wire
setblock 34 -60 9 minecraft:redstone_lamp
setblock 33 -60 9 minecraft:repeater[facing=west,delay=1]
setblock 32 -60 9 minecraft:redstone_wire
setblock 34 -60 11 minecraft:redstone_lamp
setblock 33 -60 11 minecraft:repeater[facing=west,delay=1]
setblock 32 -60 11 minecraft:redstone_wire
setblock 34 -60 13 minecraft:redstone_lamp
setblock 33 -60 13 minecraft:repeater[facing=west,delay=1]
setblock 32 -60 13 minecraft:redstone_wire
setblock 34 -60 15 minecraft:redstone_lamp
setblock 33 -60 15 minecraft:repeater[facing=west,delay=1]
setblock 32 -60 15 minecraft:redstone_wire
summon minecraft:text_display -1.90 -59.45 1.50 {Tags:["rsb_station","rsb_label"],billboard:"center",shadow:1b,text:{text:"A0",color:"yellow"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[0.5f,0.5f,0.5f]}}
summon minecraft:text_display -1.90 -59.45 3.50 {Tags:["rsb_station","rsb_label"],billboard:"center",shadow:1b,text:{text:"A1",color:"yellow"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[0.5f,0.5f,0.5f]}}
summon minecraft:text_display -1.90 -59.45 5.50 {Tags:["rsb_station","rsb_label"],billboard:"center",shadow:1b,text:{text:"A2",color:"yellow"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[0.5f,0.5f,0.5f]}}
summon minecraft:text_display -1.90 -59.45 7.50 {Tags:["rsb_station","rsb_label"],billboard:"center",shadow:1b,text:{text:"A3",color:"yellow"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[0.5f,0.5f,0.5f]}}
summon minecraft:text_display -1.90 -59.45 9.50 {Tags:["rsb_station","rsb_label"],billboard:"center",shadow:1b,text:{text:"B0",color:"yellow"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[0.5f,0.5f,0.5f]}}
summon minecraft:text_display -1.90 -59.45 11.50 {Tags:["rsb_station","rsb_label"],billboard:"center",shadow:1b,text:{text:"B1",color:"yellow"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[0.5f,0.5f,0.5f]}}
summon minecraft:text_display -1.90 -59.45 13.50 {Tags:["rsb_station","rsb_label"],billboard:"center",shadow:1b,text:{text:"B2",color:"yellow"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[0.5f,0.5f,0.5f]}}
summon minecraft:text_display -1.90 -59.45 15.50 {Tags:["rsb_station","rsb_label"],billboard:"center",shadow:1b,text:{text:"B3",color:"yellow"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[0.5f,0.5f,0.5f]}}
summon minecraft:text_display -1.90 -59.45 17.50 {Tags:["rsb_station","rsb_label"],billboard:"center",shadow:1b,text:{text:"C0",color:"yellow"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[0.5f,0.5f,0.5f]}}
summon minecraft:text_display -1.90 -59.45 19.50 {Tags:["rsb_station","rsb_label"],billboard:"center",shadow:1b,text:{text:"C1",color:"yellow"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[0.5f,0.5f,0.5f]}}
summon minecraft:text_display -1.90 -59.45 21.50 {Tags:["rsb_station","rsb_label"],billboard:"center",shadow:1b,text:{text:"C2",color:"yellow"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[0.5f,0.5f,0.5f]}}
summon minecraft:text_display -1.90 -59.45 23.50 {Tags:["rsb_station","rsb_label"],billboard:"center",shadow:1b,text:{text:"C3",color:"yellow"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[0.5f,0.5f,0.5f]}}
summon minecraft:text_display -1.90 -59.45 25.50 {Tags:["rsb_station","rsb_label"],billboard:"center",shadow:1b,text:{text:"D0",color:"yellow"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[0.5f,0.5f,0.5f]}}
summon minecraft:text_display -1.90 -59.45 27.50 {Tags:["rsb_station","rsb_label"],billboard:"center",shadow:1b,text:{text:"D1",color:"yellow"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[0.5f,0.5f,0.5f]}}
summon minecraft:text_display -1.90 -59.45 29.50 {Tags:["rsb_station","rsb_label"],billboard:"center",shadow:1b,text:{text:"D2",color:"yellow"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[0.5f,0.5f,0.5f]}}
summon minecraft:text_display -1.90 -59.45 31.50 {Tags:["rsb_station","rsb_label"],billboard:"center",shadow:1b,text:{text:"D3",color:"yellow"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[0.5f,0.5f,0.5f]}}
summon minecraft:text_display 3.50 -59.45 -1.90 {Tags:["rsb_station","rsb_label"],billboard:"center",shadow:1b,text:{text:"EN",color:"yellow"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[0.5f,0.5f,0.5f]}}
summon minecraft:text_display 5.50 -59.45 -1.90 {Tags:["rsb_station","rsb_label"],billboard:"center",shadow:1b,text:{text:"CLK",color:"yellow"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[0.5f,0.5f,0.5f]}}
summon minecraft:text_display 7.50 -59.45 -1.90 {Tags:["rsb_station","rsb_label"],billboard:"center",shadow:1b,text:{text:"LOAD",color:"yellow"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[0.5f,0.5f,0.5f]}}
summon minecraft:text_display 9.50 -59.45 -1.90 {Tags:["rsb_station","rsb_label"],billboard:"center",shadow:1b,text:{text:"START",color:"yellow"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[0.5f,0.5f,0.5f]}}
summon minecraft:text_display 11.50 -59.45 -1.90 {Tags:["rsb_station","rsb_label"],billboard:"center",shadow:1b,text:{text:"RESET",color:"yellow"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[0.5f,0.5f,0.5f]}}
summon minecraft:text_display 13.50 -59.45 -1.90 {Tags:["rsb_station","rsb_label"],billboard:"center",shadow:1b,text:{text:"M0",color:"yellow"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[0.5f,0.5f,0.5f]}}
summon minecraft:text_display 15.50 -59.45 -1.90 {Tags:["rsb_station","rsb_label"],billboard:"center",shadow:1b,text:{text:"M1",color:"yellow"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[0.5f,0.5f,0.5f]}}
summon minecraft:text_display 35.60 -59.45 1.50 {Tags:["rsb_station","rsb_label"],billboard:"center",shadow:1b,text:{text:"D0",color:"green"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[0.6f,0.6f,0.6f]}}
summon minecraft:text_display 35.60 -59.45 3.50 {Tags:["rsb_station","rsb_label"],billboard:"center",shadow:1b,text:{text:"D1",color:"green"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[0.6f,0.6f,0.6f]}}
summon minecraft:text_display 35.60 -59.45 5.50 {Tags:["rsb_station","rsb_label"],billboard:"center",shadow:1b,text:{text:"D2",color:"green"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[0.6f,0.6f,0.6f]}}
summon minecraft:text_display 35.60 -59.45 7.50 {Tags:["rsb_station","rsb_label"],billboard:"center",shadow:1b,text:{text:"D3",color:"green"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[0.6f,0.6f,0.6f]}}
summon minecraft:text_display 35.60 -59.45 9.50 {Tags:["rsb_station","rsb_label"],billboard:"center",shadow:1b,text:{text:"F0",color:"green"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[0.6f,0.6f,0.6f]}}
summon minecraft:text_display 35.60 -59.45 11.50 {Tags:["rsb_station","rsb_label"],billboard:"center",shadow:1b,text:{text:"F1",color:"green"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[0.6f,0.6f,0.6f]}}
summon minecraft:text_display 35.60 -59.45 13.50 {Tags:["rsb_station","rsb_label"],billboard:"center",shadow:1b,text:{text:"F2",color:"green"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[0.6f,0.6f,0.6f]}}
summon minecraft:text_display 35.60 -59.45 15.50 {Tags:["rsb_station","rsb_label"],billboard:"center",shadow:1b,text:{text:"F3",color:"green"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[0.6f,0.6f,0.6f]}}
summon minecraft:text_display 38.50 -53.00 8.50 {Tags:["rsb_station","rsb_dash","rsb_d_title"],billboard:"center",shadow:1b,text:{text:"RedstoneBench test station",color:"white",bold:true},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[1.2f,1.2f,1.2f]}}
summon minecraft:text_display 38.50 -53.60 8.50 {Tags:["rsb_station","rsb_dash","rsb_d_task"],billboard:"center",shadow:1b,text:{text:"TASK  -",color:"white"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[1.2f,1.2f,1.2f]}}
summon minecraft:text_display 38.50 -54.20 8.50 {Tags:["rsb_station","rsb_dash","rsb_d_subtest"],billboard:"center",shadow:1b,text:{text:"SUBTEST  -",color:"white"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[1.2f,1.2f,1.2f]}}
summon minecraft:text_display 38.50 -54.80 8.50 {Tags:["rsb_station","rsb_dash","rsb_d_in"],billboard:"center",shadow:1b,text:{text:"INPUT  A=0  B=0  C=0  D=0",color:"aqua"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[1.2f,1.2f,1.2f]}}
summon minecraft:text_display 38.50 -55.40 8.50 {Tags:["rsb_station","rsb_dash","rsb_d_ctl"],billboard:"center",shadow:1b,text:{text:"EN=0 CLK=0 LOAD=0 START=0 RESET=0 M0=0 M1=0",color:"aqua"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[1.2f,1.2f,1.2f]}}
summon minecraft:text_display 38.50 -56.00 8.50 {Tags:["rsb_station","rsb_dash","rsb_d_expected"],billboard:"center",shadow:1b,text:{text:"EXPECTED  -",color:"gold"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[1.2f,1.2f,1.2f]}}
summon minecraft:text_display 38.50 -56.60 8.50 {Tags:["rsb_station","rsb_dash","rsb_d_actual"],billboard:"center",shadow:1b,text:{text:"ACTUAL  result=0  flags F3..F0=0000",color:"green"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[1.2f,1.2f,1.2f]}}
summon minecraft:text_display 38.50 -57.20 8.50 {Tags:["rsb_station","rsb_dash","rsb_d_flags"],billboard:"center",shadow:1b,text:{text:"FLAG LABELS  -",color:"gray"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[1.2f,1.2f,1.2f]}}
setblock -2 -60 42 minecraft:command_block[facing=up]{Command:"function rsbench:panel/a_dec",TrackOutput:0b}
setblock -2 -59 42 minecraft:stone_button[face=floor,facing=north]
summon minecraft:text_display -1.50 -58.30 42.50 {Tags:["rsb_station","rsb_label"],billboard:"center",shadow:1b,text:{text:"A -",color:"white"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[0.5f,0.5f,0.5f]}}
setblock 0 -60 42 minecraft:command_block[facing=up]{Command:"function rsbench:panel/a_inc",TrackOutput:0b}
setblock 0 -59 42 minecraft:stone_button[face=floor,facing=north]
summon minecraft:text_display 0.50 -58.30 42.50 {Tags:["rsb_station","rsb_label"],billboard:"center",shadow:1b,text:{text:"A +",color:"white"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[0.5f,0.5f,0.5f]}}
setblock 2 -60 42 minecraft:command_block[facing=up]{Command:"function rsbench:panel/b_dec",TrackOutput:0b}
setblock 2 -59 42 minecraft:stone_button[face=floor,facing=north]
summon minecraft:text_display 2.50 -58.30 42.50 {Tags:["rsb_station","rsb_label"],billboard:"center",shadow:1b,text:{text:"B -",color:"white"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[0.5f,0.5f,0.5f]}}
setblock 4 -60 42 minecraft:command_block[facing=up]{Command:"function rsbench:panel/b_inc",TrackOutput:0b}
setblock 4 -59 42 minecraft:stone_button[face=floor,facing=north]
summon minecraft:text_display 4.50 -58.30 42.50 {Tags:["rsb_station","rsb_label"],billboard:"center",shadow:1b,text:{text:"B +",color:"white"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[0.5f,0.5f,0.5f]}}
setblock 6 -60 42 minecraft:command_block[facing=up]{Command:"function rsbench:panel/c_dec",TrackOutput:0b}
setblock 6 -59 42 minecraft:stone_button[face=floor,facing=north]
summon minecraft:text_display 6.50 -58.30 42.50 {Tags:["rsb_station","rsb_label"],billboard:"center",shadow:1b,text:{text:"C -",color:"white"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[0.5f,0.5f,0.5f]}}
setblock 8 -60 42 minecraft:command_block[facing=up]{Command:"function rsbench:panel/c_inc",TrackOutput:0b}
setblock 8 -59 42 minecraft:stone_button[face=floor,facing=north]
summon minecraft:text_display 8.50 -58.30 42.50 {Tags:["rsb_station","rsb_label"],billboard:"center",shadow:1b,text:{text:"C +",color:"white"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[0.5f,0.5f,0.5f]}}
setblock 10 -60 42 minecraft:command_block[facing=up]{Command:"function rsbench:panel/d_dec",TrackOutput:0b}
setblock 10 -59 42 minecraft:stone_button[face=floor,facing=north]
summon minecraft:text_display 10.50 -58.30 42.50 {Tags:["rsb_station","rsb_label"],billboard:"center",shadow:1b,text:{text:"D -",color:"white"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[0.5f,0.5f,0.5f]}}
setblock 12 -60 42 minecraft:command_block[facing=up]{Command:"function rsbench:panel/d_inc",TrackOutput:0b}
setblock 12 -59 42 minecraft:stone_button[face=floor,facing=north]
summon minecraft:text_display 12.50 -58.30 42.50 {Tags:["rsb_station","rsb_label"],billboard:"center",shadow:1b,text:{text:"D +",color:"white"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[0.5f,0.5f,0.5f]}}
setblock 14 -60 42 minecraft:command_block[facing=up]{Command:"function rsbench:panel/toggle_en",TrackOutput:0b}
setblock 14 -59 42 minecraft:stone_button[face=floor,facing=north]
summon minecraft:text_display 14.50 -58.30 42.50 {Tags:["rsb_station","rsb_label"],billboard:"center",shadow:1b,text:{text:"EN",color:"white"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[0.5f,0.5f,0.5f]}}
setblock 16 -60 42 minecraft:command_block[facing=up]{Command:"function rsbench:panel/toggle_m0",TrackOutput:0b}
setblock 16 -59 42 minecraft:stone_button[face=floor,facing=north]
summon minecraft:text_display 16.50 -58.30 42.50 {Tags:["rsb_station","rsb_label"],billboard:"center",shadow:1b,text:{text:"M0",color:"white"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[0.5f,0.5f,0.5f]}}
setblock 18 -60 42 minecraft:command_block[facing=up]{Command:"function rsbench:panel/toggle_m1",TrackOutput:0b}
setblock 18 -59 42 minecraft:stone_button[face=floor,facing=north]
summon minecraft:text_display 18.50 -58.30 42.50 {Tags:["rsb_station","rsb_label"],billboard:"center",shadow:1b,text:{text:"M1",color:"white"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[0.5f,0.5f,0.5f]}}
setblock 20 -60 42 minecraft:command_block[facing=up]{Command:"function rsbench:panel/pulse_clk",TrackOutput:0b}
setblock 20 -59 42 minecraft:stone_button[face=floor,facing=north]
summon minecraft:text_display 20.50 -58.30 42.50 {Tags:["rsb_station","rsb_label"],billboard:"center",shadow:1b,text:{text:"CLK",color:"white"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[0.5f,0.5f,0.5f]}}
setblock 22 -60 42 minecraft:command_block[facing=up]{Command:"function rsbench:panel/pulse_load",TrackOutput:0b}
setblock 22 -59 42 minecraft:stone_button[face=floor,facing=north]
summon minecraft:text_display 22.50 -58.30 42.50 {Tags:["rsb_station","rsb_label"],billboard:"center",shadow:1b,text:{text:"LOAD",color:"white"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[0.5f,0.5f,0.5f]}}
setblock 24 -60 42 minecraft:command_block[facing=up]{Command:"function rsbench:panel/pulse_start",TrackOutput:0b}
setblock 24 -59 42 minecraft:stone_button[face=floor,facing=north]
summon minecraft:text_display 24.50 -58.30 42.50 {Tags:["rsb_station","rsb_label"],billboard:"center",shadow:1b,text:{text:"START",color:"white"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[0.5f,0.5f,0.5f]}}
setblock 26 -60 42 minecraft:command_block[facing=up]{Command:"function rsbench:panel/pulse_reset",TrackOutput:0b}
setblock 26 -59 42 minecraft:stone_button[face=floor,facing=north]
summon minecraft:text_display 26.50 -58.30 42.50 {Tags:["rsb_station","rsb_label"],billboard:"center",shadow:1b,text:{text:"RESET",color:"white"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[0.5f,0.5f,0.5f]}}
setblock 28 -60 42 minecraft:command_block[facing=up]{Command:"function rsbench:panel/pulse_a",TrackOutput:0b}
setblock 28 -59 42 minecraft:stone_button[face=floor,facing=north]
summon minecraft:text_display 28.50 -58.30 42.50 {Tags:["rsb_station","rsb_label"],billboard:"center",shadow:1b,text:{text:"PULSE A",color:"white"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[0.5f,0.5f,0.5f]}}
setblock 30 -60 42 minecraft:command_block[facing=up]{Command:"function rsbench:panel/pulse_b",TrackOutput:0b}
setblock 30 -59 42 minecraft:stone_button[face=floor,facing=north]
summon minecraft:text_display 30.50 -58.30 42.50 {Tags:["rsb_station","rsb_label"],billboard:"center",shadow:1b,text:{text:"PULSE B",color:"white"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[0.5f,0.5f,0.5f]}}
setblock 32 -60 42 minecraft:command_block[facing=up]{Command:"function rsbench:panel/zero",TrackOutput:0b}
setblock 32 -59 42 minecraft:stone_button[face=floor,facing=north]
summon minecraft:text_display 32.50 -58.30 42.50 {Tags:["rsb_station","rsb_label"],billboard:"center",shadow:1b,text:{text:"ZERO ALL",color:"white"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[0.5f,0.5f,0.5f]}}
summon minecraft:text_display 16.00 -56.80 42.50 {Tags:["rsb_station","rsb_label"],billboard:"center",shadow:1b,text:{text:"MANUAL INPUT PANEL (disabled while an evaluation runs)",color:"gray"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[0.8f,0.8f,0.8f]}}
setworldspawn 16 -60 45
function rsbench:io/zero
scoreboard players set #station_built rsb 1
