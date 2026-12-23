schedule function currency:tick 10t replace
execute as @a run function currency:inventory_balance
execute as @e[type=armor_stand,tag=name_blocker] run function currency:check_blocker
