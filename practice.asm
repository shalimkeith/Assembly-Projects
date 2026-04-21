.data

num1: .byte 4
num2: .byte 2
num3: .byte 2
num4: .byte 2
msg: .asciiz "Add: "
msga: .asciiz "Sub: "

.globl main

main:

lb $t0, num1
lb $t1, num2
add $t2, $t0, $t1


li $v0, 4
la $a0,msg
syscall

move $a0, $t5
li $v0, 1
syscall

lb $t3, num3
lb $t4, num4
sub $t5, $t3, $t4

li $v0, 4
la $a0,msga
syscall

move $a0, $t5
li $v0, 1
syscall


li $v0, 10
syscall
