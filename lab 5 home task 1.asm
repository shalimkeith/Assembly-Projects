.data
buffer: .space 20

.text
li $t0, 0x0A
la $t1, buffer

store_loop:
sb $t0, 0($t1)
addi $t0, $t0, 1
addi $t1, $t1, 1
blt $t0, 30, store_loop

li $v0, 10
syscall