scoreboard players operation time_until_swap ds_game = time_between_swaps ds_settings
scoreboard players add time_until_swap ds_game 1

execute if score show_advancements ds_settings matches 0 run gamerule announceAdvancements false
execute if score show_advancements ds_settings matches 1 run gamerule announceAdvancements true

execute if score pvp ds_settings matches 1 run team modify deathswap friendlyFire true
execute if score pvp ds_settings matches 0 run team modify deathswap friendlyFire false

execute if score health_indicator ds_settings matches 0 run scoreboard objectives setdisplay list
execute if score health_indicator ds_settings matches 1 run scoreboard objectives setdisplay list ds_health