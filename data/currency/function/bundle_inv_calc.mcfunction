$scoreboard players set @s invPos $(slot)

execute if score @s invPos matches 36.. run return fail

scoreboard players set @s invCoinTemp 0
scoreboard players set @s invNoteTemp 0


$execute store result score @s invCoinTemp run data get entity @s Inventory[$(slot)].components.minecraft:bundle_contents[{id:"minecraft:command_block",components:{"minecraft:item_model":"minecraft:coin"}}].count

scoreboard players operation @s player_coin_total += @s invCoinTemp

$execute store result score @s invNoteTemp run data get entity @s Inventory[$(slot)].components.minecraft:bundle_contents[{id:"minecraft:chain_command_block",components:{"minecraft:item_model":"minecraft:note"}}].count

scoreboard players operation @s player_note_total += @s invNoteTemp

execute store result storage currency:macro slot int 1 run scoreboard players add @s invPos 1

function currency:bundle_inv_calc with storage currency:macro