.data
num1: .byte 10
num2: .byte 5
num3: .byte 2

.text

lb $t0, num1
lb $t1, num2
lb $t2, num3

add $t3, $t0, $t1
sub $t4, $t3, $t2

li $v0, 10
syscall