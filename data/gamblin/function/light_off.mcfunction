# Disable light on slot display
execute as @e[tag=slot_light,distance=..1] run data modify entity @s block_state.Properties.lit set value "false"
execute as @e[tag=slot_light,distance=..1] run data remove entity @s brightness