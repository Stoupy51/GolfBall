
#> golf_ball:items/take_offhand
#
# @executed	at @s
#
# @within	golf_ball:ball/tick_player
#
# @description		Put the item of the offhand aside, and the one that detects right clicks in its place
#

data modify storage golf_ball:temp aside set value {slot:"weapon.offhand"}
data modify storage golf_ball:temp aside.item set from entity @s equipment.offhand
function golf_ball:items/set_aside

item replace entity @s weapon.offhand with stone[item_model="air",item_name={"text":"Right Click Detection","color":"gray"},custom_data={golf_ball:1b},enchantments={"golf_ball:invulnerable":1,"minecraft:vanishing_curse":1},enchantment_glint_override=false,tooltip_display={hidden_components:["minecraft:enchantments"]},attribute_modifiers=[{"id":"golf_ball:block_interaction_range","type":"block_interaction_range",amount:-1024,operation:"add_value",slot:"any"}],consumable={consume_seconds:1000000}]

