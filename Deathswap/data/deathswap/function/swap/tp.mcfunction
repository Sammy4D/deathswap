#scoreboard players operation .next ds_id = @s ds_id
#scoreboard players add .next ds_id 1

tag @s add self_temp

execute as @a[tag=!self_temp,tag=ds_ingame] if score @s ds_id > @a[tag=self_temp,limit=1] ds_id run tag @s add number_bigger_temp

scoreboard players set .next ds_id 2147483647
scoreboard players operation .next ds_id < @a[tag=number_bigger_temp] ds_id

execute as @a[tag=ds_ingame] if score @s ds_id = .next ds_id run tag @s add next_tp

execute unless entity @a[tag=next_tp] run scoreboard players operation .next ds_id < @a[tag=ds_ingame] ds_id

execute unless entity @a[tag=next_tp] as @a[tag=ds_ingame] if score @s ds_id = .next ds_id run tag @s add next_tp

#say @s > @a[tag=next_tp]
tellraw @s [{"text": "You Teleported To ","color": "dark_aqua"},{"selector":"@a[tag=next_tp,limit=1]","color":"green"}]
playsound entity.experience_orb.pickup master @s ~ ~ ~ 9999999999999999999 1

execute as @e[tag=ds_swap_tp] if score @s ds_id = @a[tag=next_tp,limit=1] ds_id run tag @s add next_tp_marker

tp @s @e[tag=next_tp_marker,limit=1]
ride @s mount @e[tag=next_tp_marker,limit=1]

title @a[tag=ds_ingame] actionbar ""

tag @a[tag=ds_ingame] remove next_tp
tag @a remove self_temp
tag @e remove next_tp_marker
tag @e remove number_bigger_temp

execute store result storage deathswap:game tp_protection byte 1 run scoreboard players get tp_protection ds_settings
function deathswap:swap/tp_protection with storage deathswap:game

#attribute @s minecraft:generic.safe_fall_distance base set 9999999999999999999999999