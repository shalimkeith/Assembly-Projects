.data
source:  .word 1, 2, 3, 4, 5, 6, 7, 8
dest:    .space 32
size:    .word 8

.text
la $t0, source
la $t1, dest
lw $t2, size
li $t3, 0
li $t4, 0

loop_find:
beq $t3, $t2, prep_reverse
lw $t5, 0($t0)
andi $t6, $t5, 1
beq $t6, $zero, next_find
sw $t5, 0($t1)
addi $t1, $t1, 4
addi $t4, $t4, 1

next_find:
addi $t0, $t0, 4
addi $t3, $t3, 1
j loop_find

prep_reverse:
subi $t1, $t1, 4
la $t0, dest
li $t3, 0

loop_reverse:
srl $t6, $t4, 1
beq $t3, $t6, exit
lw $t7, 0($t0)
lw $t8, 0($t1)
sw $t8, 0($t0)
sw $t7, 0($t1)
addi $t0, $t0, 4
subi $t1, $t1, 4
addi $t3, $t3, 1
j loop_reverse

exit:
li $v0, 10
syscall