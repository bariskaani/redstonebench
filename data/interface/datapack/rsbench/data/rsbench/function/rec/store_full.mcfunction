data modify storage rsbench:rec page append value 0
execute store result storage rsbench:rec page[-1] int 1 run scoreboard players get #m rsb
scoreboard players add #n rsb 1
execute if score #mode_analog rsb matches 1 run function rsbench:rec/append_analog
execute if score #mode_lamps rsb matches 1 run function rsbench:rec/append_lamps
execute if score #n rsb >= #page_ints rsb run function rsbench:rec/flush
