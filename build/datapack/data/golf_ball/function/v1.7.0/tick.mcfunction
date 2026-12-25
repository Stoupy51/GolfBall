
#> golf_ball:v1.7.0/tick
#
# @within	golf_ball:v1.7.0/load/tick_verification
#

# Ball ticking
execute if score #total_balls golf_ball.data matches 1.. as @e[type=item_display,tag=golf_ball.display] at @s run function golf_ball:ball/tick_display

# Players whose ball is gone (removed, or left behind). A dead one waits for their respawn, as their inventory is about to be emptied
execute as @a[tag=golf_ball.player,predicate=!golf_ball:has_vehicle] unless data entity @s {Health:0.0f} run function golf_ball:ball/restore_player

