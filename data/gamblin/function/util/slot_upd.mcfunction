$scoreboard players set @s slotVaultPos $(slot)
$scoreboard players set @s slotVaultUpd $(update)

execute if score @s slotVaultUpd matches 0 run return fail
execute if score @s slotVaultPos matches 15.. run return fail
$execute store result score @s slotVaultVal run function gamblin:util/slot_val {slot:$(slot)}
scoreboard players operation @s slotVaultValOriginal = @s slotVaultVal

#execute if score @s slotVaultUpd matches ..-1 run # subtract script
#execute if score @s slotVaultUpd matches 1.. run # add script

# obstruction logic
#$execute if score @s slotVaultVal matches -1 run say Slot $(slot) Occupied
execute if score @s slotVaultVal matches -1 store result storage gamblin:macro vault.slot int 1 run scoreboard players add @s slotVaultPos 1
$execute if score @s slotVaultVal matches -1 run data modify storage gamblin:macro vault.update set value $(update)

# subtraction logic
#$execute if score @s slotVaultUpd matches ..-1 if score @s slotVaultValOriginal matches 0 run say Slot $(slot) is Empty
execute if score @s slotVaultUpd matches ..-1 if score @s slotVaultValOriginal matches 0 store result storage gamblin:macro vault.slot int 1 run scoreboard players add @s slotVaultPos 1
$execute if score @s slotVaultUpd matches ..-1 if score @s slotVaultValOriginal matches 0 run data modify storage gamblin:macro vault.update set value $(update)

#$execute if score @s slotVaultUpd matches ..-1 if score @s slotVaultValOriginal matches 1..64 run say Slot $(slot) has Diamond(s)
$execute if score @s slotVaultUpd matches ..-1 if score @s slotVaultValOriginal matches 1 run item replace entity @s horse.$(slot) with air
$execute if score @s slotVaultUpd matches ..-1 if score @s slotVaultValOriginal matches 2..64 store result entity @s Items[{Slot:$(slot)b}].count int 1 run scoreboard players remove @s slotVaultVal 1
execute if score @s slotVaultUpd matches ..-1 if score @s slotVaultValOriginal matches 1..64 store result storage gamblin:macro vault.update int 1 run scoreboard players add @s slotVaultUpd 1



# addition logic 
#$execute if score @s slotVaultUpd matches 1.. if score @s slotVaultValOriginal matches 64 run say Slot $(slot) Full
execute if score @s slotVaultUpd matches 1.. if score @s slotVaultValOriginal matches 64 store result storage gamblin:macro vault.slot int 1 run scoreboard players add @s slotVaultPos 1
$execute if score @s slotVaultUpd matches 1.. if score @s slotVaultValOriginal matches 64 run data modify storage gamblin:macro vault.update set value $(update)

#$execute if score @s slotVaultUpd matches 1.. if score @s slotVaultValOriginal matches 0..63 run say Slot $(slot) has Vacancy

$execute if score @s slotVaultUpd matches 1.. if score @s slotVaultValOriginal matches 0 run data modify entity @s Items[{Slot:$(slot)b}] merge value {id:"minecraft:diamond"}

$execute if score @s slotVaultUpd matches 1.. if score @s slotVaultValOriginal matches 1..63 store result entity @s Items[{Slot:$(slot)b}].count int 1 run scoreboard players add @s slotVaultVal 1
execute if score @s slotVaultUpd matches 1.. if score @s slotVaultValOriginal matches 0..63 store result storage gamblin:macro vault.update int 1 run scoreboard players remove @s slotVaultUpd 1

function gamblin:util/slot_upd with storage gamblin:macro vault

