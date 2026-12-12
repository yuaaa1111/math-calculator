#初期化
kill @e[tag=calc_marker]

summon armor_stand 0.0 0 0.0 {Tags:["calc_marker"],NoGravity:true,Marker:true,Invisible:true}

$execute as @e[type=armor_stand,tag=calc_marker] at @s run tp @s ~ ~ ~ $(angle) 0 
execute as @e[type=armor_stand,tag=calc_marker] at @s run summon armor_stand ^ ^ ^1 {Tags:["calc_marker","calc_marker_pos"],NoGravity:true,Marker:true,Invisible:true}

execute store result storage math:tri-func Output_sin int 1 run data get entity @e[tag=calc_marker_pos,limit=1] Pos[0] 1000
execute store result storage math:tri-func Output_cos int 1 run data get entity @e[tag=calc_marker_pos,limit=1] Pos[2] 1000

execute store result score #tri-func tri_sin_value run data get storage math:tri-func Output_sin
execute store result score #tri-func tri_cos_value run data get storage math:tri-func Output_cos

scoreboard players operation #tri-func tri_tan_value = #tri-func tri_sin_value
scoreboard players operation #tri-func tri_tan_value *= #1000 Int
scoreboard players operation #tri-func tri_tan_value /= #tri-func tri_cos_value

execute store result storage math:tri-func Output_tan int 1 run scoreboard players get #tri-func tri_tan_value
