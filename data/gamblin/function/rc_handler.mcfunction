# Right-click: Disable light, crank up, accept payment, initiate spin
execute as @e[tag=slot_vault,distance=..1] if entity @s[tag=isLoopingPayout] run return fail

# Toggle crank animation
function gamblin:crank_up
function gamblin:light_off

# Accept payment and initialize spins
function gamblin:trans_handler

# Spin logic and update display
function gamblin:spin_handler
function gamblin:spin_text