
#> golf_ball:ball/exit_player
#
# @executed	as the player & at current position
#
# @within	advancement golf_ball:exit_player
#
# @description		Exit the player and kill the ball
#

# Advancement revoke
advancement revoke @s only golf_ball:exit_player

# Remove the ball
execute on vehicle run tag @s add golf_ball.dead
execute on vehicle on passengers run kill @s[type=!player]
execute on vehicle run kill @s

# Dismount the ball
ride @s dismount
tp @s ~ ~1 ~

function golf_ball:ball/restore_player

