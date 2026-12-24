execute as @e[tag=slot_vault, tag=Full] run tag @s remove Full
execute as @e[tag=slot_vault, tag=Empty] run tag @s remove Empty
execute as @e[tag=slot_vault] if score @s slotVaultFree matches 0 run tag @s add Full
execute as @e[tag=slot_vault] if score @s slotVaultMoney matches 0 run tag @s add Empty