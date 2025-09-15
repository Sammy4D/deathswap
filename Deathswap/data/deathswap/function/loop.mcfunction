execute store result score player_count ds_game if entity @a[tag=ds_ingame]

execute as @a[scores={ds_death=1..},tag=ds_ingame] run function deathswap:death
tag @a[scores={ds_death=1..},tag=ds_ingame] remove ds_ingame
scoreboard players reset @a ds_death

execute if score player_count ds_game matches ..1 if score game_active ds_game matches 1 run function deathswap:game/round_end

execute as @a if score @s Deathswap matches 1.. run function deathswap:help
scoreboard players enable @a Deathswap