
#> golf_ball:ball/tick_player
#
# @executed	at @s
#
# @within	golf_ball:ball/tick_base
#			golf_ball:sulfur_cube
#			golf_ball:summon
#
# @description		Manage the player's inputs
#

# Invisibility effect
effect give @s invisibility 1 9 true

# Items of the ball, those of the player are given back when they leave it
tag @s add golf_ball.player
execute unless data entity @s equipment.offhand.components."minecraft:custom_data".golf_ball run function golf_ball:items/take_offhand
execute unless data entity @s Inventory[].components."minecraft:custom_data".exit_golf_ball run function golf_ball:items/take_hotbar

# Right click detection score (when the player stops right clicking)
execute if score @s golf_ball.right_click matches 1.. run scoreboard players remove @s golf_ball.right_click 1
execute if score @s golf_ball.right_click matches 0 run function golf_ball:right_click/released

# Cooldown actionbar
execute if score @s golf_ball.cooldown matches 01..02 run title @s actionbar {"text":"|=========================|","color":"gray"}
execute if score @s golf_ball.cooldown matches 03..04 run title @s actionbar {"text":"|========================-|","color":"gray"}
execute if score @s golf_ball.cooldown matches 05..06 run title @s actionbar {"text":"|=======================--|","color":"gray"}
execute if score @s golf_ball.cooldown matches 07..08 run title @s actionbar {"text":"|======================---|","color":"gray"}
execute if score @s golf_ball.cooldown matches 09..10 run title @s actionbar {"text":"|=====================----|","color":"gray"}
execute if score @s golf_ball.cooldown matches 11..12 run title @s actionbar {"text":"|====================-----|","color":"gray"}
execute if score @s golf_ball.cooldown matches 13..14 run title @s actionbar {"text":"|===================------|","color":"gray"}
execute if score @s golf_ball.cooldown matches 15..16 run title @s actionbar {"text":"|==================-------|","color":"gray"}
execute if score @s golf_ball.cooldown matches 17..18 run title @s actionbar {"text":"|=================--------|","color":"gray"}
execute if score @s golf_ball.cooldown matches 19..20 run title @s actionbar {"text":"|================---------|","color":"gray"}
execute if score @s golf_ball.cooldown matches 21..22 run title @s actionbar {"text":"|===============----------|","color":"gray"}
execute if score @s golf_ball.cooldown matches 23..24 run title @s actionbar {"text":"|==============-----------|","color":"gray"}
execute if score @s golf_ball.cooldown matches 25..26 run title @s actionbar {"text":"|=============------------|","color":"gray"}
execute if score @s golf_ball.cooldown matches 27..28 run title @s actionbar {"text":"|============-------------|","color":"gray"}
execute if score @s golf_ball.cooldown matches 29..30 run title @s actionbar {"text":"|===========--------------|","color":"gray"}
execute if score @s golf_ball.cooldown matches 31..32 run title @s actionbar {"text":"|==========---------------|","color":"gray"}
execute if score @s golf_ball.cooldown matches 33..34 run title @s actionbar {"text":"|=========----------------|","color":"gray"}
execute if score @s golf_ball.cooldown matches 35..36 run title @s actionbar {"text":"|========-----------------|","color":"gray"}
execute if score @s golf_ball.cooldown matches 37..38 run title @s actionbar {"text":"|=======------------------|","color":"gray"}
execute if score @s golf_ball.cooldown matches 39..40 run title @s actionbar {"text":"|======-------------------|","color":"gray"}
execute if score @s golf_ball.cooldown matches 41..42 run title @s actionbar {"text":"|=====--------------------|","color":"gray"}
execute if score @s golf_ball.cooldown matches 43..44 run title @s actionbar {"text":"|====---------------------|","color":"gray"}
execute if score @s golf_ball.cooldown matches 45..46 run title @s actionbar {"text":"|===----------------------|","color":"gray"}
execute if score @s golf_ball.cooldown matches 47..48 run title @s actionbar {"text":"|==-----------------------|","color":"gray"}
execute if score @s golf_ball.cooldown matches 0049.. run title @s actionbar {"text":"|=------------------------|","color":"gray"}
execute if score @s golf_ball.cooldown matches 1.. run scoreboard players remove @s golf_ball.cooldown 1

# Copy the player's rotation
data modify storage golf_ball:temp Rotation set from entity @s Rotation

