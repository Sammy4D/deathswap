$execute as @a[team=deathswap,limit=1,sort=random] at @s align xz in overworld positioned ^ ^ ^$(border_size) run worldborder center ~ ~ 
$execute as @a[team=deathswap,limit=1,sort=random] at @s align xz in overworld positioned ^ ^ ^$(border_size) run setworldspawn ~ ~ ~
$execute as @a[team=deathswap,limit=1,sort=random] at @s align xz in overworld run tp @a[team=deathswap] ^ ^ ^$(border_size) ~ ~

#worldborder set 1 0
$worldborder set $(border_size) 0
execute at @a[team=deathswap,limit=1,sort=random] run spreadplayers ~ ~ 0 1 true @a[team=deathswap]
execute as @a[team=deathswap,limit=1,sort=random] at @s run worldborder center ~ ~