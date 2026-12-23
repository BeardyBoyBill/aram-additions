scoreboard objectives add player_coin_total dummy
scoreboard objectives add player_note_total dummy
scoreboard objectives add player_currency_total dummy

scoreboard objectives add invCoinTemp dummy
scoreboard objectives add invNoteTemp dummy

scoreboard objectives add StackConstant dummy
scoreboard players set #stack StackConstant 64

schedule function currency:tick 10t replace
