tag @a[tag=ds_ingame] remove random_id_temp

scoreboard players add .value ds_id 1
scoreboard players operation @s ds_id = .value ds_id

execute as @a[tag=ds_ingame] unless score @s ds_id matches 1.. run tag @s add random_id_temp

execute as @a[tag=ds_ingame,sort=random,limit=1,tag=random_id_temp] run function deathswap:swap/random_id