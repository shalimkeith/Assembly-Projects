.data
num1: .byte 10
num2: .byte 3
num3: .byte 2
result: .byte 0

.text

lb $t0, num1
lb $t1, num2
lb $t2, num3

sub $t3, $t0, $t1
sub $t3, $t3, $

la $t4, result
sb $t3, 0($t4)

li $v0, 10
syscall