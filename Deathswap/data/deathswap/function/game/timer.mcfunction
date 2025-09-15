execute if score player_count ds_game matches ..1 run return 2

execute if score time_until_swap ds_game matches 0 run function deathswap:swap/swap


function deathswap:game/timer_visual
scoreboard players reset s_zero ds_game
scoreboard players reset m_zero ds_game
scoreboard players reset time_minutes ds_game
scoreboard players reset time_seconds ds_game

schedule function deathswap:game/timer 1s

execute unless score time_until_swap ds_game matches 1.. run scoreboard players operation time_until_swap ds_game = time_between_swaps ds_settings
execute unless score time_until_swap ds_game matches 1.. run return run schedule function deathswap:game/timer 1s

execute if score time_until_swap ds_game matches 1..15 as @a[tag=ds_ingame] at @s run playsound minecraft:block.note_block.hat master @s ~ ~ ~ 0.5 1

scoreboard players remove time_until_swap ds_game 1

execute if score kill_timer ds_game matches 1.. run scoreboard players remove kill_timer ds_game 1

#execute if score show_timer ds_settings matches 1 run function deathswap:game/timer_visual

schedule function deathswap:game/timer 1s
function deathswap:game/sort_players
