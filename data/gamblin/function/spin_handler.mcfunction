# Validate spin available and machine not looping
execute as @e[tag=slot_click,distance=..1,nbt={interaction:{}}] at @s if entity @n[tag=slot_vault,distance=..1,tag=isLoopingPayout] run return fail
execute as @e[tag=slot_click,distance=..1,nbt={interaction:{}}] at @s unless score @n[tag=slot_vault,distance=..1] slotSpins matches 1.. run return fail

# Decrement spins and mark operation
execute as @e[tag=slot_vault,distance=..1] run scoreboard players remove @s slotSpins 1
execute as @e[tag=slot_vault,distance=..1] run tag @s add slotOperation

# Play activation sounds
execute as @e[tag=slot_click,distance=..1,nbt={interaction:{}}] on target run playsound minecraft:block.copper_grate.hit player @s ~ ~ ~ 1 0.5
execute as @e[tag=slot_click,distance=..1,nbt={interaction:{}}] on target run playsound minecraft:block.vault.activate player @s ~ ~ ~ 1 1
execute as @e[tag=slot_click,distance=..1,nbt={interaction:{}}] on target run playsound minecraft:block.vault.activate player @s ~ ~ ~ 1 1.5
execute as @e[tag=slot_click,distance=..1,nbt={interaction:{}}] on target run playsound minecraft:item.armor.equip_chain player @s ~ ~ ~ 1 0.5

# Cycle and evaluate slots
function gamblin:util/spin_cyc {slot:0}
function gamblin:util/spin_cyc {slot:1}
function gamblin:util/spin_cyc {slot:2}
function gamblin:util/spin_tile
function gamblin:util/spin_calc with storage gamblin:macro
