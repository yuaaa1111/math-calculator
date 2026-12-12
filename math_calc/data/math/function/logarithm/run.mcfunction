scoreboard players set #log-func log_k 0

#入力を取得
execute store result score #log-func log_m run data get storage math:log Input 1000

function math:logarithm/calculate

#uを計算
scoreboard players operation #log-func log_u = #log-func log_m
scoreboard players operation #log-func log_u -= #1000 Int

#kを1000倍
scoreboard players operation #log-func log_k *= #1000 Int

#(k + u)ln2を計算
scoreboard players operation #log-func log_formula = #log-func log_k
scoreboard players operation #log-func log_formula += #log-func log_u
scoreboard players operation #log-func log_formula *= #log-func log_2

#出力に返す
execute store result storage math:log Output int 0.001 run scoreboard players get #log-func log_formula