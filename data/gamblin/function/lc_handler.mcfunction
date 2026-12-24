#particle minecraft:ash ~ ~ ~
execute as @e[tag=slot_vault,distance=..1] if entity @s[tag=isLoopingPayout] run return fail
#function gamblin:light_on
#function gamblin:crank_down
#function gamblin:update_vault {update:-1}