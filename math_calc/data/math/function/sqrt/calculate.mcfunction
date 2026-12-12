#試行回数が10以内かチェック
execute if score #sqrt_Newton Newton_TryCount matches 10.. run return fail

#分数を計算
scoreboard players operation #sqrt_Newton Newton_Fraction = #sqrt_Newton Newton_Substract
scoreboard players operation #sqrt_Newton Newton_Fraction /= #sqrt_Newton Newton_default

#X_nを足して、1/2倍
scoreboard players operation #sqrt_Newton Newton_Fraction += #sqrt_Newton Newton_default
scoreboard players operation #sqrt_Newton Newton_Fraction /= #2 Int

#X_n+1に結果を代入
scoreboard players operation #sqrt_Newton Newton_default = #sqrt_Newton Newton_Fraction

#試行回数+1
scoreboard players add #sqrt_Newton Newton_TryCount 1

#再帰
function math:sqrt/calculate