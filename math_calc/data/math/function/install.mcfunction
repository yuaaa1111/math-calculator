#スコア追加
scoreboard objectives add Int dummy
scoreboard players set #-1 Int -1
scoreboard players set #1 Int 1
scoreboard players set #2 Int 2
scoreboard players set #3 Int 3
scoreboard players set #4 Int 4
scoreboard players set #5 Int 5
scoreboard players set #6 Int 6
scoreboard players set #8 Int 8
scoreboard players set #10 Int 10
scoreboard players set #12 Int 12
scoreboard players set #16 Int 16
scoreboard players set #32 Int 32
scoreboard players set #64 Int 64
scoreboard players set #100 Int 100
scoreboard players set #128 Int 128
scoreboard players set #256 Int 256
scoreboard players set #512 Int 512
scoreboard players set #1000 Int 1000
scoreboard players set #1024 Int 1024
scoreboard players set #4343 Int 4343
scoreboard players set #10000 Int 10000

scoreboard objectives add Input dummy
scoreboard objectives add Result dummy

scoreboard objectives add Temp dummy
scoreboard objectives add Temp2 dummy

scoreboard objectives add Newton_default dummy
scoreboard objectives add Newton_Input dummy
scoreboard objectives add Newton_TryCount deathCount
scoreboard objectives add Newton_Substract dummy
scoreboard objectives add Newton_Fraction dummy

scoreboard objectives add tri_angle dummy
scoreboard objectives add tri_sin_value dummy
scoreboard objectives add tri_cos_value dummy
scoreboard objectives add tri_tan_value dummy

scoreboard objectives add log_k dummy
scoreboard objectives add log_m dummy
scoreboard objectives add log_u dummy
scoreboard objectives add log_2 dummy
scoreboard players set #log-func log_2 693
scoreboard objectives add log_formula dummy

#Storage初期化
data modify storage math:sqrt Input set value 0
data modify storage math:sqrt Output set value 0
data modify storage math:tri-func Input set value 0
data modify storage math:tri-func angle set value 0
data modify storage math:tri-func Output_sin set value 0
data modify storage math:tri-func Output_cos set value 0
data modify storage math:tri-func Output_tan set value 0
data modify storage math:log Input set value 0
data modify storage math:log Output set value 0

kill @e[type=marker,tag=MathUtilities_InstallCheck]

say "math_calc" is enabled!
summon marker 0 0 0 {Tags:["MathUtilities_InstallCheck"]}