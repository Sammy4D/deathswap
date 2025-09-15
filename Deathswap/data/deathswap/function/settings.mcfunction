data modify storage deathswap:settings random_tp set value "False"
execute if score random_tp ds_settings matches 1 run data modify storage deathswap:settings random_tp set value "True"

data modify storage deathswap:settings spreadplayers set value "False"
execute if score spreadplayers ds_settings matches 1 run data modify storage deathswap:settings spreadplayers set value "True"

data modify storage deathswap:settings show_advancements set value "False"
execute if score show_advancements ds_settings matches 1 run data modify storage deathswap:settings show_advancements set value "True"

data modify storage deathswap:settings pvp set value "False"
execute if score pvp ds_settings matches 1 run data modify storage deathswap:settings pvp set value "True"

data modify storage deathswap:settings show_timer set value "False"
execute if score show_timer ds_settings matches 1 run data modify storage deathswap:settings show_timer set value "True"

data modify storage deathswap:settings health_indicator set value "False"
execute if score health_indicator ds_settings matches 1 run data modify storage deathswap:settings health_indicator set value "True"

data modify storage deathswap:settings random_swap set value "False"
execute if score random_swap ds_settings matches 1 run data modify storage deathswap:settings random_swap set value "True"

function deathswap:settings/macro with storage deathswap:settings