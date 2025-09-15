execute store result score player_count ds_game if entity @a[team=deathswap]
execute unless score player_count ds_game matches 2.. run playsound block.note_block.didgeridoo master @a
execute unless score player_count ds_game matches 2.. run return run tellraw @a {"text":"Not Enough Players, Make sure everybody is in the Team: deathswap",color:red,click_event:{action:suggest_command,command:"/team join deathswap"}}

scoreboard players reset * ds_id
scoreboard players reset * ds_kill_id
scoreboard players set game_active ds_game 1

advancement revoke @a[team=deathswap] everything
recipe take @a[team=deathswap] *

gamerule doImmediateRespawn true
worldborder set 59999900 1

tag @a remove ds_ingame
tag @a remove ds_voted_new_tp
tag @a remove ds_voted_start_soon

tag @a[team=deathswap] add ds_ingame
gamemode survival @a[team=deathswap]

execute as @a[tag=ds_ingame,sort=arbitrary] run function deathswap:start/id

gamemode survival @a[tag=ds_ingame]

function deathswap:start/settings

scoreboard players set countdown ds_game 31
schedule clear deathswap:game/timer
schedule function deathswap:start/countdown 1s
function deathswap:start/vote

execute as @e[type=!player] run data modify entity @s NoAI set value 1b
execute as @e[type=!player] run data modify entity @s Invulnerable set value 1b

function deathswap:start/kill
function deathswap:start/tp

scoreboard players operation spread_size ds_settings = worldborder ds_settings
scoreboard players set math ds_settings 2
scoreboard players operation spread_size ds_settings /= math ds_settings
execute store result storage deathswap:game spread_size float 1 run scoreboard players get spread_size ds_settings

scoreboard players operation spread_distance ds_settings = worldborder ds_settings
execute store result score player_count ds_game if entity @a[team=deathswap]
scoreboard players operation spread_distance ds_settings /= player_count ds_game
execute store result storage deathswap:game spread_distance float 1 run scoreboard players get spread_distance ds_settings

scoreboard players reset math ds_settings
scoreboard players reset spread_distance ds_settings
scoreboard players reset spread_size ds_settings
execute if score spreadplayers ds_settings matches 1 run function deathswap:start/spread_macro with storage deathswap:game

time set 0
weather clear
effect clear @a[team=deathswap]
effect give @a[team=deathswap] instant_health 30 255 true
effect give @a[team=deathswap] saturation 30 255 true
xp set @a[team=deathswap] 0 levels
xp set @a[team=deathswap] 0 points