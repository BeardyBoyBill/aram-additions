$scoreboard players set @s slotVaultPos $(slot)

execute if score @s slotVaultPos matches 15.. run return fail

$execute if items entity @s horse.$(slot) * unless items entity @s horse.$(slot) minecraft:diamond run scoreboard players remove @s slotVaultFree 64

execute store result storage gamblin:macro vault.slot int 1 run scoreboard players add @s slotVaultPos 1 

function gamblin:util/slot_calc with storage gamblin:macro vault