
#> golf_ball:items/set_aside
#
# @executed	at @s
#
# @within	golf_ball:items/take_offhand
#			golf_ball:items/take_hotbar
#
# @input storage	golf_ball:temp aside : the slot, and the item it held if any
# @output storage	golf_ball:main items_aside : the items of every player who is a ball, each with the UUID of its owner
#

# The player can swap the two items of the ball between their hands
execute unless data storage golf_ball:temp aside.item run return 0
execute if data storage golf_ball:temp aside.item.components."minecraft:custom_data".golf_ball run return 0
execute if data storage golf_ball:temp aside.item.components."minecraft:custom_data".exit_golf_ball run return 0

data modify storage golf_ball:temp aside.UUID set from entity @s UUID
data modify storage golf_ball:main items_aside append from storage golf_ball:temp aside

