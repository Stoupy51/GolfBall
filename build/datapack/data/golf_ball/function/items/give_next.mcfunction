
#> golf_ball:items/give_next
#
# @executed	at @s
#
# @within	golf_ball:items/give_back [ at @s ]
#			golf_ball:items/give_next
#
# @description		Give the first item back, then the next ones
#

# Only the owner can pick up the item
summon item ~ ~ ~ {Tags:["golf_ball.given"],Item:{id:"minecraft:stone"}}
data modify entity @n[type=item,tag=golf_ball.given] Item set from storage golf_ball:temp given[0].item
data modify entity @n[type=item,tag=golf_ball.given] Owner set from storage golf_ball:temp given[0].UUID
function golf_ball:items/put_back with storage golf_ball:temp given[0]

data remove storage golf_ball:temp given[0]
execute if data storage golf_ball:temp given[0] run function golf_ball:items/give_next

