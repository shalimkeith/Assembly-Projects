.data
num1: .byte 4
num2: .byte 5
num3: .byte 6

.text

lb $t0, num1
lb $t1, num2
lb $t2, num3

li $v0, 10
syscall