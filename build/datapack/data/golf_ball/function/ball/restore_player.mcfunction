
#> golf_ball:ball/restore_player
#
# @executed	as the player & at current position
#
# @within	golf_ball:ball/exit_player
#			golf_ball:v1.7.0/tick [ as @a[tag=golf_ball.player,predicate=!golf_ball:has_vehicle] ]
#
# @description		Give the player their size, their visibility and their items back
#

tag @s remove golf_ball.player
effect clear @s invisibility
attribute @s minecraft:scale base reset
function golf_ball:items/give_back

