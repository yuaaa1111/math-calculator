execute if score #log-func log_m matches ..2000 run return fail

scoreboard players operation #log-func log_m /= #2 Int
scoreboard players add #log-func log_k 1

function math:logarithm/calculate