.data
array:  .word 1, 2, 3, 4, 5, 6, 7, 8
size:   .word 8
sum:    .word 0

.text
la $t0, array
lw $t1, size
li $t2, 0
li $t3, 0

loop:
beq $t3, $t1, done
lw $t4, 0($t0)
andi $t5, $t4, 1
bne $t5, $zero, next
add $t2, $t2, $t4

next:
addi $t0, $t0, 4
addi $t3, $t3, 1
j loop

done:
la $t6, sum
sw $t2, 0($t6)
li $v0, 10
syscall