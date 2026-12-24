#execute unless score @s slotVaultPos matches 0..2 run return fail
#execute store result storage gamblin:macro vault.slot int 1 run scoreboard players add @s slotVaultPos 1 

#function gamblin:util/slot_calc with storage gamblin:macro vault

$execute as @e[tag=slot_vault,distance=..1] store result score @e[tag=slot_vault,distance=..1] matchCount if items block ~ ~ ~ container.* $(tiletype)
execute as @e[tag=slot_vault,distance=..1] store result score @e[tag=slot_vault,distance=..1] WLDCount if items block ~ ~ ~ container.* minecraft:ender_eye

execute as @e[tag=slot_vault,distance=..1] run scoreboard players operation @s matchCount += @s WLDCount
execute as @e[tag=slot_vault,distance=..1] store result score @e[tag=slot_vault,distance=..1] bonusCount if items block ~ ~ ~ container.* *[minecraft:enchantment_glint_override=1]

# Calculate payout on 3-match
execute as @e[tag=slot_vault,distance=..1] if score @s matchCount matches 3 run function gamblin:util/payout_calc with storage gamblin:macro