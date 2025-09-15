title @a[team=deathswap] times 10 21 5

title @a[team=deathswap,tag=!ds_ingame] title {"text":"You Lost","color":"red"}
title @a[team=deathswap,tag=!ds_ingame] subtitle [{"selector":"@a[tag=ds_ingame,limit=1]","color":"gold"},{"text":" Won the Round","color":"gold"}]

scoreboard players add @a[tag=ds_ingame] ds_wins 1
scoreboard players add @a[tag=ds_ingame] ds_points 3

title @a[team=deathswap,tag=ds_ingame] title {"text":"You Win","color":"gold"}
scoreboard players set game_active ds_game 0
scoreboard players reset * ds_kill_id
schedule clear deathswap:game/timer

execute if score round ds_game matches 1.. run scoreboard players remove round ds_game 1
execute store result score player_count ds_game if entity @a[team=deathswap]
execute if score round ds_game matches 1.. if score player_count ds_game matches 2.. if score random_tp ds_settings matches 1 run return run schedule function deathswap:start/start_round 7.5s
execute if score round ds_game matches 1.. if score player_count ds_game matches 2.. if score random_tp ds_settings matches 0 run return run tellraw @a [{"text": "To start next round: ","color": "aqua"},{"text": "/function deathswap:start/start_round","color": "gold","italic": true,"underlined": true,"click_event":{"action":"suggest_command","command":"/function deathswap:start/start_round"}}]

title @a[team=deathswap] title ""
title @a[team=deathswap] subtitle ""
title @a[team=deathswap] actionbar ""
clear @a[team=deathswap]

function deathswap:end
function deathswap:end_reset