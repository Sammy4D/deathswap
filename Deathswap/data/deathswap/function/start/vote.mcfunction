execute unless score countdown ds_game matches 6.. run return run clear @a[tag=ds_ingame]
schedule function deathswap:start/vote 1t

item replace entity @a[tag=ds_ingame] hotbar.5 with gunpowder[consumable={animation:"none",consume_seconds:241700000,has_consume_particles:false},minecraft:custom_data={ds_vote_item:2b},minecraft:max_stack_size=1,minecraft:custom_name={"text":"New Location ❌","color":"gray","italic":false}]
item replace entity @a[tag=ds_ingame] hotbar.3 with gray_dye[consumable={animation:"none",consume_seconds:241700000,has_consume_particles:false},minecraft:custom_data={ds_vote_item:1b},minecraft:max_stack_size=1,minecraft:custom_name={"text":"Start Now ❌","color":"gray","italic":false}]

item replace entity @a[tag=ds_ingame,tag=ds_voted_new_tp] hotbar.5 with glowstone_dust[consumable={animation:"none",consume_seconds:241700000,has_consume_particles:false},minecraft:custom_data={ds_vote_item:2b},minecraft:max_stack_size=1,enchantment_glint_override=true,minecraft:custom_name={"text":"New Location ✔","color":"green","italic":false}]
item replace entity @a[tag=ds_ingame,tag=ds_voted_start_soon] hotbar.3 with lime_dye[consumable={animation:"none",consume_seconds:241700000,has_consume_particles:false},minecraft:custom_data={ds_vote_item:1b},minecraft:max_stack_size=1,enchantment_glint_override=true,minecraft:custom_name={"text":"Start Now ✔","color":"green","italic":false}]

execute store result score player_count ds_game if entity @a[tag=ds_ingame]

execute store result score vote_new_pos ds_game if entity @a[tag=ds_ingame,tag=ds_voted_new_tp]
execute store result score vote_start_soon ds_game if entity @a[tag=ds_ingame,tag=ds_voted_start_soon]

scoreboard players set divide ds_math 2
scoreboard players operation player_count ds_game /= divide ds_math

execute if score vote_start_soon ds_game > player_count ds_game run scoreboard players set countdown ds_game 6
execute if score vote_new_pos ds_game > player_count ds_game run tag @a[team=deathswap] add restarting_round
execute if score vote_new_pos ds_game > player_count ds_game run function deathswap:start/start_round