$data modify entity @e[type=minecraft:text_display,tag=rsb_d_in,limit=1] text set value {text:"INPUT  A=$(a)  B=$(b)  C=$(c)  D=$(d)",color:"aqua"}
$data modify entity @e[type=minecraft:text_display,tag=rsb_d_ctl,limit=1] text set value {text:"EN=$(en) CLK=$(clk) LOAD=$(load) START=$(start) RESET=$(reset) M0=$(m0) M1=$(m1)",color:"aqua"}
$data modify entity @e[type=minecraft:text_display,tag=rsb_d_actual,limit=1] text set value {text:"ACTUAL  result=$(ar)  flags F3..F0=$(f3)$(f2)$(f1)$(f0)",color:"green"}
