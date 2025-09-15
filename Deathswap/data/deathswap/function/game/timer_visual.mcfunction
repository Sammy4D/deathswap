scoreboard players operation time_seconds ds_game = time_until_swap ds_game
scoreboard players operation time_minutes ds_game = time_until_swap ds_game

scoreboard players set divide ds_math 60

scoreboard players operation time_minutes ds_game /= divide ds_math
scoreboard players operation time_minutes ds_game *= divide ds_math

scoreboard players operation time_seconds ds_game -= time_minutes ds_game

scoreboard players operation time_minutes ds_game /= divide ds_math

scoreboard players reset divide ds_math

scoreboard players reset s_zero ds_game
scoreboard players reset m_zero ds_game

execute if score time_seconds ds_game matches 0..9 run scoreboard players set s_zero ds_game 0
execute if score time_minutes ds_game matches 0..9 run scoreboard players set m_zero ds_game 0

execute if score time_until_swap ds_game matches 10..15 run title @a[tag=ds_ingame] actionbar [{"text":"Swapping: ","color":"dark_aqua"},{"text":"","color":"green"},{"score":{"objective":"ds_game","name":"time_until_swap"},"color":"green"}]
execute if score time_until_swap ds_game matches 6..9 run title @a[tag=ds_ingame] actionbar [{"text":"Swapping: ","color":"dark_aqua"},{"text":"","color":"green"},{"score":{"objective":"ds_game","name":"time_until_swap"},"color":"green"}]
execute if score time_until_swap ds_game matches 3..5 run title @a[tag=ds_ingame] actionbar [{"text":"Swapping: ","color":"dark_aqua"},{"text":"","color":"gold"},{"score":{"objective":"ds_game","name":"time_until_swap"},"color":"gold"}]
execute if score time_until_swap ds_game matches 1..2 run title @a[tag=ds_ingame] actionbar [{"text":"Swapping: ","color":"dark_aqua"},{"text":"","color":"red"},{"score":{"objective":"ds_game","name":"time_until_swap"},"color":"red"}]

execute if score show_timer ds_settings matches 0 run return fail

# 3.. Players
title @a[team=deathswap] actionbar ["",{"text":"Swapping: ","color":"dark_aqua","bold":false},{"score":{"name":"m_zero","objective":"ds_game"},"color":"green"},{"score":{"name":"time_minutes","objective":"ds_game"},"color":"green"},{"text":":","color":"gray"},{"score":{"name":"s_zero","objective":"ds_game"},"color":"green"},{"score":{"name":"time_seconds","objective":"ds_game"},"color":"green"}]
execute if score time_until_swap ds_game matches 4..5 run title @a[team=deathswap] actionbar ["",{"text":"Swapping: ","color":"dark_aqua","bold":false},{"score":{"name":"m_zero","objective":"ds_game"},"color":"gold"},{"score":{"name":"time_minutes","objective":"ds_game"},"color":"gold"},{"text":":","color":"gray"},{"score":{"name":"s_zero","objective":"ds_game"},"color":"gold"},{"score":{"name":"time_seconds","objective":"ds_game"},"color":"gold"}]
execute if score time_until_swap ds_game matches 1..3 run title @a[team=deathswap] actionbar ["",{"text":"Swapping: ","color":"dark_aqua","bold":false},{"score":{"name":"m_zero","objective":"ds_game"},"color":"red"},{"score":{"name":"time_minutes","objective":"ds_game"},"color":"red"},{"text":":","color":"gray"},{"score":{"name":"s_zero","objective":"ds_game"},"color":"red"},{"score":{"name":"time_seconds","objective":"ds_game"},"color":"red"}]

# 2 Players
#execute if score player_count ds_game matches 1..2 run title @a[team=deathswap] actionbar ["",{"text":"Swapping: ","color":"dark_aqua","bold":false},{"score":{"name":"m_zero","objective":"ds_game"},"color":"green"},{"score":{"name":"time_minutes","objective":"ds_game"},"color":"green"},{"text":":","color":"gray"},{"score":{"name":"s_zero","objective":"ds_game"},"color":"green"},{"score":{"name":"time_seconds","objective":"ds_game"},"color":"green"}]
#execute if score player_count ds_game matches 1..2 if score time_until_swap ds_game matches 4..5 run title @a[team=deathswap] actionbar ["",{"text":"Swapping: ","color":"dark_aqua","bold":false},{"score":{"name":"m_zero","objective":"ds_game"},"color":"gold"},{"score":{"name":"time_minutes","objective":"ds_game"},"color":"gold"},{"text":":","color":"gray"},{"score":{"name":"s_zero","objective":"ds_game"},"color":"gold"},{"score":{"name":"time_seconds","objective":"ds_game"},"color":"gold"}]
#execute if score player_count ds_game matches 1..2 if score time_until_swap ds_game matches 1..3 run title @a[team=deathswap] actionbar ["",{"text":"Swapping: ","color":"dark_aqua","bold":false},{"score":{"name":"m_zero","objective":"ds_game"},"color":"red"},{"score":{"name":"time_minutes","objective":"ds_game"},"color":"red"},{"text":":","color":"gray"},{"score":{"name":"s_zero","objective":"ds_game"},"color":"red"},{"score":{"name":"time_seconds","objective":"ds_game"},"color":"red"}]