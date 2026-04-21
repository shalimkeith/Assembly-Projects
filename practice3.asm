.data
num1: .byte 22
num2: .byte 32
msgq: .asciiz "\nQuotient: "
msgr: .asciiz "\nRemainder: "

.text
lb $t0,num1
lb $t1,num2
div $t0,$t1

mflo $t2
mfhi $t3

li $v0, 4
la $a0,msgq
syscall

li $v0, 1
move $a0, $t2
syscall

li $v0, 4
la $a0, msgr
syscall 

li $v0,1
move $a0,
