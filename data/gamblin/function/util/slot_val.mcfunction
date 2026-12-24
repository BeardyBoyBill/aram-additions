$execute if items entity @s horse.$(slot) minecraft:diamond run return run data get entity @s Items[{Slot:$(slot)b}].count
$execute if items entity @s horse.$(slot) * run return -1
return 0