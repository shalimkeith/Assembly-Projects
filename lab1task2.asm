.data
num1: .byte 5
num2: .byte 10

.text 
.globl main

main:

lb $t0, num1
lb $t1, num2

sw $t0, num1
sw $t1, num2

lb $t2, 0($t0) 
lb $t3, 0($t1) 

li $v0,10
syscall 