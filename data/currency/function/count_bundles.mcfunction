data modify storage currency:tmp inv set from entity @s Inventory

data modify storage currency:tmp coins set value []
data modify storage currency:tmp coins append from storage currency:tmp inv[].components."minecraft:bundle_contents"[{id:"minecraft:command_block",components:{"minecraft:item_model":"minecraft:coin"}}]
execute if data storage currency:tmp coins[0] run function currency:sum_coins

data modify storage currency:tmp notes set value []
data modify storage currency:tmp notes append from storage currency:tmp inv[].components."minecraft:bundle_contents"[{id:"minecraft:chain_command_block",components:{"minecraft:item_model":"minecraft:note"}}]
execute if data storage currency:tmp notes[0] run function currency:sum_notes
