.data
num1: .byte 4
num2: .byte 5
num3: .byte 6
result: .byte 0

.text

lb $t0, num1
lb $t1, num2
lb $t2, num3

add $t3, $t0, $t1
add $t3, $t3, $t2

la $t4, result
sb $t3, 0($t4)

li $v0, 10
syscall