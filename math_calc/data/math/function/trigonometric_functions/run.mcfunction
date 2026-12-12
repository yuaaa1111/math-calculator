#入力を取得
execute store result score #tri-func tri_angle run data get storage math:tri-func Input

#向きを反転
scoreboard players operation #tri-func tri_angle *= #-1 Int

#storageに実際の角度を代入
execute store result storage math:tri-func angle int 1 run scoreboard players get #tri-func tri_angle

#計算実行
function math:trigonometric_functions/calculate with storage math:tri-func