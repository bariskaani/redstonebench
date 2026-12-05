# Manual mode only (lock flag clear): pulse timers and the live dashboard.
execute if score #p_clk rsb matches 1.. run function rsbench:panel/t_clk
execute if score #p_load rsb matches 1.. run function rsbench:panel/t_load
execute if score #p_start rsb matches 1.. run function rsbench:panel/t_start
execute if score #p_reset rsb matches 1.. run function rsbench:panel/t_reset
execute if score #p_a rsb matches 1.. run function rsbench:panel/t_a
execute if score #p_b rsb matches 1.. run function rsbench:panel/t_b
function rsbench:display/refresh
