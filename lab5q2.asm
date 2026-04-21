.data
num1: .byte 9
num2: .byte 4
msg1: .asciiz "First is greater"
msg2: .asciiz "Second is greater"
msg3: .asciiz "Both are equal"

.text
la $t0, num1
lb $t1, 0($t0)
lb $t2, 1($t0)

bgt $t1, $t2, first
blt $t1, $t2, second
beq $t1, $t2, equal

first:
li $v0, 4
la $a0, msg1
syscall
j exit

second:
li $v0, 4
la $a0, msg2
syscall
j exit

equal:
li $v0, 4
la $a0, msg3
syscall

exit:
li $v0, 10
syscall
