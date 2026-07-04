.data
array: .word 1, 2, 3, 4, 5, 6, 7, 8, 9, 10
count: .word 0

.text
la $t0, array
li $t1, 0
li $t2, 0
li $t3, 10

loop:
beq $t2, $t3, end
lw $t4, 0($t0)
andi $t5, $t4, 1
beq $t5, $zero, next
addi $t1, $t1, 1

next:
addi $t0, $t0, 4
addi $t2, $t2, 1
j loop

end:
la $t6, count
sw $t1, 0($t6)
li $v0, 10
syscall