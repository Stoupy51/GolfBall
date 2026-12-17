
#> golf_ball:v1.6.2/load/tick_verification
#
# @within	#minecraft:tick
#

execute if score #golf_ball.major load.status matches 1 if score #golf_ball.minor load.status matches 6 if score #golf_ball.patch load.status matches 2 run function golf_ball:v1.6.2/tick

