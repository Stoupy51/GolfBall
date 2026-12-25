
#> golf_ball:items/give_back
#
# @executed	as the player & at current position
#
# @within	golf_ball:ball/restore_player
#
# @description		Take the items of the ball, and give the player the ones that were put aside
#

clear @s *[custom_data~{golf_ball:1b}]
clear @s *[custom_data~{exit_golf_ball:1b}]

data modify storage golf_ball:temp owner set value {}
data modify storage golf_ball:temp owner.UUID set from entity @s UUID
data modify storage golf_ball:temp given set value []
function golf_ball:items/collect with storage golf_ball:temp owner
execute if data storage golf_ball:temp given[0] at @s run function golf_ball:items/give_next

