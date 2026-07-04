.data
num1: .byte 5
num2: .byte 10

.text 
.globl main

main:

lb $t0, num1
lb $t1, num2

sb $t0, num1
sb $t1, num2

li $v0,10
syscall 
