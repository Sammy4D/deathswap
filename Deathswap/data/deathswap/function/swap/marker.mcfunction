summon armor_stand ~ ~ ~ {Tags:["ds_swap_tp","new"],Small:1b,Silent:1b,Invisible:1b}
tp @e[tag=ds_swap_tp,tag=new] @s
tp @e[tag=ds_swap_tp,tag=new] ~ ~-0.3875 ~ ~ ~
scoreboard players operation @e[tag=ds_swap_tp,tag=new] ds_id = @s ds_id
tag @e[tag=ds_swap_tp,tag=new] remove new