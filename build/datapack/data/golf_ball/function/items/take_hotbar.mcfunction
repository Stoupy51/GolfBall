
#> golf_ball:items/take_hotbar
#
# @executed	at @s
#
# @within	golf_ball:ball/tick_player
#
# @description		Put the item of the last hotbar slot aside, and the one that leaves the ball in its place
#

data modify storage golf_ball:temp aside set value {slot:"hotbar.8"}
data modify storage golf_ball:temp aside.item set from entity @s Inventory[{Slot:8b}]
data remove storage golf_ball:temp aside.item.Slot
function golf_ball:items/set_aside

item replace entity @s hotbar.8 with barrier[custom_data={exit_golf_ball:1b},item_name={"text":"Abandon","color":"red","italic":false},enchantments={"minecraft:vanishing_curse":1},enchantment_glint_override=false,tooltip_display={hidden_components:["minecraft:enchantments"]},attribute_modifiers=[{"id":"golf_ball:block_interaction_range","type":"block_interaction_range",amount:-1024,operation:"add_value",slot:"any"}],consumable={}]

