.data
num1: .byte 50
num2: .byte 30
num3: .byte 10
num4: .byte 5
msg: .asciiz "Result = "

.text
lb $t0, num1
lb $t1, num2
lb $t2, num3
lb $t3, num4

add $t4, $t0, $t1
sub $t4, $t4, $t2
sub $t4, $t4, $t3

li $v0, 4
la $a0, msg
syscall

move $a0, $t4
li $v0, 1
syscall

li $v0, 10
syscall