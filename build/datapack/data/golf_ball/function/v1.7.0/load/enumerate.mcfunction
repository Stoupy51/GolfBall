
#> golf_ball:v1.7.0/load/enumerate
#
# @within	#golf_ball:enumerate
#

# If current major is too low, take this whole version, so an older version's minor and patch do not stay
execute unless score #golf_ball.major load.status matches 1.. run scoreboard players set #golf_ball.patch load.status 0
execute unless score #golf_ball.major load.status matches 1.. run scoreboard players set #golf_ball.minor load.status 7
execute unless score #golf_ball.major load.status matches 1.. run scoreboard players set #golf_ball.major load.status 1

# If current minor is too low, take this minor and its patch (only if major is correct)
execute if score #golf_ball.major load.status matches 1 unless score #golf_ball.minor load.status matches 7.. run scoreboard players set #golf_ball.patch load.status 0
execute if score #golf_ball.major load.status matches 1 unless score #golf_ball.minor load.status matches 7.. run scoreboard players set #golf_ball.minor load.status 7

# If current patch is too low, set it to the current patch (only if major and minor are correct)
execute if score #golf_ball.major load.status matches 1 if score #golf_ball.minor load.status matches 7 unless score #golf_ball.patch load.status matches 0.. run scoreboard players set #golf_ball.patch load.status 0

