execute as @a[team=deathswap] at @s run forceload add ~ ~ ~ ~ 

execute if score random_swap ds_settings matches 1 run scoreboard players reset * ds_id
execute if score random_swap ds_settings matches 1 run function deathswap:swap/random_id

execute as @a[tag=ds_ingame] at @s run function deathswap:swap/marker
execute as @a[tag=ds_ingame] at @s run function deathswap:swap/tp

scoreboard players reset * ds_kill_id
execute as @a[tag=ds_ingame] at @s run function deathswap:swap/kill_id
scoreboard players operation kill_timer ds_game = kill_timer ds_settings

title @a[tag=ds_ingame] actionbar ""
schedule function deathswap:swap/gravity 2t

forceload remove all