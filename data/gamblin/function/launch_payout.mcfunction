# 1. Remove one diamond from the vault state for each launch payout
function gamblin:update_vault {update:-1}

# 2. Spawn the diamond item 1 block in front of the shooter with a 1-second pickup delay
summon item ^ ^ ^ {Tags:["shot_diamond"],PickupDelay:20s,Item:{id:"minecraft:diamond",count:1}}

# 2. Check the shooter's direction (@s) and set velocity accordingly
# South (+Z axis) - 0 degrees
execute if entity @s[y_rotation=-45..45] run data modify entity @e[tag=shot_diamond,limit=1] Motion set value [0.0, 0.25, 0.1]

# West (-X axis) - 90 degrees
execute if entity @s[y_rotation=45..135] run data modify entity @e[tag=shot_diamond,limit=1] Motion set value [-0.1, 0.25, 0.0]

# North (-Z axis) - 180/-180 degrees
execute if entity @s[y_rotation=135..180] run data modify entity @e[tag=shot_diamond,limit=1] Motion set value [0.0, 0.25, -0.1]
execute if entity @s[y_rotation=-180..-135] run data modify entity @e[tag=shot_diamond,limit=1] Motion set value [0.0, 0.25, -0.1]

# East (+X axis) - -90/270 degrees
execute if entity @s[y_rotation=-135..-45] run data modify entity @e[tag=shot_diamond,limit=1] Motion set value [0.1, 0.25, 0.0]

# 3. Strip the temporary tracking tag so subsequent shots function perfectly
tag @e[tag=shot_diamond] remove shot_diamond

execute at @s run playsound minecraft:block.dispenser.dispense player @a ~ ~ ~ 1 1.5