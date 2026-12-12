#試行回数リセット
scoreboard players reset #sqrt_Newton Newton_TryCount

#入力を取得
execute store result score #sqrt_Newton Newton_Input run data get storage math:sqrt Input

#桁調整で1000倍する
scoreboard players operation #sqrt_Newton Newton_Input *= #1000 Int
scoreboard players operation #sqrt_Newton Newton_Substract = #sqrt_Newton Newton_Input
scoreboard players operation #sqrt_Newton Newton_Substract *= #1000 Int
scoreboard players operation #sqrt_Newton Newton_default = #sqrt_Newton Newton_Input

#αの値を(Input/2)にする
scoreboard players operation #sqrt_Newton Newton_default /= #2 Int

#計算実行
function math:sqrt/calculate

#戻り値
execute store result storage math:sqrt Output int 1 run scoreboard players get #sqrt_Newton Newton_default