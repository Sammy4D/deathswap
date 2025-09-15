kill @e[tag=random_location]
summon marker ~ ~ ~ {Tags:["random_location"]}
execute store result entity @e[tag=random_location,limit=1,sort=nearest] Rotation[0] float 1 run random value -180..180
execute as @e[tag=random_location,limit=1,sort=nearest] at @s align xyz in overworld run tp @a[team=deathswap] ^ ^ ^12500 ~ ~
kill @e[tag=random_location]
execute store result storage deathswap:game border_size int 1 run scoreboard players get worldborder ds_settings

function deathswap:start/border_macro with storage deathswap:game