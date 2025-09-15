advancement revoke @a only deathswap:vote_new_tp
advancement revoke @a only deathswap:vote_start_game
execute unless score countdown ds_game matches 6.. run return fail

tag @s add ds_voted_new_tp
tag @s remove ds_voted_start_soon

function deathswap:start/vote