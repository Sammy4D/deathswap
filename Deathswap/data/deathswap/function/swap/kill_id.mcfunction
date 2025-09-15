execute as @e[tag=ds_swap_tp,type=armor_stand,limit=1,sort=nearest] run tag @s add tpd_to_marker

tag @s add self_temp
execute as @e[tag=ds_swap_tp,type=armor_stand] if score @s ds_id = @a[limit=1,tag=self_temp] ds_id run tag @s add self_marker_temp

execute as @a[tag=ds_ingame] if score @s ds_id = @e[tag=tpd_to_marker,limit=1] ds_id run tag @s add tpd_to

scoreboard players operation @a[tag=tpd_to] ds_kill_id = @s ds_id

tag @a remove self_temp
tag @e remove self_marker_temp
tag @a remove tpd_to
tag @e remove tpd_to_marker