# Calculate payout based on matched tiletype and bonuses
# Scoreboards: matchCount, bonusCount (already set by spin_calc)
# Storage: gamblin:macro.tiletype (already stored by spin_calc)

# Set payoutBase and bonusMultiplier directly based on the macro tiletype value
data modify storage gamblin:macro payoutBase set value 0
data modify storage gamblin:macro bonusMultiplier set value 0

# Map tiletype to payout values
execute if data storage gamblin:macro {tiletype:"minecraft:sweet_berries"} run data modify storage gamblin:macro payoutBase set value 2
execute if data storage gamblin:macro {tiletype:"minecraft:sweet_berries"} run data modify storage gamblin:macro bonusMultiplier set value 1

execute if data storage gamblin:macro {tiletype:"minecraft:glow_berries"} run data modify storage gamblin:macro payoutBase set value 3
execute if data storage gamblin:macro {tiletype:"minecraft:glow_berries"} run data modify storage gamblin:macro bonusMultiplier set value 1

execute if data storage gamblin:macro {tiletype:"minecraft:glistering_melon_slice"} run data modify storage gamblin:macro payoutBase set value 4
execute if data storage gamblin:macro {tiletype:"minecraft:glistering_melon_slice"} run data modify storage gamblin:macro bonusMultiplier set value 1

execute if data storage gamblin:macro {tiletype:"minecraft:golden_apple"} run data modify storage gamblin:macro payoutBase set value 6
execute if data storage gamblin:macro {tiletype:"minecraft:golden_apple"} run data modify storage gamblin:macro bonusMultiplier set value 1

execute if data storage gamblin:macro {tiletype:"minecraft:bell"} run data modify storage gamblin:macro payoutBase set value 7
execute if data storage gamblin:macro {tiletype:"minecraft:bell"} run data modify storage gamblin:macro bonusMultiplier set value 2

execute if data storage gamblin:macro {tiletype:"minecraft:ender_eye"} run data modify storage gamblin:macro payoutBase set value 16
execute if data storage gamblin:macro {tiletype:"minecraft:ender_eye"} run data modify storage gamblin:macro bonusMultiplier set value 3

execute if data storage gamblin:macro {tiletype:"minecraft:diamond"} run data modify storage gamblin:macro payoutBase set value 32
execute if data storage gamblin:macro {tiletype:"minecraft:diamond"} run data modify storage gamblin:macro bonusMultiplier set value 5

execute if data storage gamblin:macro {tiletype:"minecraft:nether_star"} run data modify storage gamblin:macro payoutBase set value 90
execute if data storage gamblin:macro {tiletype:"minecraft:nether_star"} run data modify storage gamblin:macro bonusMultiplier set value 13

# Now copy storage values to scoreboards and calculate payout
execute as @s store result score @s payoutBase run data get storage gamblin:macro payoutBase
execute as @s store result score @s bonusMultiplier run data get storage gamblin:macro bonusMultiplier

# Calculate bonus total: bonusCount * bonusMultiplier
scoreboard players operation @s bonusTotal = @s bonusCount
scoreboard players operation @s bonusTotal *= @s bonusMultiplier

# Calculate final payout: payoutBase + bonusTotal
scoreboard players operation @s payoutAmount = @s payoutBase
scoreboard players operation @s payoutAmount += @s bonusTotal

# Dispatch payout loop
scoreboard players operation @s launchLoopAmount = @s payoutAmount
scoreboard players set @s launchLoopDelay 2
scoreboard players set @s dispenseTimer 0
tag @s add isLoopingPayout
