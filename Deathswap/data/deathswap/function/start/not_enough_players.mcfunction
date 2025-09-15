execute as @a[team=deathswap] run attribute @s jump_strength base set 0.41999998688697815

execute as @a[team=deathswap] run attribute @s movement_speed base set 0.10000000149011612

execute as @a[team=deathswap] run attribute @s block_interaction_range base set 5.0
execute as @a[team=deathswap] run attribute @s entity_interaction_range base set 5.0

execute as @e[type=!player] run data modify entity @s NoAI set value 0b
execute as @e[type=!player] run data modify entity @s Invulnerable set value 0b

effect clear @a[team=deathswap]