
#> golf_ball:items/put_back
#
# @executed	at @s
#
# @within	golf_ball:items/give_next with storage golf_ball:temp given[0]
#
# @args		slot (unknown)
#

# An item whose slot is taken stays at the feet of the player, who picks it up
$execute if items entity @s $(slot) * run return run tag @n[type=item,tag=golf_ball.given] remove golf_ball.given

$item replace entity @s $(slot) from entity @n[type=item,tag=golf_ball.given] contents
kill @n[type=item,tag=golf_ball.given]

