tag @a remove ds_winner
scoreboard players reset .win_check ds_points
scoreboard players operation .win_check ds_points > @a[team=deathswap] ds_points
execute as @a if score @s ds_points = .win_check ds_points run tag @s add ds_winner

scoreboard players reset * ds_sorting
scoreboard players set .value ds_sorting -1
function deathswap:game/sort_players

tellraw @a[team=deathswap,scores={ds_sorting=1..}] {"text": "========================","color": "gold","bold": true}

#tellraw @a[team=deathswap,scores={ds_sorting=1..}] ""

execute as @a[team=deathswap,scores={ds_sorting=1}] run function deathswap:end/winner

execute if entity @a[team=deathswap,scores={ds_sorting=2..}] run tellraw @a[team=deathswap,scores={ds_sorting=1..}] ""

execute as @a[team=deathswap,scores={ds_sorting=2}] run function deathswap:end/tellraw

execute as @a[team=deathswap,scores={ds_sorting=3}] run function deathswap:end/tellraw

tellraw @a[team=deathswap,scores={ds_sorting=4..}] ""

execute as @a[team=deathswap,scores={ds_sorting=4..}] run function deathswap:end/loser

#tellraw @a[team=deathswap,scores={ds_sorting=4..}] ""

tellraw @a[team=deathswap,scores={ds_sorting=1..}] {"text": "========================","color": "gold","bold": true}

tag @a remove ds_winner