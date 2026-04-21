.data
num1: .byte 3
num2: .byte 1

.text 
.globl main

main:

lb $t0, num1
lb $t1, num2

lb $t0, num2
lb $t1, num1

move $t0,$t1
move $t1,$t0


li $v0, 10 
syscall