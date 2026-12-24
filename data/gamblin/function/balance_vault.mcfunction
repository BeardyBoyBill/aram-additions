# Calculate vault inventory state
data modify storage gamblin:macro vault set value {"slot":0, "update":0}
execute as @e[tag=slot_vault,distance=..1] store result score @s slotVaultMoney if items entity @s horse.* minecraft:diamond
execute as @e[tag=slot_vault,distance=..1] run scoreboard players set @s slotVaultFree 960
execute as @e[tag=slot_vault,distance=..1] run function gamblin:util/slot_calc {slot:0}
execute as @e[tag=slot_vault,distance=..1] run scoreboard players operation @s slotVaultFree -= @s slotVaultMoney