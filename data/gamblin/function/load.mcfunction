# All the things that need to happen on load or /reload
scoreboard objectives add slotVaultPos dummy
scoreboard objectives add slotVaultVal dummy
scoreboard objectives add slotVaultValOriginal dummy
scoreboard objectives add slotVaultUpd dummy

scoreboard objectives add slotVaultMoney dummy
scoreboard objectives add slotVaultFree dummy

scoreboard objectives add slotSpins dummy
scoreboard objectives add spinAnim dummy

scoreboard objectives add SLTID0 dummy
scoreboard objectives add SLTID1 dummy
scoreboard objectives add SLTID2 dummy
scoreboard objectives add SLTID3 dummy

scoreboard objectives add PLRID0 dummy
scoreboard objectives add PLRID1 dummy
scoreboard objectives add PLRID2 dummy
scoreboard objectives add PLRID3 dummy

scoreboard objectives add matchCount dummy
scoreboard objectives add WLDCount dummy
scoreboard objectives add bonusCount dummy

scoreboard objectives add dispenseTimer dummy
scoreboard objectives add launchLoopAmount dummy
scoreboard objectives add launchLoopDelay dummy

scoreboard objectives add payoutBase dummy
scoreboard objectives add bonusMultiplier dummy
scoreboard objectives add bonusTotal dummy
scoreboard objectives add payoutAmount dummy

data modify storage gamblin:macro vault set value {"slot":0, "update":0}
data modify storage gamblin:macro machine set value {"uuid0":0, "uuid1":0, "uuid2":0, "uuid3":0}