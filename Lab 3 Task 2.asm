.data
num1: .byte 4
num2: .byte 2
msg1: .asciiz "Sum = "
msg2: .asciiz " Difference = "

.text
lb $t0, num1
lb $t1, num2

add $t2, $t0, $t1
sub $t3, $t0, $t1

li $v0, 4
la $a0, msg1
syscall

move $a0, $t2
li $v0, 1
syscall

li $v0, 4
la $a0, msg2
syscall

move $a0, $t3
li $v0, 1
syscall

li $v0, 10
syscall