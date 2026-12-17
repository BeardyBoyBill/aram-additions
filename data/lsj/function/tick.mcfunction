# This function runs every tick

# ── STEP UP ──────────────────────────────────────────────────────────────────
# 'if block ~ ~1 ~ air' guards against ceiling clips before each lift
execute as @e[tag=Epstein,nbt={OnGround:1b}] at @s unless block ~ ~ ~ #minecraft:enchantment_power_transmitter if block ~ ~1 ~ air run tp @s ~ ~0.2 ~
execute as @e[tag=Epstein,nbt={OnGround:1b}] at @s unless block ~ ~ ~ #minecraft:enchantment_power_transmitter if block ~ ~1 ~ air run tp @s ~ ~0.2 ~

# ── MOVEMENT ─────────────────────────────────────────────────────────────────
# Walk (1.5–8 blocks)
# Fix 1: 'unless entity @n[..distance=..1.5]' — if ANY baby villager is in crouching
#          range, walking is suppressed entirely. Prevents walk triggering on a far
#          villager while a closer one already pushed the pose into crouching.
# Fix 2: Added 'distance=1.5..8' to the intermediate facing selector — it previously
#          used bare @n which could lock onto a totally different (nearer) villager,
#          causing mismatched facing vs movement direction.
execute as @e[type=mannequin,limit=32,tag=Epstein,nbt={OnGround:1b}] at @s unless entity @n[type=minecraft:villager,predicate=lsj:is_baby,distance=..1.5,limit=1] if entity @n[type=minecraft:villager,predicate=lsj:is_baby,distance=1.5..8,limit=1] facing entity @n[type=minecraft:villager,predicate=lsj:is_baby,distance=1.5..8] feet positioned over world_surface run teleport @s ^ ^ ^0.2 facing entity @n[type=minecraft:villager,predicate=lsj:is_baby,distance=1.5..8] feet

# Run (8–24 blocks)
# Same pattern — guard against any villager inside the walk zone suppressing run
execute as @e[type=mannequin,limit=32,tag=Epstein,nbt={OnGround:1b}] at @s unless entity @n[type=minecraft:villager,predicate=lsj:is_baby,distance=..8,limit=1] if entity @n[type=minecraft:villager,predicate=lsj:is_baby,distance=8..24,limit=1] facing entity @n[type=minecraft:villager,predicate=lsj:is_baby,distance=8..24] feet positioned over world_surface run teleport @s ^ ^ ^0.5 facing entity @n[type=minecraft:villager,predicate=lsj:is_baby,distance=8..24] feet

# ── POSE ─────────────────────────────────────────────────────────────────────
execute as @e[type=mannequin,limit=32,tag=Epstein,nbt={OnGround:1b}] at @s unless entity @n[type=minecraft:villager,predicate=lsj:is_baby,distance=..1.5,limit=1] run data modify entity @s pose set value "standing"
execute as @e[type=mannequin,limit=32,tag=Epstein,nbt={OnGround:1b}] at @s if entity @n[type=minecraft:villager,predicate=lsj:is_baby,distance=..1.5,limit=1] run data modify entity @s pose set value "crouching"

# ── FACING ───────────────────────────────────────────────────────────────────
execute as @e[type=mannequin,limit=1,tag=Epstein,nbt={OnGround:1b}] at @s anchored eyes if entity @p[distance=..24,sort=nearest] unless entity @n[type=minecraft:villager,predicate=lsj:is_baby,distance=..24] run tp @s ~ ~ ~ facing entity @p[distance=..24,sort=nearest] eyes
execute as @e[type=mannequin,limit=1,tag=Epstein,nbt={OnGround:1b}] at @s anchored eyes if entity @n[type=minecraft:villager,predicate=lsj:is_baby,distance=..24] run tp @s ~ ~ ~ facing entity @n[type=minecraft:villager,predicate=lsj:is_baby] eyes