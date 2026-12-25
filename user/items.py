
# ruff: noqa: E501
# Imports
from beet import Context
from stewbeet import write_function


# Setup the functions that keep the items of a player while they are a ball
def setup_items_functions(ctx: Context) -> None:
	ns: str = ctx.project_id
	no_reach: str = f'attribute_modifiers=[{{"id":"{ns}:block_interaction_range","type":"block_interaction_range",amount:-1024,operation:"add_value",slot:"any"}}]'
	no_glint: str = 'enchantment_glint_override=false,tooltip_display={hidden_components:["minecraft:enchantments"]}'

	write_function(f"{ns}:items/take_offhand", f"""
#> {ns}:items/take_offhand
#
# @executed			as the player
#
# @description		Put the item of the offhand aside, and the one that detects right clicks in its place
#

data modify storage {ns}:temp aside set value {{slot:"weapon.offhand"}}
data modify storage {ns}:temp aside.item set from entity @s equipment.offhand
function {ns}:items/set_aside

item replace entity @s weapon.offhand with stone[item_model="air",item_name={{"text":"Right Click Detection","color":"gray"}},custom_data={{{ns}:1b}},enchantments={{"{ns}:invulnerable":1,"minecraft:vanishing_curse":1}},{no_glint},{no_reach},consumable={{consume_seconds:1000000}}]
""")

	write_function(f"{ns}:items/take_hotbar", f"""
#> {ns}:items/take_hotbar
#
# @executed			as the player
#
# @description		Put the item of the last hotbar slot aside, and the one that leaves the ball in its place
#

data modify storage {ns}:temp aside set value {{slot:"hotbar.8"}}
data modify storage {ns}:temp aside.item set from entity @s Inventory[{{Slot:8b}}]
data remove storage {ns}:temp aside.item.Slot
function {ns}:items/set_aside

item replace entity @s hotbar.8 with barrier[custom_data={{exit_{ns}:1b}},item_name={{"text":"Abandon","color":"red","italic":false}},enchantments={{"minecraft:vanishing_curse":1}},{no_glint},{no_reach},consumable={{}}]
""")

	write_function(f"{ns}:items/set_aside", f"""
#> {ns}:items/set_aside
#
# @executed			as the player
#
# @input storage	{ns}:temp aside : the slot, and the item it held if any
# @output storage	{ns}:main items_aside : the items of every player who is a ball, each with the UUID of its owner
#

# The player can swap the two items of the ball between their hands
execute unless data storage {ns}:temp aside.item run return 0
execute if data storage {ns}:temp aside.item.components."minecraft:custom_data".{ns} run return 0
execute if data storage {ns}:temp aside.item.components."minecraft:custom_data".exit_{ns} run return 0

data modify storage {ns}:temp aside.UUID set from entity @s UUID
data modify storage {ns}:main items_aside append from storage {ns}:temp aside
""")

	write_function(f"{ns}:items/give_back", f"""
#> {ns}:items/give_back
#
# @executed			as the player
#
# @description		Take the items of the ball, and give the player the ones that were put aside
#

clear @s *[custom_data~{{{ns}:1b}}]
clear @s *[custom_data~{{exit_{ns}:1b}}]

data modify storage {ns}:temp owner set value {{}}
data modify storage {ns}:temp owner.UUID set from entity @s UUID
data modify storage {ns}:temp given set value []
function {ns}:items/collect with storage {ns}:temp owner
execute if data storage {ns}:temp given[0] at @s run function {ns}:items/give_next
""")

	write_function(f"{ns}:items/collect", f"""
$data modify storage {ns}:temp given append from storage {ns}:main items_aside[{{UUID:$(UUID)}}]
$data remove storage {ns}:main items_aside[{{UUID:$(UUID)}}]
""")

	write_function(f"{ns}:items/give_next", f"""
#> {ns}:items/give_next
#
# @executed			as & at the player
#
# @description		Give the first item back, then the next ones
#

# Only the owner can pick up the item
summon item ~ ~ ~ {{Tags:["{ns}.given"],Item:{{id:"minecraft:stone"}}}}
data modify entity @n[type=item,tag={ns}.given] Item set from storage {ns}:temp given[0].item
data modify entity @n[type=item,tag={ns}.given] Owner set from storage {ns}:temp given[0].UUID
function {ns}:items/put_back with storage {ns}:temp given[0]

data remove storage {ns}:temp given[0]
execute if data storage {ns}:temp given[0] run function {ns}:items/give_next
""")

	write_function(f"{ns}:items/put_back", f"""
# An item whose slot is taken stays at the feet of the player, who picks it up
$execute if items entity @s $(slot) * run return run tag @n[type=item,tag={ns}.given] remove {ns}.given

$item replace entity @s $(slot) from entity @n[type=item,tag={ns}.given] contents
kill @n[type=item,tag={ns}.given]
""")

