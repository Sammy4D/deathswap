# stuff put here will run when /reloading
tellraw @a ["",{"text":"[","color":"yellow"},{"text":"Deathswap Datapack","color":"aqua"},{"text":"] ","color":"yellow"},{"text":"Reload successful!","color":"green"}] 

# Dummy
scoreboard objectives add ds_id dummy
scoreboard objectives add ds_kill_id dummy
scoreboard objectives add ds_game dummy
scoreboard objectives add ds_settings dummy
scoreboard objectives add ds_math dummy

scoreboard objectives add ds_sorting dummy
scoreboard objectives add ds_points dummy
scoreboard objectives add ds_kills dummy
scoreboard objectives add ds_wins dummy

# Minecraft
scoreboard objectives add ds_death deathCount
scoreboard objectives add ds_health health

# Trigger
scoreboard objectives add Deathswap trigger

team add deathswap
team modify deathswap friendlyFire false
team modify deathswap seeFriendlyInvisibles false

execute unless score first_time ds_settings matches 1 run function deathswap:reset_settings
scoreboard players set first_time ds_settings 1

