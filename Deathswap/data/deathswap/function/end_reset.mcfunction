scoreboard players reset @a[team=deathswap]
spreadplayers 0 0 0 10 false @a[team=deathswap]

worldborder center 0 0
worldborder set 59999900 0
setworldspawn 0 0 0

gamerule doImmediateRespawn false

clear @a[team=deathswap]
effect clear @a[team=deathswap]

effect give @a[team=deathswap] regeneration 3 255 true
effect give @a[team=deathswap] saturation 3 255 true
effect give @a[team=deathswap] instant_health 3 255 true

advancement revoke @a[team=deathswap] everything
recipe take @a[team=deathswap] *

gamerule announceAdvancements true
team modify deathswap friendlyFire true
scoreboard objectives setdisplay sidebar

execute as @a[team=deathswap,gamemode=spectator] run gamemode survival @s

tag @a remove ds_ingame
tag @a remove ds_ingame
tag @a remove ds_voted_new_tp
tag @a remove ds_voted_start_soon