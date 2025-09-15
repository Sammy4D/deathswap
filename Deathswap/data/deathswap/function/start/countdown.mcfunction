execute unless score countdown ds_game matches 1.. run return fail
execute unless score game_active ds_game matches 1.. run return run function deathswap:start/not_enough_players
## >>

schedule function deathswap:start/countdown 1s
scoreboard players remove countdown ds_game 1

title @a[tag=ds_ingame] times 0 21 5
title @a[tag=ds_ingame] title {"text":"Game Starting In...","color":"dark_aqua"}

execute if score countdown ds_game matches 6..30 run title @a[tag=ds_ingame] subtitle {"score":{"objective":"ds_game","name":"countdown"},"color":"green"}
execute if score countdown ds_game matches 4..5 run title @a[tag=ds_ingame] subtitle {"score":{"objective":"ds_game","name":"countdown"},"color":"gold"}
execute if score countdown ds_game matches 1..3 run title @a[tag=ds_ingame] subtitle {"score":{"objective":"ds_game","name":"countdown"},"color":"dark_red"}

execute as @a[tag=ds_ingame] at @s run playsound minecraft:block.note_block.hat master @s ~ ~ ~

execute as @a[tag=ds_ingame] run attribute @s jump_strength base set 0

execute as @a[tag=ds_ingame] run attribute @s movement_speed base set 0

execute as @a[tag=ds_ingame] run attribute @s block_interaction_range base set 0
execute as @a[tag=ds_ingame] run attribute @s entity_interaction_range base set 0

effect give @a[tag=ds_ingame] resistance infinite 255 true
effect give @a[tag=ds_ingame] regeneration infinite 255 true
effect give @a[tag=ds_ingame] saturation infinite 255 true
effect give @a[tag=ds_ingame] fire_resistance infinite 255 true
effect give @a[tag=ds_ingame] instant_health infinite 255 true
effect give @a[tag=ds_ingame] water_breathing infinite 255 true

execute as @e[type=!player] run data modify entity @s NoAI set value 1b
execute as @e[type=!player] run data modify entity @s Invulnerable set value 1b

## >>
execute if score countdown ds_game matches 1.. run return fail
## >>

schedule clear deathswap:start/vote

stopsound @a[tag=ds_ingame] master block.note_block.hat
execute as @a[tag=ds_ingame] at @s run playsound entity.experience_orb.pickup master @s ~ ~ ~

title @a[tag=ds_ingame] title {"text":"Game Started!","color":"green"}
title @a[tag=ds_ingame] subtitle ""

execute as @a[tag=ds_ingame] run attribute @s jump_strength base set 0.41999998688697815

execute as @a[tag=ds_ingame] run attribute @s movement_speed base set 0.10000000149011612

execute as @a[tag=ds_ingame] run attribute @s block_interaction_range base set 5.0
execute as @a[tag=ds_ingame] run attribute @s entity_interaction_range base set 5.0

function deathswap:game/timer

kill @e[type=item]

effect clear @a[tag=ds_ingame]
effect give @a[tag=ds_ingame] resistance 10 255 true
effect give @a[tag=ds_ingame] regeneration 10 255 true
effect give @a[tag=ds_ingame] saturation 10 255 true
effect give @a[tag=ds_ingame] fire_resistance 10 255 true
effect give @a[tag=ds_ingame] instant_health 10 255 true
effect give @a[tag=ds_ingame] water_breathing 10 255 true

execute as @e[type=!player] run data modify entity @s NoAI set value 0b
execute as @e[type=!player] run data modify entity @s Invulnerable set value 0b