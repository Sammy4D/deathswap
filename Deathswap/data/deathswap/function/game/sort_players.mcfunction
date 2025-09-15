tag @s add sorted_temp
tag @a remove sorting_temp

scoreboard players add .value ds_sorting 1
scoreboard players operation @s ds_sorting = .value ds_sorting

scoreboard players reset .sort ds_sorting

scoreboard players operation .sort ds_sorting > @a[tag=!sorted_temp] ds_points
execute as @a[tag=!sorted_temp] if score @s ds_points = .sort ds_sorting run tag @s add sorting_temp

execute as @a[tag=sorting_temp,limit=1,sort=random  ] run function deathswap:game/sort_players

tag @a remove sorted_temp
scoreboard players reset .value ds_sorting

#tag @s add self_temp
#execute as @a[team=deathswap] if score @s ds_sorting = @a[limit=1,tag=self_temp] ds_sorting run scoreboard players add @a[limit=1,tag=self_temp] ds_sorting 1
#execute as @a[team=deathswap] if score @s ds_sorting >= @a[limit=1,tag=self_temp] ds_sorting run scoreboard players add @s ds_sorting 1
#tag @a remove self_temp