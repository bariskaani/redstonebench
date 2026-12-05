# Macro: {expected:..,labels:..,subtest:..,task:..}. Written by the harness from the oracle.
# It never reads the sense cells and never touches the ACTUAL line.
$data modify entity @e[type=minecraft:text_display,tag=rsb_d_expected,limit=1] text set value {text:"EXPECTED  $(expected)",color:"gold"}
$data modify entity @e[type=minecraft:text_display,tag=rsb_d_flags,limit=1] text set value {text:"FLAG LABELS  $(labels)",color:"gray"}
$data modify entity @e[type=minecraft:text_display,tag=rsb_d_subtest,limit=1] text set value {text:"SUBTEST  $(subtest)",color:"white"}
$data modify entity @e[type=minecraft:text_display,tag=rsb_d_task,limit=1] text set value {text:"TASK  $(task)",color:"white"}
