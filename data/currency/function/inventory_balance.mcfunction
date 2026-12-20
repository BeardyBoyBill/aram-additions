data modify storage currency:macro slot set value 0

execute store result score @s player_coin_total run clear @s minecraft:command_block[minecraft:item_model=coin] 0
execute store result score @s player_note_total run clear @s minecraft:chain_command_block[minecraft:item_model=note] 0

execute if items entity @s container.* #minecraft:bundles run function currency:bundle_inv_calc {slot:0}

scoreboard players operation @s player_currency_total = @s player_note_total
scoreboard players operation @s player_currency_total *= #stack StackConstant
scoreboard players operation @s player_currency_total += @s player_coin_total