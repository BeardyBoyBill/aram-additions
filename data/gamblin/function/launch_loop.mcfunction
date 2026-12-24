# Launch loop - fires launch_payout with configurable delay between each dispatch
# Macro parameters: amount (number of times to fire), delay (ticks between each fire)
# Usage: function gamblin:launch_loop {amount:X, delay:Y}
# Must be executed as slot_vault entity at the location of the slot machine

# Initialize from macro parameters on first call
$scoreboard players set @s launchLoopAmount $(amount)
$scoreboard players set @s launchLoopDelay $(delay)
scoreboard players set @s dispenseTimer 0

# Tag to mark this entity as having an active loop
tag @s add isLoopingPayout
