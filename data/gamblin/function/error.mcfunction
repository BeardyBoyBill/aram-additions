execute as @e[tag=slot_click,distance=..1] on target at @s run playsound minecraft:block.note_block.bass block @s ~ ~ ~ 1 0.5
$execute as @e[tag=slot_click,distance=..1] on target run tellraw @s $(message)
return fail