execute store result score #count invCoinTemp run data get storage currency:tmp coins[-1].count
scoreboard players operation @s player_coin_total += #count invCoinTemp
data remove storage currency:tmp coins[-1]
execute if data storage currency:tmp coins[0] run function currency:sum_coins
