.data
buffer: .space 15

.text
la $t0, buffer
li $t1, 1
li $t2, 0

store_loop:

sb $t1, 0($t0)

addi $t1, $t1, 1
addi $t0, $t0, 1
addi $t2, $t2, 1
blt $t2, 15, store_loop

li $v0, 10
syscall