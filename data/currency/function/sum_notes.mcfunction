execute store result score #count invNoteTemp run data get storage currency:tmp notes[-1].count
scoreboard players operation @s player_note_total += #count invNoteTemp
data remove storage currency:tmp notes[-1]
execute if data storage currency:tmp notes[0] run function currency:sum_notes
