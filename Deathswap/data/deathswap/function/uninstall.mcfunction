scoreboard objectives remove Deathswap
scoreboard objectives remove ds_id
scoreboard objectives remove ds_kill_id
scoreboard objectives remove ds_game
scoreboard objectives remove ds_settings
scoreboard objectives remove ds_math
scoreboard objectives remove ds_sorting
scoreboard objectives remove ds_points
scoreboard objectives remove ds_kills
scoreboard objectives remove ds_wins
scoreboard objectives remove ds_death
scoreboard objectives remove ds_health

team remove deathswap

schedule clear deathswap:game/timer
schedule clear deathswap:swap/gravity
schedule clear deathswap:start/vote
schedule clear deathswap:start/countdown