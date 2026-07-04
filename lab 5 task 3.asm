.data
buffer: .space 16

.text
la $a0, buffer
li $t1, 0

increment_loop:
lb $t0, 0($a0)
addi $t0, $t0, 1
sb $t0, 0($a0)
addi $a0, $a0, 1
addi $t1, $t1, 1
blt $t1, 16, increment_loop

li $v0, 10
syscall