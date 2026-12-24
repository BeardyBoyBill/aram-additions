data modify storage gamblin:macro vault set value {"slot":0, "update":0}
$execute as @e[tag=slot_vault,distance=..1] run function gamblin:util/slot_upd {slot:0, update:$(update)}