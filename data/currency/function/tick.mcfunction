execute as @a run function currency:inventory_balance 
#execute as @a run title @s actionbar [{"text":"Coins: ","color":"gold"},{"score":{"name":"@s","objective":"player_coin_total"},"color":"white"}]
execute as @a if score @s player_currency_total matches 1..9 run title @s actionbar [{"text":"\uE064\uE064\uE064\uE008\uE004\u20B3 ","color":"gold","font":"currency:shifted"},{"score":{"name":"@s","objective":"player_currency_total"},"color":"white","font":"currency:shifted"}]
execute as @a if score @s player_currency_total matches 10..99 run title @s actionbar [{"text":"\uE064\uE064\uE064\uE016\uE002\u20B3 ","color":"gold","font":"currency:shifted"},{"score":{"name":"@s","objective":"player_currency_total"},"color":"white","font":"currency:shifted"}]
execute as @a if score @s player_currency_total matches 100..999 run title @s actionbar [{"text":"\uE064\uE064\uE064\uE016\uE008\u20B3 ","color":"gold","font":"currency:shifted"},{"score":{"name":"@s","objective":"player_currency_total"},"color":"white","font":"currency:shifted"}]
execute as @a if score @s player_currency_total matches 1000..9999 run title @s actionbar [{"text":"\uE064\uE064\uE064\uE016\uE008\uE004\uE002\u20B3 ","color":"gold","font":"currency:shifted"},{"score":{"name":"@s","objective":"player_currency_total"},"color":"white","font":"currency:shifted"}]
execute as @a if score @s player_currency_total matches 10000..99999 run title @s actionbar [{"text":"\uE064\uE064\uE064\uE032\uE004\u20B3 ","color":"gold","font":"currency:shifted"},{"score":{"name":"@s","objective":"player_currency_total"},"color":"white","font":"currency:shifted"}]
execute as @a if score @s player_currency_total matches 100000..999999 run title @s actionbar [{"text":"\uE064\uE064\uE064\uE032\uE008\uE002\u20B3 ","color":"gold","font":"currency:shifted"},{"score":{"name":"@s","objective":"player_currency_total"},"color":"white","font":"currency:shifted"}]

tag @e[type=armor_stand,tag=name_blocker] add to_kill
execute as @e on passengers if entity @s[type=armor_stand,tag=to_kill] run tag @s remove to_kill
kill @e[type=armor_stand,tag=to_kill]