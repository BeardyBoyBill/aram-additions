# Advance the current spin animation and resolve the result once the configured sequence length is reached.
# The sequence length is stored on the slot vault entity as spinSeqLength.

scoreboard players add @s spinSeqTimer 1

# Keep the tiles cycling so the animation feels active while the timer runs.
function gamblin:util/spin_cyc {slot:0}
function gamblin:util/spin_cyc {slot:1}
function gamblin:util/spin_cyc {slot:2}
function gamblin:util/spin_tile

# Placeholder debug feedback while the spin is in progress.
execute if score @s spinSeqTimer matches 1 run playsound minecraft:block.note_block.hat player @a[distance=..16] ~ ~ ~ 1 1
execute if score @s spinSeqTimer matches 4 run playsound minecraft:block.note_block.guitar player @a[distance=..16] ~ ~ ~ 1 1
execute if score @s spinSeqTimer matches 8 run playsound minecraft:block.note_block.xylophone player @a[distance=..16] ~ ~ ~ 1 1
execute if score @s spinSeqTimer matches 12 run playsound minecraft:block.note_block.bell player @a[distance=..16] ~ ~ ~ 1 1.2
execute if score @s spinSeqTimer matches 16 run playsound minecraft:block.note_block.chime player @a[distance=..16] ~ ~ ~ 1 1.4

# Resolve the result once the configured sequence time has elapsed.
execute if score @s spinSeqTimer >= @s spinSeqLength run function gamblin:util/spin_calc with storage gamblin:macro
execute if score @s spinSeqTimer >= @s spinSeqLength run playsound minecraft:block.note_block.pling player @a[distance=..16] ~ ~ ~ 1 1.5
execute if score @s spinSeqTimer >= @s spinSeqLength run tag @s remove spinTimelineActive
execute if score @s spinSeqTimer >= @s spinSeqLength run scoreboard players set @s spinSeqTimer 0
