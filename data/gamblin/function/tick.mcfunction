# What makes this datapack tick

execute as @a unless entity @s[scores={PLRID0=-2147483648..2147483647,PLRID1=-2147483648..2147483647,PLRID2=-2147483648..2147483647,PLRID3=-2147483648..2147483647}] run function gamblin:init_player

execute as @a store result score @s SLTID0 run data get entity @s SelectedItem.components."minecraft:custom_data".SLTUUID[0]
execute as @a store result score @s SLTID1 run data get entity @s SelectedItem.components."minecraft:custom_data".SLTUUID[1]
execute as @a store result score @s SLTID2 run data get entity @s SelectedItem.components."minecraft:custom_data".SLTUUID[2]
execute as @a store result score @s SLTID3 run data get entity @s SelectedItem.components."minecraft:custom_data".SLTUUID[3]

execute as @e[tag=slot_text] if data entity @n[tag=slot_text] text{extra: [{sprite:"minecraft:item/diamond"}], text: "1"} run data modify entity @s text set value ""
execute as @e[tag=slot_text] at @s if entity @p[predicate=gamblin:has_money,distance=..5] if score @n[tag=slot_vault,distance=..1] slotSpins matches 0 run data modify entity @s text set value ["1",{"sprite":"item/diamond"}]

execute as @e[type=minecraft:interaction,tag=slot_click] at @s if data entity @s interaction run function gamblin:rc_handler
execute as @e[type=minecraft:interaction,tag=slot_click] at @s if data entity @s attack run function gamblin:lc_handler

execute as @e[tag=slot_vault] at @s run attribute @s minecraft:scale base set 0.6

execute as @e[tag=slot_vault] at @s if score @s SLTID0 = @n[nbt={SelectedItem:{id:"minecraft:tripwire_hook"}},predicate=gamblin:sneaking] SLTID0 if score @s SLTID1 = @n[nbt={SelectedItem:{id:"minecraft:tripwire_hook"}},predicate=gamblin:sneaking] SLTID1 if score @s SLTID2 = @n[nbt={SelectedItem:{id:"minecraft:tripwire_hook"}},predicate=gamblin:sneaking] SLTID2 if score @s SLTID3 = @n[nbt={SelectedItem:{id:"minecraft:tripwire_hook"}},predicate=gamblin:sneaking] SLTID3 run attribute @s minecraft:scale base set 0.72

execute as @e[tag=slot_vault] at @s if entity @s[nbt={equipment:{saddle:{id:"minecraft:tripwire_hook"}}}] if entity @a[predicate=gamblin:sneaking] run attribute @s minecraft:scale base set 0.72

# Anti-slot-item hopper extraction measure.
execute as @e[tag=slot_vault] at @s run fill ~-1 ~-1 ~-1 ~1 ~1 ~1 minecraft:hopper[enabled=false] replace minecraft:hopper[enabled=true]

function gamblin:update_status

# Continue launch loops for slot vaults that are actively dispensing
execute as @e[tag=slot_vault,tag=isLoopingPayout] run scoreboard players add @s dispenseTimer 1
execute as @e[tag=slot_vault,tag=isLoopingPayout] if score @s dispenseTimer >= @s launchLoopDelay at @s run function gamblin:launch_payout
execute as @e[tag=slot_vault,tag=isLoopingPayout] if score @s dispenseTimer >= @s launchLoopDelay run scoreboard players remove @s launchLoopAmount 1
execute as @e[tag=slot_vault,tag=isLoopingPayout] if score @s dispenseTimer >= @s launchLoopDelay run scoreboard players set @s dispenseTimer 0
execute as @e[tag=slot_vault,tag=isLoopingPayout] if score @s launchLoopAmount matches ..0 run tag @s remove isLoopingPayout
execute as @e[tag=slot_vault,tag=isLoopingPayout] if score @s launchLoopAmount matches ..0 run scoreboard players reset @s launchLoopAmount
execute as @e[tag=slot_vault,tag=isLoopingPayout] if score @s launchLoopAmount matches ..0 run scoreboard players reset @s launchLoopDelay
execute as @e[tag=slot_vault,tag=isLoopingPayout] if score @s launchLoopAmount matches ..0 run scoreboard players reset @s dispenseTimer

execute as @e[tag=slot_vault] run tag @s remove slotOperation

execute as @e[type=minecraft:interaction,tag=slot_click] run data remove entity @s interaction
execute as @e[type=minecraft:interaction,tag=slot_click] run data remove entity @s attacker

#execute as @e[tag=slot_vault] at @s unless block ~ ~ ~ #minecraft:wooden_shelves run
execute as @e[tag=slot_vault] at @s unless block ~ ~ ~ #minecraft:wooden_shelves run kill @e[predicate=gamblin:component,distance=..1]