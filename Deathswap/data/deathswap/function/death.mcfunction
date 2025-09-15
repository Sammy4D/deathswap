tag @s add self_temp
execute at @s as @a[team=deathswap,tag=!self_temp] if score @s ds_kill_id = @a[tag=self_temp,limit=1] ds_id run tag @s add killer_temp
scoreboard players add @a[tag=killer_temp] ds_kills 1
scoreboard players add @a[tag=killer_temp] ds_points 1

tag @s remove self_temp
tag @a remove killer_temp

scoreboard players reset @s ds_id
gamemode spectator @s

tp @s @a[tag=ds_ingame,limit=1,sort=random,distance=0.5..]