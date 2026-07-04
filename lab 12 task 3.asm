.data
source: .word 11, 22, 33, 44, 55, 66, 77, 88
dest:   .space 32
size:   .word 8

.text
la $t0, source
la $t1, dest
lw $t2, size
li $t3, 0

loop:
beq $t3, $t2, exit
lw $t4, 0($t0)
andi $t5, $t4, 1
beq $t5, $zero, next
sw $t4, 0($t1)
addi $t1, $t1, 4

next:
addi $t0, $t0, 4
addi $t3, $t3, 1
j loop

exit:
li $v0, 10
syscall