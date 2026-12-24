# 1. Check if the block is a valid shelf (Using chiseled_bookshelf as it supports facing)
# If you are using a custom datapack tag, you can change this back to #minecraft:wooden_shelves
execute unless block ~ ~ ~ #minecraft:wooden_shelves run return fail
# 2. Summon donkey with a temporary tag for targeting
#execute as @s align xyz run summon minecraft:donkey ~0.5 ~0.01 ~0.5 {NoGravity:1b,Silent:1b,Invulnerable:1b,PersistenceRequired:1b,NoAI:1b,Tame:1b,ChestedHorse:1b,Tags:["new_slot_machine","slot_vault"],CustomName:"Slot Machine",equipment:{saddle:{id:"minecraft:tripwire_hook",count:1}},active_effects:[{id:"minecraft:invisibility",amplifier:0,duration:-1,show_particles:0b,show_icon:1b}],attributes:[{id:"minecraft:scale",base:0.6}],Items:[{Slot:14b,Slot:14b,id:"minecraft:diamond",count:1}]}

execute as @s align xyz run summon minecraft:donkey ~0.5 ~0.01 ~0.5 {NoGravity:1b,Silent:1b,Invulnerable:1b,PersistenceRequired:1b,NoAI:1b,Tame:1b,ChestedHorse:1b,Tags:["new_slot_machine","slot_vault"],CustomName:"Slot Machine",Passengers:[{id:armor_stand,ShowArms:1b,Invisible:1b,NoBasePlate:1b,Small:1b,DisabledSlots:63,attributes:[{id:scale,base:0.0625f}],Tags:["new_slot_machine","slot_mount"]}],equipment:{saddle:{id:"minecraft:tripwire_hook",count:1,components:{"minecraft:enchantment_glint_override":true,"minecraft:rarity":"uncommon","minecraft:item_name":{"italic":false,"text":"Slot Key"}}}},drop_chances:{saddle:0.000},active_effects:[{id:"minecraft:invisibility",amplifier:0,duration:-1,show_particles:0b,show_icon:1b}],attributes:[{id:"minecraft:scale",base:0.6}],Items:[{Slot:14b,Slot:14b,id:"minecraft:diamond",count:1}]}

execute as @s align xyz run summon block_display ~0.5 ~0.5 ~0.5 {Rotation:[0F,0F],Tags:["new_slot_machine","slot_screen"],transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[-0.495f,-0.495f,-0.4995f],scale:[0.99f,0.99f,0.1876f]},block_state:{Name:"minecraft:black_concrete"}}

execute as @s align xyz run summon block_display ~0.5 ~0.5 ~0.5 {Rotation:[0F,0F],Tags:["new_slot_machine","slot_glass"],transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[-0.495f,-0.495f,-0.495f],scale:[0.99f,0.99f,0.2501f]},block_state:{Name:"minecraft:tinted_glass"}}

execute as @s align xyz run summon block_display ~0.5 ~0.5 ~0.5 {Rotation:[0F,0F],Tags:["new_slot_machine","slot_crank"],transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0.25f,-0.25f,-0.25f],scale:[0.5f,0.5f,0.5f]},block_state:{Name:"minecraft:lever",Properties:{facing:"south",face:"wall",powered:"false"}}}

execute as @s align xyz run summon block_display ~0.5 ~0.5 ~0.5 {Rotation:[0F,0F],Tags:["new_slot_machine","slot_light"],brightness:{sky:15,block:15},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[-0.5f,0.0625f,-0.90625f],scale:[1f,1f,1f]},block_state:{Name:"minecraft:redstone_torch",Properties:{lit:"true"}}}

execute as @s align xyz run summon text_display ~0.5 ~0.5 ~0.5 {Tags:["new_slot_machine","slot_text"],transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0.5f,0.25f,-0.125f],scale:[1f,1f,1f]},text:{"sprite":"item/diamond"}}

execute as @s align xyz run summon interaction ~0.5 ~ ~0.5 {response:1b,Rotation:[0F,0F],Tags:["new_slot_machine","slot_click"]}

# 3. Rotate only the donkey we just spawned based on shelf direction
execute if block ~ ~ ~ #minecraft:wooden_shelves[facing=north] as @e[tag=new_slot_machine,predicate=gamblin:component,distance=..1] at @s run tp @s ~ ~ ~ -180 0
execute if block ~ ~ ~ #minecraft:wooden_shelves[facing=south] as @e[tag=new_slot_machine,predicate=gamblin:component,distance=..1] at @s run tp @s ~ ~ ~ 0 0
execute if block ~ ~ ~ #minecraft:wooden_shelves[facing=east] as @e[tag=new_slot_machine,predicate=gamblin:component,distance=..1] at @s run tp @s ~ ~ ~ -90 0
execute if block ~ ~ ~ #minecraft:wooden_shelves[facing=west] as @e[tag=new_slot_machine,predicate=gamblin:component,distance=..1] at @s run tp @s ~ ~ ~ 90 0

# Store Slot UUID For Later Use
execute as @e[tag=slot_vault,distance=..1] store result score @s SLTID0 store result storage gamblin:macro machine.uuid0 int 1 run data get entity @s UUID[0]
execute as @e[tag=slot_vault,distance=..1] store result score @s SLTID1 store result storage gamblin:macro machine.uuid1 int 1 run data get entity @s UUID[1]
execute as @e[tag=slot_vault,distance=..1] store result score @s SLTID2 store result storage gamblin:macro machine.uuid2 int 1 run data get entity @s UUID[2]
execute as @e[tag=slot_vault,distance=..1] store result score @s SLTID3 store result storage gamblin:macro machine.uuid3 int 1 run data get entity @s UUID[3]
# Assign Slot Spin score
execute as @e[tag=slot_vault,distance=..1] run scoreboard players set @s slotSpins 0

execute as @e[tag=slot_vault,distance=..1] run function gamblin:insert_key with storage gamblin:macro machine
#data modify storage gamblin:macro machine set value {"uuid0":0, "uuid1":0, "uuid2":0, "uuid3":0}

# . Remove the temp tag so it doesn't get rotated again later
tag @e[tag=new_slot_machine] remove new_slot_machine
