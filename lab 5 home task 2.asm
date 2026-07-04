.data
buffer: .space 20

.text
li $t0, 0
la $t1, buffer

increment_loop:

lb $t2, 0($t1)

addi $t2, $t2, 4
sb $t2, 0($t1)

addi $t1, $t1, 1
addi $t0, $t0, 1
blt $t0, 20, increment_loop

li $v0, 10
syscall