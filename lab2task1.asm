.data
num1: .byte 5


.text 
.globl main

main:

lb $t0, num1


sb $t0, 0($t1)
lb $t0, 0($t1)



li $v0,10
syscall 