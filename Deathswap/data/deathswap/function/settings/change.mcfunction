$execute if score $(selectedsetting) ds_settings matches 1 run scoreboard players set $(selectedsetting) ds_settings -1
$execute if score $(selectedsetting) ds_settings matches 0 run scoreboard players set $(selectedsetting) ds_settings 2

$execute if score $(selectedsetting) ds_settings matches -1 run scoreboard players set $(selectedsetting) ds_settings 0
$execute if score $(selectedsetting) ds_settings matches 2 run scoreboard players set $(selectedsetting) ds_settings 1

tellraw @s {"text": "\n \n\n \n\n \n\n \n\n \n\n \n\n \n\n \n\n \n\n \n\n \n\n \n\n \n"}
playsound minecraft:ui.button.click master @s ~ ~ ~ 1 2
function deathswap:settings