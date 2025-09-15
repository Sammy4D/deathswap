execute store result score player_count ds_game if entity @a[team=deathswap]
execute unless score player_count ds_game matches 2.. run playsound block.note_block.didgeridoo master @s
execute unless score player_count ds_game matches 2.. run return run tellraw @a {"text":"Not Enough Players, Make sure everybody is in the Team: deathswap",color:red,click_event:{action:suggest_command,command:"/team join deathswap"}}

scoreboard players reset * ds_game
scoreboard players operation round ds_game = round_amount ds_settings
scoreboard players reset * ds_points

scoreboard players set time_decimal ds_game 10
function deathswap:start/start_round