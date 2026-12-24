execute at @s run data modify storage gamblin:macro tiletype set from block ~ ~ ~ Items[0].id
execute if data storage gamblin:macro {tiletype:"minecraft:ender_eye"} run data modify storage gamblin:macro tiletype set from block ~ ~ ~ Items[1].id
execute if data storage gamblin:macro {tiletype:"minecraft:ender_eye"} run data modify storage gamblin:macro tiletype set from block ~ ~ ~ Items[2].id