# Enable light on slot display
execute as @e[tag=slot_light,distance=..1] run data modify entity @s block_state.Properties.lit set value "true"
execute as @e[tag=slot_light,distance=..1] run data merge entity @s {brightness:{sky:15, block:15}}