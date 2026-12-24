# Crank animation - powered down (visually activates)
execute as @e[tag=slot_crank,distance=..1] run data modify entity @s block_state.Properties.powered set value "false"