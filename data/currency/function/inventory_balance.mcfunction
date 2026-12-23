execute store result score @s player_coin_total run clear @s minecraft:command_block[minecraft:item_model=coin] 0
execute store result score @s player_note_total run clear @s minecraft:chain_command_block[minecraft:item_model=note] 0

execute if items entity @s container.* #minecraft:bundles run function currency:count_bundles

scoreboard players operation @s player_currency_total = @s player_note_total
scoreboard players operation @s player_currency_total *= #stack StackConstant
scoreboard players operation @s player_currency_total += @s player_coin_total

execute if score @s player_currency_total matches 1..9 run title @s actionbar [{"text":"\uE064\uE064\uE064\uE008\uE004\u20B3 ","color":"gold","font":"currency:shifted"},{"score":{"name":"@s","objective":"player_currency_total"},"color":"white","font":"currency:shifted"}]
execute if score @s player_currency_total matches 10..99 run title @s actionbar [{"text":"\uE064\uE064\uE064\uE016\uE002\u20B3 ","color":"gold","font":"currency:shifted"},{"score":{"name":"@s","objective":"player_currency_total"},"color":"white","font":"currency:shifted"}]
execute if score @s player_currency_total matches 100..999 run title @s actionbar [{"text":"\uE064\uE064\uE064\uE016\uE008\u20B3 ","color":"gold","font":"currency:shifted"},{"score":{"name":"@s","objective":"player_currency_total"},"color":"white","font":"currency:shifted"}]
execute if score @s player_currency_total matches 1000..9999 run title @s actionbar [{"text":"\uE064\uE064\uE064\uE016\uE008\uE004\uE002\u20B3 ","color":"gold","font":"currency:shifted"},{"score":{"name":"@s","objective":"player_currency_total"},"color":"white","font":"currency:shifted"}]
execute if score @s player_currency_total matches 10000..99999 run title @s actionbar [{"text":"\uE064\uE064\uE064\uE032\uE004\u20B3 ","color":"gold","font":"currency:shifted"},{"score":{"name":"@s","objective":"player_currency_total"},"color":"white","font":"currency:shifted"}]
execute if score @s player_currency_total matches 100000..999999 run title @s actionbar [{"text":"\uE064\uE064\uE064\uE032\uE008\uE002\u20B3 ","color":"gold","font":"currency:shifted"},{"score":{"name":"@s","objective":"player_currency_total"},"color":"white","font":"currency:shifted"}]
