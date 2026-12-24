# Validate payment conditions
execute as @e[tag=slot_click,distance=..1,nbt={interaction:{}}] at @s if entity @n[tag=slot_vault,distance=..1,tag=isLoopingPayout] run return fail
execute as @e[tag=slot_click,distance=..1,nbt={interaction:{}}] at @s on target unless entity @s[predicate=gamblin:has_money] run return fail
execute as @e[tag=slot_click,distance=..1,nbt={interaction:{}}] at @s unless score @n[tag=slot_vault,distance=..1] slotSpins matches 0 run return fail
execute as @e[tag=slot_click,distance=..1,nbt={interaction:{}}] at @s if entity @n[tag=slot_vault,tag=slotOperation,distance=..1] run return fail

# Update vault state and check capacity
function gamblin:balance_vault
function gamblin:update_status
execute as @e[tag=slot_vault,distance=..1] if entity @s[tag=Full] as @a at @n[tag=slot_click,nbt={interaction:{}},distance=..1] run function gamblin:error {message:[{"color":"red","selector":"@n[tag=slot_vault,distance=..1]"},{"color":"red","text":" is currently unable to take further payment.\nPlease contact owner and try again later..."}]}
execute as @e[tag=slot_vault,distance=..1] if entity @s[tag=Full] run return fail

# Process payment: update vault, clear diamond, play sound
execute as @e[tag=slot_vault,distance=..1] unless entity @s[tag=Full] run function gamblin:update_vault {update:1}
execute as @e[tag=slot_click,distance=..1,nbt={interaction:{}}] on target run clear @s minecraft:diamond 1
execute as @e[tag=slot_click,distance=..1,nbt={interaction:{}}] on target run playsound minecraft:block.chain.step player @s ~ ~ ~ 1 1

# Initialize spins
execute as @e[tag=slot_vault,distance=..1] run scoreboard players set @s slotSpins 3
